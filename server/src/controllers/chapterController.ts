import { Request, Response } from 'express';
import { ChapterModel } from '../models/chapter';
import { BookModel } from '../models/book';
import { removeChapterContent, saveChapterContent } from '../services/chapterContentStorage';
import { success, fail } from '../utils/response';

// calcWordCount：统计章节正文有效字数，去掉空白字符后计算。
function calcWordCount(content: string): number {
  return content.replace(/\s+/g, '').length;
}

// ChapterUpdateInput：作者侧允许更新的章节元信息字段。
interface ChapterUpdateInput {
  title?: string;
  is_free?: 0 | 1;
}

// ensureBookOwner：校验当前用户是否为作品作者。
async function ensureBookOwner(bookId: number, userId: number): Promise<boolean> {
  const book = await BookModel.findById(bookId);
  return !!book && book.author_id === userId;
}

// pickChapterUpdateFields：从请求体中提取作者侧允许修改的章节字段。
function pickChapterUpdateFields(body: Record<string, unknown>): ChapterUpdateInput {
  const data: ChapterUpdateInput = {};
  if (body.title !== undefined) data.title = String(body.title);
  if (body.is_free !== undefined) data.is_free = Number(body.is_free) === 0 ? 0 : 1;
  return data;
}

export const chapterController = {
  // create：作者新增章节，正文保存到 COS 的 novel/小说名/ 目录下。
  async create(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { book_id, title, content, is_free } = req.body || {};
    if (!book_id || !title || !content) {
      fail(res, 400, '书籍/标题/内容必填');
      return;
    }
    const book = await BookModel.findById(Number(book_id));
    if (!book || book.author_id !== req.user.id) {
      fail(res, 403, '不是该作品作者');
      return;
    }
    const order = (await ChapterModel.getMaxSortOrder(Number(book_id))) + 1;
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
      sort_order: order,
    });
    await BookModel.refreshChapterStats(Number(book_id));
    success(res, { id }, '新增成功');
  },

  // update：作者更新章节，正文变更时覆盖 COS 对象。
  async update(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const id = Number(req.params.id);
    const chapter = await ChapterModel.findById(id);
    if (!chapter) {
      fail(res, 404, '章节不存在');
      return;
    }
    const own = await ensureBookOwner(chapter.book_id, req.user.id);
    if (!own) {
      fail(res, 403, '无权操作');
      return;
    }
    const { content, ...rest } = req.body || {};
    const data: Record<string, unknown> = { ...pickChapterUpdateFields(rest) };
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

  // remove：作者删除章节，同时尽力清理 COS 正文对象。
  async remove(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const id = Number(req.params.id);
    const chapter = await ChapterModel.findById(id);
    if (!chapter) {
      fail(res, 404, '章节不存在');
      return;
    }
    const own = await ensureBookOwner(chapter.book_id, req.user.id);
    if (!own) {
      fail(res, 403, '无权操作');
      return;
    }
    await ChapterModel.deleteById(id);
    await removeChapterContent(chapter.content_key);
    await BookModel.refreshChapterStats(chapter.book_id);
    success(res, null, '删除成功');
  },
};
