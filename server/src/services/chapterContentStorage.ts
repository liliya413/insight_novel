import { deleteObjectFromCos, getTextFromCos, uploadTextToCos } from './cosStorage';

// SaveChapterContentParams：保存章节正文时需要的小说、章节和正文信息。
interface SaveChapterContentParams {
  bookTitle: string;
  chapterTitle: string;
  content: string;
  chapterId?: number;
  existingKey?: string | null;
}

// SaveChapterContentResult：章节正文保存结果，包含可访问地址和 COS 对象路径。
interface SaveChapterContentResult {
  contentUrl: string;
  contentKey: string;
}

// sanitizePathSegment：清理 COS 路径片段，避免斜杠和控制字符破坏目录结构。
function sanitizePathSegment(value: string, fallback: string): string {
  const cleaned = value
    .trim()
    .replace(/[\\/:*?"<>|#%{}^~[\]`]/g, '_')
    .replace(/\s+/g, '_')
    .replace(/_+/g, '_')
    .slice(0, 80);
  return cleaned || fallback;
}

// buildChapterObjectKey：按 novel/小说名/章节文件名 生成 COS 对象路径。
function buildChapterObjectKey(params: SaveChapterContentParams): string {
  if (params.existingKey) return params.existingKey;
  const bookDir = sanitizePathSegment(params.bookTitle, `book_${params.chapterId || Date.now()}`);
  const chapterName = sanitizePathSegment(params.chapterTitle, `chapter_${params.chapterId || Date.now()}`);
  const uniquePart = params.chapterId ? `chapter_${params.chapterId}` : `${Date.now()}_${Math.floor(Math.random() * 1_000_000)}`;
  return `novel/${bookDir}/${uniquePart}_${chapterName}.txt`;
}

// saveChapterContent：将章节正文写入 COS，优先覆盖原有对象路径。
export async function saveChapterContent(params: SaveChapterContentParams): Promise<SaveChapterContentResult> {
  const contentKey = buildChapterObjectKey(params);
  const result = await uploadTextToCos({
    key: contentKey,
    content: params.content,
  });
  return {
    contentUrl: result.url,
    contentKey: result.key,
  };
}

// readChapterContent：优先从 COS 读取正文，失败时回退到数据库旧正文。
export async function readChapterContent(contentKey?: string | null, fallbackContent?: string | null): Promise<string | null> {
  if (!contentKey) return fallbackContent ?? null;
  try {
    return await getTextFromCos(contentKey);
  } catch {
    return fallbackContent ?? null;
  }
}

// removeChapterContent：删除 COS 中的章节正文，删除失败不影响主业务删除。
export async function removeChapterContent(contentKey?: string | null): Promise<void> {
  if (!contentKey) return;
  try {
    await deleteObjectFromCos(contentKey);
  } catch {
    // 章节记录删除是主流程，COS 清理失败可后续通过巡检脚本补偿。
  }
}
