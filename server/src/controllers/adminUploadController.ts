import { Request, Response } from 'express';
import { uploadImageToCos, UploadScene } from '../services/cosStorage';
import { success, fail } from '../utils/response';

// sceneMap：前端上传场景到 COS 存储目录规则的白名单映射。
const sceneMap: Record<string, UploadScene> = {
  avatar: 'avatar',
  novelCover: 'novelCover',
  banner: 'banner',
  icons: 'icons',
  logo: 'logo',
  image: 'image',
};

// getUploadScene：读取并校验上传场景，默认使用通用图片目录。
function getUploadScene(scene: unknown): UploadScene {
  if (typeof scene !== 'string') return 'image';
  return sceneMap[scene] || 'image';
}

export const adminUploadController = {
  // uploadImage：统一图片上传接口，根据 scene 参数存入不同 COS 目录。
  async uploadImage(req: Request, res: Response): Promise<void> {
    if (!req.file) {
      fail(res, 400, '请选择文件');
      return;
    }

    // scene：上传业务场景，决定 COS 对象存储目录。
    const scene = getUploadScene(req.body?.scene);
    const file = await uploadImageToCos({ file: req.file, scene });

    success(res, {
      url: file.url,
      path: file.key,
      key: file.key,
      filename: file.filename,
      size: file.size,
      mimetype: file.mimetype,
      scene,
    });
  },
};
