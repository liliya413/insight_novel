import request from '@/api/request';

export function downloadExcel(url: string, params: Record<string, unknown> = {}, filename = 'export.xlsx'): Promise<void> {
  return request
    .get(url, { params, responseType: 'blob' })
    .then((blob: unknown) => {
      const objUrl = URL.createObjectURL(blob as Blob);
      const a = document.createElement('a');
      a.href = objUrl;
      a.download = filename;
      document.body.appendChild(a);
      a.click();
      a.remove();
      URL.revokeObjectURL(objUrl);
    });
}
