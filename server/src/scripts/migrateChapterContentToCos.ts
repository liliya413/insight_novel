import { RowDataPacket } from 'mysql2';
import { pool } from '../config/database';
import { saveChapterContent } from '../services/chapterContentStorage';

// ChapterContentRow：待迁移章节查询结果，包含小说名和旧库正文。
interface ChapterContentRow extends RowDataPacket {
  id: number;
  book_id: number;
  book_title: string;
  title: string;
  content: string;
}

// MIGRATE_BATCH_SIZE：单轮迁移数量，避免一次性加载过多正文到内存。
const MIGRATE_BATCH_SIZE = Number(process.env.MIGRATE_BATCH_SIZE || 50);

// CLEAR_CHAPTER_CONTENT：是否在上传成功后清空旧 content 字段，1 表示清空数据库正文。
const CLEAR_CHAPTER_CONTENT = process.env.CLEAR_CHAPTER_CONTENT === '1';

// fetchPendingChapters：读取尚未迁移到 COS 的旧正文章节。
async function fetchPendingChapters(): Promise<ChapterContentRow[]> {
  const [rows] = await pool.query<ChapterContentRow[]>(
    `SELECT c.id, c.book_id, b.title AS book_title, c.title, c.content
       FROM chapters c
       INNER JOIN books b ON b.id = c.book_id
      WHERE c.content IS NOT NULL
        AND c.content <> ''
        AND (c.content_key IS NULL OR c.content_key = '')
      ORDER BY c.id ASC
      LIMIT ?`,
    [MIGRATE_BATCH_SIZE]
  );
  return rows;
}

// migrateOneChapter：上传单章旧正文并回填 COS 字段。
async function migrateOneChapter(chapter: ChapterContentRow): Promise<void> {
  const savedContent = await saveChapterContent({
    bookTitle: chapter.book_title,
    chapterTitle: chapter.title,
    chapterId: chapter.id,
    content: chapter.content,
  });
  await pool.query(
    `UPDATE chapters
        SET content_url = ?,
            content_key = ?,
            content = ?
      WHERE id = ?`,
    [
      savedContent.contentUrl,
      savedContent.contentKey,
      CLEAR_CHAPTER_CONTENT ? null : chapter.content,
      chapter.id,
    ]
  );
}

// main：循环迁移旧正文，直到没有待迁移章节。
async function main(): Promise<void> {
  let total = 0;
  while (true) {
    const chapters = await fetchPendingChapters();
    if (!chapters.length) break;
    for (const chapter of chapters) {
      await migrateOneChapter(chapter);
      total += 1;
      console.log(`migrated chapter ${chapter.id}: ${chapter.book_title}/${chapter.title}`);
    }
  }
  console.log(`done, migrated ${total} chapters`);
}

main()
  .catch((error) => {
    console.error(error);
    process.exitCode = 1;
  })
  .finally(async () => {
    await pool.end();
  });
