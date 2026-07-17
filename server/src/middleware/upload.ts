import multer from 'multer';
import { env } from '../config/env';

// ALLOWED_MIME：后台允许上传的常规图片 MIME 类型。
const ALLOWED_MIME = ['image/jpeg', 'image/jpg', 'image/png', 'image/webp', 'image/gif'];

// WECHAT_TEMP_MIME：微信小程序 chooseAvatar 临时文件常见的泛化 MIME 类型。
const WECHAT_TEMP_MIME = 'application/octet-stream';

export const imageUpload = multer({
  // storage：使用内存接收文件，由控制器上传到腾讯云 COS，不落地到服务器磁盘。
  storage: multer.memoryStorage(),
  limits: { fileSize: env.upload.maxSize },
  fileFilter(_req, file, cb) {
    if (!ALLOWED_MIME.includes(file.mimetype) && file.mimetype !== WECHAT_TEMP_MIME) {
      cb(new Error('仅允许 jpeg/png/webp/gif 图片'));
      return;
    }
    cb(null, true);
  },
});
