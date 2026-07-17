import { Request, Response } from 'express';
import { BookModel, BookRow } from '../models/book';
import { BookTagModel } from '../models/tag';
import { CategoryModel } from '../models/category';
import { UserModel } from '../models/user';
import { success, fail, paginate, getPagination } from '../utils/response';

export const adminBookController = {
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { keyword, author, categoryId, status, isRecommended } = req.query as Record<string, string>;
    const { list, total } = await BookModel.list({
      keyword,
      authorKeyword: author,
      categoryId: categoryId ? Number(categoryId) : undefined,
      status: status as BookRow['status'] | undefined,
      isRecommended: isRecommended !== undefined ? (Number(isRecommended) ? 1 : 0) : undefined,
      offset,
      pageSize,
    });
    paginate(res, list, { current, pageSize, total });
  },

  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const book = await BookModel.findById(id);
    if (!book) {
      fail(res, 404, '小说不存在');
      return;
    }
    const tags = await BookTagModel.findTagsByBookId(id);
    success(res, { ...book, tags });
  },

  async create(req: Request, res: Response): Promise<void> {
    const { title, author_id, author_username, category_id, cover_image, description, status, is_recommended, is_vip, sort_weight, tag_ids } = req.body || {};
    if (!title || !category_id) {
      fail(res, 400, '书名、分类必填');
      return;
    }
    // normalizedAuthorUsername：后台表单传入的作者 username，避免空白字符串进入用户表。
    const normalizedAuthorUsername = typeof author_username === 'string' ? author_username.trim() : '';
    // resolvedAuthorId：兼容旧接口传入作者 ID；新后台优先按 username 找到或创建作者账号。
    const resolvedAuthorId = author_id
      ? Number(author_id)
      : normalizedAuthorUsername
        ? await UserModel.findOrCreateAuthorByUsername(normalizedAuthorUsername)
        : await UserModel.createAutoAuthor();
    const id = await BookModel.create({
      title,
      author_id: resolvedAuthorId,
      category_id: Number(category_id),
      cover_image,
      description,
      status,
      is_recommended,
      is_vip,
      sort_weight,
    });
    if (Array.isArray(tag_ids)) {
      await BookTagModel.setBookTags(id, tag_ids.map(Number));
    }
    await CategoryModel.refreshBookCount(Number(category_id));
    success(res, { id }, '创建成功');
  },

  async update(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { tag_ids, author_username, ...payload } = req.body || {};
    if (author_username !== undefined) {
      // normalizedAuthorUsername：编辑小说时提交的作者 username，空值不允许更新作者关联。
      const normalizedAuthorUsername = String(author_username).trim();
      if (!normalizedAuthorUsername) {
        fail(res, 400, '作者 username 必填');
        return;
      }
      // payload.author_id：编辑小说时根据作者 username 重新关联真实作者用户 ID。
      payload.author_id = await UserModel.findOrCreateAuthorByUsername(normalizedAuthorUsername);
    }
    await BookModel.update(id, payload);
    if (Array.isArray(tag_ids)) {
      await BookTagModel.setBookTags(id, tag_ids.map(Number));
    }
    if (payload.category_id) {
      await CategoryModel.refreshBookCount(Number(payload.category_id));
    }
    success(res, null, '更新成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const book = await BookModel.findById(id);
    if (!book) {
      fail(res, 404, '小说不存在');
      return;
    }
    await BookModel.deleteById(id);
    await CategoryModel.refreshBookCount(book.category_id);
    success(res, null, '删除成功');
  },

  async setStatus(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { status } = req.body || {};
    if (!['serializing', 'completed', 'paused'].includes(status)) {
      fail(res, 400, '状态非法');
      return;
    }
    await BookModel.setStatus(id, status);
    success(res, null, '更新成功');
  },

  async setRecommended(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { is_recommended } = req.body || {};
    await BookModel.setRecommended(id, is_recommended ? 1 : 0);
    success(res, null, '更新成功');
  },
};
