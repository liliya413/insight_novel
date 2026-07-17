import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

// ChapterRow：章节表行结构，content 为旧库兜底正文，content_key 指向 COS 正文对象。
export interface ChapterRow extends RowDataPacket {
  id: number;
  book_id: number;
  title: string;
  content: string | null;
  content_url: string | null;
  content_key: string | null;
  word_count: number;
  is_free: number;
  is_published: number;
  sort_order: number;
  created_at: string;
  updated_at: string;
}

// BatchChapterInput：批量导入章节时使用的入库字段。
export interface BatchChapterInput {
  book_id: number;
  title: string;
  content?: string | null;
  content_url?: string | null;
  content_key?: string | null;
  word_count: number;
  is_free?: 0 | 1;
  is_published?: 0 | 1;
  sort_order?: number;
}

// ChapterUpdateInput：章节更新字段，兼容旧正文和 COS 正文地址。
type ChapterUpdateInput = Partial<{
  title: string;
  content: string | null;
  content_url: string | null;
  content_key: string | null;
  word_count: number;
  is_free: 0 | 1;
  is_published: 0 | 1;
  sort_order: number;
}>;

// CHAPTER_FIELDS：章节列表和详情共用字段，不包含大正文 content。
const CHAPTER_FIELDS = `id, book_id, title, content_url, content_key, word_count, is_free, is_published, sort_order, created_at, updated_at`;

export const ChapterModel = {
  // findById：按 ID 查询章节，withContent=true 时额外读取旧库 content 作为兜底。
  async findById(id: number, withContent = false): Promise<ChapterRow | null> {
    const fields = withContent ? `${CHAPTER_FIELDS}, content` : CHAPTER_FIELDS;
    const [rows] = await pool.query<ChapterRow[]>(
      `SELECT ${fields} FROM chapters WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  // listByBook：按小说查询章节目录，默认只返回元信息，避免拉取大正文。
  async listByBook(bookId: number, params?: { keyword?: string; offset?: number; pageSize?: number; publishedOnly?: boolean }): Promise<{ list: ChapterRow[]; total: number }> {
    const where: string[] = ['book_id = ?'];
    const args: unknown[] = [bookId];
    if (params?.keyword) {
      where.push('title LIKE ?');
      args.push(`%${params.keyword}%`);
    }
    if (params?.publishedOnly) {
      where.push('is_published = 1');
    }
    const w = `WHERE ${where.join(' AND ')}`;
    const offset = params?.offset ?? 0;
    const pageSize = params?.pageSize ?? 50;
    const [rows] = await pool.query<ChapterRow[]>(
      `SELECT ${CHAPTER_FIELDS} FROM chapters ${w}
         ORDER BY sort_order ASC, id ASC
         LIMIT ? OFFSET ?`,
      [...args, pageSize, offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM chapters ${w}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  // countByBook：统计指定小说的章节数量，用于详情页快速展示章节总数。
  async countByBook(bookId: number, publishedOnly = false): Promise<number> {
    const publishSql = publishedOnly ? ' AND is_published = 1' : '';
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM chapters WHERE book_id = ?${publishSql}`,
      [bookId]
    );
    return Number(rows[0]?.total ?? 0);
  },

  // create：新增单个章节，正文可为空，优先通过 content_url/content_key 指向 COS 文件。
  async create(data: BatchChapterInput): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO chapters(book_id, title, content, content_url, content_key, word_count, is_free, is_published, sort_order)
       VALUES (?,?,?,?,?,?,?,?,?)`,
      [
        data.book_id,
        data.title,
        data.content ?? null,
        data.content_url ?? null,
        data.content_key ?? null,
        data.word_count,
        data.is_free ?? 1,
        data.is_published ?? 1,
        data.sort_order ?? 0,
      ]
    );
    return r.insertId;
  },

  // batchCreate：批量写入章节元信息，正文可只保存 COS 地址，主要用于 txt 批量导入。
  async batchCreate(chapters: BatchChapterInput[]): Promise<number> {
    if (!chapters.length) return 0;
    const values = chapters.map((chapter) => [
      chapter.book_id,
      chapter.title,
      chapter.content ?? null,
      chapter.content_url ?? null,
      chapter.content_key ?? null,
      chapter.word_count,
      chapter.is_free ?? 1,
      chapter.is_published ?? 1,
      chapter.sort_order ?? 0,
    ]);
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO chapters(book_id, title, content, content_url, content_key, word_count, is_free, is_published, sort_order)
       VALUES ?`,
      [values]
    );
    return r.affectedRows;
  },

  // update：按字段局部更新章节，调用方负责控制可更新字段。
  async update(id: number, data: ChapterUpdateInput): Promise<void> {
    const fields: string[] = [];
    const params: unknown[] = [];
    for (const [key, value] of Object.entries(data)) {
      if (value === undefined) continue;
      fields.push(`${key} = ?`);
      params.push(value);
    }
    if (!fields.length) return;
    params.push(id);
    await pool.query<ResultSetHeader>(
      `UPDATE chapters SET ${fields.join(', ')} WHERE id = ?`,
      params
    );
  },

  // batchSetPublished：批量调整章节上下架状态。
  async batchSetPublished(ids: number[], isPublished: 0 | 1): Promise<void> {
    if (!ids.length) return;
    const placeholders = ids.map(() => '?').join(',');
    await pool.query<ResultSetHeader>(
      `UPDATE chapters SET is_published = ? WHERE id IN (${placeholders})`,
      [isPublished, ...ids]
    );
  },

  // deleteById：按 ID 删除章节记录。
  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM chapters WHERE id = ?`, [id]);
  },

  // getMaxSortOrder：获取指定小说当前最大章节排序值。
  async getMaxSortOrder(bookId: number): Promise<number> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT COALESCE(MAX(sort_order),0) AS m FROM chapters WHERE book_id = ?`,
      [bookId]
    );
    return Number(rows[0]?.m ?? 0);
  },
};
