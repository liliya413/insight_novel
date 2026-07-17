import { Request, Response } from 'express';
import { ChapterModel, BatchChapterInput } from '../models/chapter';
import { BookModel } from '../models/book';
import { readChapterContent, removeChapterContent, saveChapterContent } from '../services/chapterContentStorage';
import { success, fail, paginate, getPagination } from '../utils/response';

// calcWordCount：统计章节正文有效字数，去掉空白字符后计算。
function calcWordCount(content: string): number {
  return content.replace(/\s+/g, '').length;
}

// ImportChapterItem：前端解析 txt 后提交的单个章节结构。
interface ImportChapterItem {
  title?: string;
  content?: string;
}

// AdminChapterUpdateInput：后台允许更新的章节元信息字段。
interface AdminChapterUpdateInput {
  title?: string;
  is_free?: 0 | 1;
  is_published?: 0 | 1;
  sort_order?: number;
}

// IMPORT_UPLOAD_CONCURRENCY：批量导入时上传 COS 的并发数，兼顾速度和稳定性。
const IMPORT_UPLOAD_CONCURRENCY = 5;

// mapWithConcurrency：按固定并发处理列表，避免批量导入时一次性发起过多 COS 请求。
async function mapWithConcurrency<T, R>(
  items: T[],
  concurrency: number,
  handler: (item: T, index: number) => Promise<R | null>
): Promise<R[]> {
  const results: R[] = [];
  let nextIndex = 0;
  async function worker(): Promise<void> {
    while (nextIndex < items.length) {
      const currentIndex = nextIndex;
      nextIndex += 1;
      const result = await handler(items[currentIndex], currentIndex);
      if (result) results.push(result);
    }
  }
  const workerCount = Math.min(concurrency, items.length);
  await Promise.all(Array.from({ length: workerCount }, () => worker()));
  return results.sort((a, b) => {
    const left = Number((a as { sort_order?: number }).sort_order ?? 0);
    const right = Number((b as { sort_order?: number }).sort_order ?? 0);
    return left - right;
  });
}

// pickAdminUpdateFields：从请求体中提取允许后台修改的章节元信息字段。
function pickAdminUpdateFields(body: Record<string, unknown>): AdminChapterUpdateInput {
  const data: AdminChapterUpdateInput = {};
  if (body.title !== undefined) data.title = String(body.title);
  if (body.is_free !== undefined) data.is_free = Number(body.is_free) === 0 ? 0 : 1;
  if (body.is_published !== undefined) data.is_published = Number(body.is_published) === 0 ? 0 : 1;
  if (body.sort_order !== undefined) data.sort_order = Number(body.sort_order);
  return data;
}

export const adminChapterController = {
  // list：后台按小说分页查询章节目录，不返回正文大字段。
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const bookId = Number(req.query.bookId);
    if (!bookId) {
      fail(res, 400, '所属小说必填');
      return;
    }
    const keyword = (req.query.keyword as string) || undefined;
    const { list, total } = await ChapterModel.listByBook(bookId, { keyword, offset, pageSize });
    paginate(res, list, { current, pageSize, total });
  },

  // detail：后台章节详情，兼容从 COS 或旧数据库正文读取 content。
  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const chapter = await ChapterModel.findById(id, true);
    if (!chapter) {
      fail(res, 404, '章节不存在');
      return;
    }
    const content = await readChapterContent(chapter.content_key, chapter.content);
    success(res, { ...chapter, content });
  },

  // create：后台新增章节，正文保存到 COS 的 novel/小说名/ 目录下。
  async create(req: Request, res: Response): Promise<void> {
    const { book_id, title, content, is_free, is_published, sort_order } = req.body || {};
    if (!book_id || !title || !content) {
      fail(res, 400, '所属小说、标题、内容必填');
      return;
    }
    const book = await BookModel.findById(Number(book_id));
    if (!book) {
      fail(res, 404, '小说不存在');
      return;
    }
    const order = sort_order ?? (await ChapterModel.getMaxSortOrder(Number(book_id))) + 1;
    const savedContent = await saveChapterContent({
      bookTitle: book.title,
      chapterTitle: String(title),
      content: String(content),
    });
    const id = await ChapterModel.create({
      book_id: Number(book_id),
      title: String(title),
      content: null,
      content_url: savedContent.contentUrl,
      content_key: savedContent.contentKey,
      word_count: calcWordCount(String(content)),
      is_free,
      is_published,
      sort_order: order,
    });
    await BookModel.refreshChapterStats(Number(book_id));
    success(res, { id }, '新增成功');
  },

  // batchImport：后台批量导入章节，逐章上传正文到 COS 后再写入章节元信息。
  async batchImport(req: Request, res: Response): Promise<void> {
    const { book_id, chapters, is_free, is_published, start_sort_order } = req.body || {};
    const bookId = Number(book_id);
    if (!bookId) {
      fail(res, 400, '所属小说必填');
      return;
    }
    const book = await BookModel.findById(bookId);
    if (!book) {
      fail(res, 404, '小说不存在');
      return;
    }
    if (!Array.isArray(chapters) || !chapters.length) {
      fail(res, 400, '请先解析出可导入的章节');
      return;
    }
    if (chapters.length > 1000) {
      fail(res, 400, '单次最多导入 1000 个章节');
      return;
    }

    const maxSortOrder = await ChapterModel.getMaxSortOrder(bookId);
    const firstSortOrder = Number(start_sort_order) || maxSortOrder + 1;
    const normalizedChapters = await mapWithConcurrency<ImportChapterItem, BatchChapterInput>(
      chapters as ImportChapterItem[],
      IMPORT_UPLOAD_CONCURRENCY,
      async (chapter, index) => {
      const title = String(chapter.title || '').trim();
      const content = String(chapter.content || '').trim();
      if (!title || !content) return null;
      const savedContent = await saveChapterContent({
        bookTitle: book.title,
        chapterTitle: title,
        content,
      });
      return {
        book_id: bookId,
        title,
        content: null,
        content_url: savedContent.contentUrl,
        content_key: savedContent.contentKey,
        word_count: calcWordCount(content),
        is_free: is_free === 0 ? 0 : 1,
        is_published: is_published === 0 ? 0 : 1,
        sort_order: firstSortOrder + index,
      };
      }
    );

    if (!normalizedChapters.length) {
      fail(res, 400, '没有可导入的有效章节');
      return;
    }

    const inserted = await ChapterModel.batchCreate(normalizedChapters);
    await BookModel.refreshChapterStats(bookId);
    success(res, { count: inserted }, `成功导入 ${inserted} 个章节`);
  },

  // update：后台更新章节，正文变更时覆盖原 COS 对象，旧数据库正文仅作兜底。
  async update(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const chapter = await ChapterModel.findById(id, true);
    if (!chapter) {
      fail(res, 404, '章节不存在');
      return;
    }
    const { content, ...rest } = req.body || {};
    const data: Record<string, unknown> = { ...pickAdminUpdateFields(rest) };
    if (content !== undefined) {
      const book = await BookModel.findById(chapter.book_id);
      if (!book) {
        fail(res, 404, '小说不存在');
        return;
      }
      const nextTitle = String(rest.title || chapter.title);
      const savedContent = await saveChapterContent({
        bookTitle: book.title,
        chapterTitle: nextTitle,
        content: String(content),
        chapterId: chapter.id,
        existingKey: chapter.content_key,
      });
      data.content = null;
      data.content_url = savedContent.contentUrl;
      data.content_key = savedContent.contentKey;
      data.word_count = calcWordCount(String(content));
    }
    await ChapterModel.update(id, data);
    await BookModel.refreshChapterStats(chapter.book_id);
    success(res, null, '更新成功');
  },

  // remove：后台删除章节，同时尽力清理 COS 正文对象。
  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const chapter = await ChapterModel.findById(id);
    if (!chapter) {
      fail(res, 404, '章节不存在');
      return;
    }
    await ChapterModel.deleteById(id);
    await removeChapterContent(chapter.content_key);
    await BookModel.refreshChapterStats(chapter.book_id);
    success(res, null, '删除成功');
  },

  // batchPublish：后台批量调整章节发布状态。
  async batchPublish(req: Request, res: Response): Promise<void> {
    const { ids, is_published } = req.body || {};
    if (!Array.isArray(ids) || !ids.length) {
      fail(res, 400, '请选择章节');
      return;
    }
    await ChapterModel.batchSetPublished(ids.map(Number), is_published ? 1 : 0);
    success(res, null, '操作成功');
  },
};
