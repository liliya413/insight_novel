import path from 'path';
import COS from 'cos-nodejs-sdk-v5';
import { env } from '../config/env';

// UploadScene：图片上传业务场景，用于决定 COS 对象存放目录。
export type UploadScene = 'avatar' | 'novelCover' | 'banner' | 'icons' | 'logo' | 'image';

// UploadImageParams：图片上传入参，包含文件对象和业务场景。
interface UploadImageParams {
  file: Express.Multer.File;
  scene: UploadScene;
}

// UploadImageResult：图片上传结果，返回外链、对象路径和文件信息。
interface UploadImageResult {
  url: string;
  key: string;
  filename: string;
  size: number;
  mimetype: string;
}

// UploadTextParams：文本上传入参，用于小说章节正文这类非图片内容。
interface UploadTextParams {
  key: string;
  content: string;
  contentType?: string;
}

// UploadTextResult：文本上传结果，返回可访问地址和对象路径。
interface UploadTextResult {
  url: string;
  key: string;
  size: number;
}

// ImageType：通过文件头识别出来的真实图片类型。
interface ImageType {
  ext: string;
  mimetype: string;
}

// cosClient：腾讯云 COS 客户端，按需懒加载以避免重复初始化。
let cosClient: COS | null = null;

// pad2：日期数字补零工具，保证目录名格式统一。
function pad2(value: number): string {
  return String(value).padStart(2, '0');
}

// dateDir：生成按年月日组织的目录名。
function dateDir(date: Date = new Date()): string {
  return `${date.getFullYear()}${pad2(date.getMonth() + 1)}${pad2(date.getDate())}`;
}

// detectImageType：根据图片文件头识别真实类型，兼容微信头像临时文件的 octet-stream。
function detectImageType(buffer: Buffer): ImageType | null {
  const header = buffer.subarray(0, 12).toString('hex');
  if (header.startsWith('ffd8ff')) return { ext: '.jpg', mimetype: 'image/jpeg' };
  if (header.startsWith('89504e470d0a1a0a')) return { ext: '.png', mimetype: 'image/png' };
  if (header.startsWith('474946383761') || header.startsWith('474946383961')) return { ext: '.gif', mimetype: 'image/gif' };
  if (header.startsWith('52494646') && header.slice(16, 24) === '57454250') return { ext: '.webp', mimetype: 'image/webp' };
  return null;
}

// getImageType：根据原始 MIME 或文件头推导图片类型。
function getImageType(file: Express.Multer.File): ImageType {
  const mimeTypeMap: Record<string, ImageType> = {
    'image/jpeg': { ext: '.jpg', mimetype: 'image/jpeg' },
    'image/jpg': { ext: '.jpg', mimetype: 'image/jpeg' },
    'image/png': { ext: '.png', mimetype: 'image/png' },
    'image/webp': { ext: '.webp', mimetype: 'image/webp' },
    'image/gif': { ext: '.gif', mimetype: 'image/gif' },
  };
  return mimeTypeMap[file.mimetype] || detectImageType(file.buffer) || (() => {
    throw new Error('仅允许上传 jpeg/png/webp/gif 图片');
  })();
}

// getExt：根据原始文件名或图片类型推导图片扩展名。
function getExt(file: Express.Multer.File, imageType: ImageType): string {
  const ext = path.extname(file.originalname || '').toLowerCase();
  if (['.jpg', '.jpeg', '.png', '.webp', '.gif'].includes(ext)) return ext === '.jpeg' ? '.jpg' : ext;
  return imageType.ext;
}

// createFilename：生成避免重名的对象文件名。
function createFilename(file: Express.Multer.File, imageType: ImageType): string {
  return `${Date.now()}_${Math.floor(Math.random() * 1_000_000)}${getExt(file, imageType)}`;
}

// buildObjectKey：根据上传场景生成 COS 对象路径。
function buildObjectKey(scene: UploadScene, filename: string): string {
  if (scene === 'avatar') return `avatar/${filename}`;
  if (scene === 'novelCover') return `novel_cover/${dateDir()}/${filename}`;
  if (scene === 'banner') return `banner/${filename}`;
  if (scene === 'icons') return `icons/${filename}`;
  if (scene === 'logo') return `logo/${filename}`;
  return `image/${dateDir()}/${filename}`;
}

// normalizeDomain：整理自定义 COS/CDN 域名，避免重复斜杠。
function normalizeDomain(domain: string): string {
  const trimmed = domain.replace(/\/+$/, '');
  return /^https?:\/\//.test(trimmed) ? trimmed : `https://${trimmed}`;
}

// getCosClient：懒加载 COS 客户端并校验必要配置。
function getCosClient(): COS {
  if (!env.cos.secretId || !env.cos.secretKey || !env.cos.bucket || !env.cos.region) {
    throw new Error('腾讯云 COS 未配置，请检查 COS_SECRET_ID/COS_SECRET_KEY/COS_BUCKET/COS_REGION');
  }
  if (!cosClient) {
    cosClient = new COS({
      SecretId: env.cos.secretId,
      SecretKey: env.cos.secretKey,
    });
  }
  return cosClient;
}

// buildPublicUrl：根据自定义域名或 COS 默认返回地址生成可访问 URL。
function buildPublicUrl(key: string, location?: string): string {
  if (env.cos.domain) {
    return `${normalizeDomain(env.cos.domain)}/${key}`;
  }
  if (location) {
    return location.startsWith('http') ? location : `https://${location}`;
  }
  return `https://${env.cos.bucket}.cos.${env.cos.region}.myqcloud.com/${key}`;
}

// uploadImageToCos：将图片上传到腾讯云 COS 并返回可访问地址。
export async function uploadImageToCos(params: UploadImageParams): Promise<UploadImageResult> {
  const imageType = getImageType(params.file);
  const filename = createFilename(params.file, imageType);
  const key = buildObjectKey(params.scene, filename);
  const client = getCosClient();

  const result = await new Promise<COS.PutObjectResult>((resolve, reject) => {
    client.putObject(
      {
        Bucket: env.cos.bucket,
        Region: env.cos.region,
        Key: key,
        Body: params.file.buffer,
        ContentLength: params.file.size,
        ContentType: imageType.mimetype,
      },
      (err, data) => {
        if (err) {
          reject(err);
          return;
        }
        resolve(data);
      }
    );
  });

  return {
    url: buildPublicUrl(key, result.Location),
    key,
    filename,
    size: params.file.size,
    mimetype: imageType.mimetype,
  };
}

// uploadTextToCos：将小说章节正文等文本内容上传到 COS。
export async function uploadTextToCos(params: UploadTextParams): Promise<UploadTextResult> {
  const client = getCosClient();
  const body = Buffer.from(params.content, 'utf8');
  const result = await new Promise<COS.PutObjectResult>((resolve, reject) => {
    client.putObject(
      {
        Bucket: env.cos.bucket,
        Region: env.cos.region,
        Key: params.key,
        Body: body,
        ContentLength: body.length,
        ContentType: params.contentType || 'text/plain; charset=utf-8',
      },
      (err, data) => {
        if (err) {
          reject(err);
          return;
        }
        resolve(data);
      }
    );
  });
  return {
    url: buildPublicUrl(params.key, result.Location),
    key: params.key,
    size: body.length,
  };
}

// getTextFromCos：按对象路径读取 COS 中的文本内容。
export async function getTextFromCos(key: string): Promise<string> {
  const client = getCosClient();
  const result = await new Promise<COS.GetObjectResult>((resolve, reject) => {
    client.getObject(
      {
        Bucket: env.cos.bucket,
        Region: env.cos.region,
        Key: key,
      },
      (err, data) => {
        if (err) {
          reject(err);
          return;
        }
        resolve(data);
      }
    );
  });
  return Buffer.isBuffer(result.Body) ? result.Body.toString('utf8') : String(result.Body || '');
}

// deleteObjectFromCos：删除 COS 对象，章节删除时用于清理正文文件。
export async function deleteObjectFromCos(key: string): Promise<void> {
  const client = getCosClient();
  await new Promise<void>((resolve, reject) => {
    client.deleteObject(
      {
        Bucket: env.cos.bucket,
        Region: env.cos.region,
        Key: key,
      },
      (err) => {
        if (err) {
          reject(err);
          return;
        }
        resolve();
      }
    );
  });
}
