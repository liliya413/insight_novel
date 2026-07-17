import { ResultSetHeader, RowDataPacket } from 'mysql2';
import { pool } from '../config/database';
import { BookListItem } from './book';

// HomeConfigRow：首页频道配置的原始数据库行。
export interface HomeConfigRow extends RowDataPacket {
  id: number;
  slot_index: number;
  channel_key: string;
  book_id: number | null;
  sort_order: number;
  is_active: number;
  created_at: string;
  updated_at: string;
}

// HomeConfigItem：首页频道配置的展示数据，包含关联小说和频道文案。
export interface HomeConfigItem extends HomeConfigRow {
  book: BookListItem | null;
  channel_label: string;
}

// CHANNEL_LABELS：频道 key 和前端展示文案的映射。
const CHANNEL_LABELS: Record<string, string> = {
  recommend: '推荐',
  male: '男生',
  female: '女生',
  publish: '出版',
};

// DEFAULT_HOME_SLOTS：首页默认四个频道位，和前台顺序保持一致。
const DEFAULT_HOME_SLOTS = [
  { slot_index: 0, channel_key: 'recommend' },
  { slot_index: 1, channel_key: 'male' },
  { slot_index: 2, channel_key: 'female' },
  { slot_index: 3, channel_key: 'publish' },
];

// BOOK_FIELDS：首页推荐位需要展示的小说字段。
const BOOK_FIELDS = `b.id, b.title, b.author_id, b.category_id, b.cover_image, b.description,
  b.word_count, b.chapter_count, b.status, b.is_recommended, b.is_vip, b.sort_weight,
  b.rating, b.view_count, b.like_count, b.created_at, b.updated_at`;

// ensureTables：创建首页频道配置表。
async function ensureTables(): Promise<void> {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS home_featured (
      id INT UNSIGNED NOT NULL AUTO_INCREMENT,
      slot_index TINYINT UNSIGNED NOT NULL,
      channel_key VARCHAR(50) NOT NULL,
      book_id INT UNSIGNED DEFAULT NULL,
      sort_order INT NOT NULL DEFAULT 0,
      is_active TINYINT(1) NOT NULL DEFAULT 1,
      created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
      updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      PRIMARY KEY (id),
      UNIQUE KEY uk_slot_index (slot_index),
      KEY idx_is_active_sort (is_active, sort_order)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='首页频道配置表'
  `);
}

// ensureDefaults：补齐默认频道位，保证新环境也能直接展示。
async function ensureDefaults(): Promise<void> {
  await ensureTables();
  for (const slot of DEFAULT_HOME_SLOTS) {
    await pool.query<ResultSetHeader>(
      `INSERT INTO home_featured(slot_index, channel_key, book_id, sort_order, is_active)
       VALUES (?,?,?,?,1)
       ON DUPLICATE KEY UPDATE channel_key = VALUES(channel_key)`,
      [slot.slot_index, slot.channel_key, null, slot.slot_index]
    );
  }
}

// findBookById：根据小说 ID 获取首页卡片需要的小说信息。
async function findBookById(bookId: number): Promise<BookListItem | null> {
  const [rows] = await pool.query<BookListItem[]>(
    `SELECT ${BOOK_FIELDS}, u.nickname AS author_name, c.name AS category_name
       FROM books b
       LEFT JOIN users u ON u.id = b.author_id
       LEFT JOIN categories c ON c.id = b.category_id
      WHERE b.id = ? LIMIT 1`,
    [bookId]
  );
  return rows[0] || null;
}

// resolveChannelLabel：根据频道 key 返回展示名称。
function resolveChannelLabel(channelKey: string): string {
  return CHANNEL_LABELS[channelKey] || channelKey || '未知频道';
}

export const HomeConfigModel = {
  // listAll：获取全部频道配置，并补充关联小说和频道文案。
  async listAll(): Promise<HomeConfigItem[]> {
    await ensureDefaults();
    const [rows] = await pool.query<HomeConfigRow[]>(
      `SELECT id, slot_index, channel_key, book_id, sort_order, is_active, created_at, updated_at
         FROM home_featured
        ORDER BY slot_index ASC`
    );
    return Promise.all(
      rows.map(async (row) => ({
        ...row,
        book: row.book_id ? await findBookById(Number(row.book_id)) : null,
        channel_label: resolveChannelLabel(row.channel_key),
      }))
    );
  },

  // listActive：获取启用中的频道配置。
  async listActive(): Promise<HomeConfigItem[]> {
    const rows = await this.listAll();
    return rows.filter((row) => row.is_active);
  },

  // upsertMany：批量写入频道配置。
  async upsertMany(items: Array<{ slot_index: number; channel_key: string; book_id?: number | null; sort_order?: number; is_active?: 0 | 1 }>): Promise<void> {
    await ensureDefaults();
    for (const item of items) {
      await pool.query<ResultSetHeader>(
        `INSERT INTO home_featured(slot_index, channel_key, book_id, sort_order, is_active)
         VALUES (?,?,?,?,?)
         ON DUPLICATE KEY UPDATE
           channel_key = VALUES(channel_key),
           book_id = VALUES(book_id),
           sort_order = VALUES(sort_order),
           is_active = VALUES(is_active)`,
        [
          item.slot_index,
          item.channel_key,
          item.book_id ?? null,
          item.sort_order ?? item.slot_index,
          item.is_active ?? 1,
        ]
      );
    }
  },
};
