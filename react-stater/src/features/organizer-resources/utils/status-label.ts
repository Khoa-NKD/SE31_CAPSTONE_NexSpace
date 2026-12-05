/** Translate domain states at display time while preserving their API values. */
export function resourceStatusLabel(status: string, language: string): string {
  const labels: Record<string, [string, string]> = {
    DRAFT: ['Draft', 'Bản nháp'],
    PUBLISHED: ['Published', 'Đã xuất bản'],
    ACTIVE: ['Active', 'Đang hoạt động'],
    INACTIVE: ['Inactive', 'Ngưng hoạt động'],
    MAINTENANCE: ['Maintenance', 'Bảo trì'],
    DISABLED: ['Disabled', 'Đã tắt'],
    PENDING: ['Pending review', 'Chờ duyệt'],
    SUSPENDED: ['Suspended', 'Tạm đình chỉ'],
    ARCHIVED: ['Archived', 'Đã lưu trữ']
  };
  return labels[status]?.[language === 'vi' ? 1 : 0] ?? status;
}
