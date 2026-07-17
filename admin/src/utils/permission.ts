import type { AdminInfo } from './auth';

export function isSuperAdmin(info: AdminInfo | null | undefined): boolean {
  return !!info && info.role === 'super';
}

export function canAccess(info: AdminInfo | null | undefined, requireRole?: 'super' | 'normal'): boolean {
  if (!info) return false;
  if (!requireRole) return true;
  if (requireRole === 'super') return info.role === 'super';
  return true;
}
