export function formatDateTime(input: string | number | Date | null | undefined, fmt = 'YYYY-MM-DD HH:mm'): string {
  if (!input) return '-';
  const d = new Date(input);
  if (Number.isNaN(d.getTime())) return '-';
  const pad = (n: number) => String(n).padStart(2, '0');
  return fmt
    .replace('YYYY', String(d.getFullYear()))
    .replace('MM', pad(d.getMonth() + 1))
    .replace('DD', pad(d.getDate()))
    .replace('HH', pad(d.getHours()))
    .replace('mm', pad(d.getMinutes()))
    .replace('ss', pad(d.getSeconds()));
}

export function formatWordCount(n: number | string | undefined): string {
  const v = Number(n || 0);
  if (v >= 10000) return (v / 10000).toFixed(1) + '万字';
  return v + '字';
}

export function formatHot(n: number | string | undefined): string {
  const v = Number(n || 0);
  if (v >= 10000) return (v / 10000).toFixed(1) + 'w';
  return String(v);
}

export function formatMoney(v: string | number | null | undefined): string {
  const n = Number(v);
  return Number.isFinite(n) ? n.toFixed(2) : '0.00';
}
