import dayjs from 'dayjs';

export function formatDateTime(input: string | Date | null | undefined, fmt = 'YYYY-MM-DD HH:mm:ss'): string {
  if (!input) return '-';
  return dayjs(input).format(fmt);
}

export function formatDate(input: string | Date | null | undefined, fmt = 'YYYY-MM-DD'): string {
  return formatDateTime(input, fmt);
}

export function formatMoney(value: number | string | null | undefined): string {
  const n = Number(value);
  if (!Number.isFinite(n)) return '0.00';
  return n.toFixed(2);
}

export function maskPhone(phone: string | null | undefined): string {
  if (!phone) return '-';
  return phone.replace(/^(\d{3})\d{4}(\d{4})$/, '$1****$2');
}

export function shortText(text: string | null | undefined, len = 30): string {
  if (!text) return '-';
  return text.length > len ? text.slice(0, len) + '…' : text;
}
