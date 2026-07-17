import { Request, Response } from 'express';
import { BookModel, BookRow } from '../models/book';
import { ChapterModel } from '../models/chapter';
import { CategoryModel } from '../models/category';
import { BookTagModel } from '../models/tag';
import { BannerModel } from '../models/banner';
import { HomeConfigModel } from '../models/homeConfig';
import { ReadHistoryModel } from '../models/readHistory';
import { readChapterContent } from '../services/chapterContentStorage';
import { success, fail, paginate, getPagination } from '../utils/response';

// READ_VIEW_WINDOW：同一读者阅读同一本书的阅读量去重窗口。
const READ_VIEW_WINDOW = 5 * 60 * 1000;

// recentReadViews：阅读量去重缓存，key 为读者标识和书籍 ID。
const recentReadViews = new Map<string, number>();

// getReaderKey：根据登录用户或请求来源生成阅读量去重标识。
function getReaderKey(req: Request, bookId: number): string {
  const userId = req.user?.id;
  if (userId) return `user:${userId}:book:${bookId}`;
  const forwardedFor = String(req.headers['x-forwarded-for'] || '').split(',')[0].trim();
  const ip = forwardedFor || req.ip || req.socket.remoteAddress || 'unknown';
  const userAgent = String(req.headers['user-agent'] || 'unknown');
  return `guest:${ip}:${userAgent}:book:${bookId}`;
}

// shouldIncreaseReadView：判断本次章节阅读是否应该计入阅读量。
function shouldIncreaseReadView(req: Request, bookId: number): boolean {
  const now = Date.now();
  const key = getReaderKey(req, bookId);
  const lastReadAt = recentReadViews.get(key) || 0;
  if (now - lastReadAt < READ_VIEW_WINDOW) return false;
  recentReadViews.set(key, now);

  for (const [cacheKey, cacheTime] of recentReadViews) {
    if (now - cacheTime > READ_VIEW_WINDOW * 2) recentReadViews.delete(cacheKey);
  }
  return true;
}

export const bookController = {
  // list：分页查询小说列表。
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { keyword, categoryId, status, orderBy, wordCountMin, wordCountMax } = req.query as Record<string, string>;
    const minWordCount = wordCountMin ? Number(wordCountMin) : undefined;
    const maxWordCount = wordCountMax ? Number(wordCountMax) : undefined;
    const { list, total } = await BookModel.list({
      keyword,
      categoryId: categoryId ? Number(categoryId) : undefined,
      status: status as BookRow['status'] | undefined,
      wordCountMin: minWordCount !== undefined && Number.isFinite(minWordCount) ? minWordCount : undefined,
      wordCountMax: maxWordCount !== undefined && Number.isFinite(maxWordCount) ? maxWordCount : undefined,
      offset,
      pageSize,
      orderBy: orderBy as 'view_count' | 'created_at' | 'sort_weight' | 'rating' | undefined,
    });
    paginate(res, list, { current, pageSize, total });
  },

  // detail：获取小说详情，阅读量不在这里累计。
  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const book = await BookModel.findById(id);
    if (!book) {
      fail(res, 404, '小说不存在');
      return;
    }
    const [tags, category, chapterCount] = await Promise.all([
      BookTagModel.findTagsByBookId(id),
      CategoryModel.findById(book.category_id),
      ChapterModel.countByBook(id, true),
    ]);
    success(res, {
      ...book,
      chapter_count: chapterCount,
      tags,
      category,
    });
  },

  // chapters：获取指定小说的已发布章节目录。
  async chapters(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { list } = await ChapterModel.listByBook(id, { pageSize: 1000, offset: 0, publishedOnly: true });
    success(res, list);
  },

  // chapter：获取章节内容，优先读取 COS 正文，兼容旧数据库 content。
  async chapter(req: Request, res: Response): Promise<void> {
    const bookId = Number(req.params.id);
    const chapterId = Number(req.params.chapterId);
    const chapter = await ChapterModel.findById(chapterId, true);
    if (!chapter || Number(chapter.book_id) !== bookId) {
      fail(res, 404, '章节不存在');
      return;
    }
    if (!chapter.is_published) {
      fail(res, 404, '章节未上架');
      return;
    }
    if (shouldIncreaseReadView(req, bookId)) {
      await BookModel.incrementView(bookId);
    }
    if (req.user) {
      ReadHistoryModel.insert({
        user_id: req.user.id,
        book_id: chapter.book_id,
        chapter_id: chapter.id,
      }).catch(() => {});
    }
    const content = await readChapterContent(chapter.content_key, chapter.content);
    success(res, { ...chapter, content });
  },

  // recommend：获取推荐小说。
  async recommend(_req: Request, res: Response): Promise<void> {
    const list = await BookModel.listRecommended(10);
    success(res, list);
  },

  // rank：获取排行榜小说。
  async rank(req: Request, res: Response): Promise<void> {
    const type = (req.query.type as 'view' | 'rating' | 'new' | 'completed') || 'view';
    const list = await BookModel.listRank(type, 30);
    success(res, list);
  },

  // home：首页聚合数据接口。
  async home(_req: Request, res: Response): Promise<void> {
    const [banners, categories, recommended, hotRank, newRank, featured] = await Promise.all([
      BannerModel.listActive(),
      CategoryModel.listAll(),
      BookModel.listRecommended(8),
      BookModel.listRank('view', 5),
      BookModel.listRank('new', 6),
      HomeConfigModel.listActive(),
    ]);
    success(res, { banners, categories, recommended, hotRank, newRank, featured });
  },
};
