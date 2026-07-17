import { Request, Response } from 'express';
import { SystemSettingsModel } from '../models/systemSettings';
import { success } from '../utils/response';

// splitSettingList：把逗号分隔的系统配置转换成小程序可直接遍历的数组。
function splitSettingList(value?: string): string[] {
  return String(value || '')
    .split(',')
    .map((item) => item.trim())
    .filter(Boolean);
}

export const settingsController = {
  async publicInfo(_req: Request, res: Response): Promise<void> {
    const settings = await SystemSettingsModel.publicMap([
      'site_name',
      'site_logo',
      'site_description',
      'user_agreement_url',
      'privacy_policy_url',
      'about_us',
      'home_channels',
      'hot_search_keywords',
    ]);

    success(res, {
      siteName: settings.site_name || '星见小说',
      siteLogo: settings.site_logo || '',
      siteDescription: settings.site_description || '',
      userAgreementUrl: settings.user_agreement_url || '',
      privacyPolicyUrl: settings.privacy_policy_url || '',
      aboutUs: settings.about_us || '',
      homeChannels: splitSettingList(settings.home_channels),
      hotSearchKeywords: splitSettingList(settings.hot_search_keywords),
    });
  },
};
