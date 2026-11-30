import type { CSSProperties } from 'react';
import type { AvailabilityState } from '../organizer-resources/api/resources';
import { availabilityColors } from '../organizer-resources/utils/availability';

/** Booking lifecycle labels share the customer floor map's availability colors. */
const scheduleAvailability: Record<string, AvailabilityState> = {
  CONFIRMED: 'BOOKED',
  CHECKED_IN: 'BOOKED',
  PENDING_PAYMENT: 'LOCKED',
  PENDING_APPROVAL: 'LOCKED',
  COMPLETED: 'DISABLED',
  NO_SHOW: 'DISABLED',
  BLOCKED: 'DISABLED',
  MAINTENANCE: 'MAINTENANCE'
};

export function scheduleStyle(status: string): CSSProperties {
  const state = scheduleAvailability[status];
  if (!state) return {};
  const color = availabilityColors[state];
  return { borderColor: color, backgroundColor: `${color}33` };
}

export const scheduleTone: Record<string, string> = {
  CONFIRMED: 'text-rose-700 dark:text-rose-200',
  CHECKED_IN: 'text-rose-700 dark:text-rose-200',
  PENDING_PAYMENT: 'text-amber-700 dark:text-amber-200',
  PENDING_APPROVAL: 'text-amber-700 dark:text-amber-200',
  COMPLETED: 'text-slate-700 dark:text-slate-200',
  NO_SHOW: 'text-slate-700 dark:text-slate-200',
  BLOCKED: 'text-slate-700 dark:text-slate-200',
  MAINTENANCE: 'text-purple-700 dark:text-purple-200'
};
export function scheduleStatus(status: string, c: (en: string, vi: string) => string) {
  return (
    {
      CONFIRMED: c('Confirmed', 'Đã xác nhận'),
      CHECKED_IN: c('Checked in', 'Đã nhận chỗ'),
      PENDING_PAYMENT: c('Payment hold', 'Đang giữ chỗ / chờ thanh toán'),
      PENDING_APPROVAL: c('Pending approval', 'Chờ duyệt'),
      COMPLETED: c('Completed', 'Hoàn thành'),
      NO_SHOW: c('No show', 'Không đến'),
      BLOCKED: c('Unavailable', 'Ngừng nhận đặt'),
      MAINTENANCE: c('Maintenance', 'Bảo trì')
    }[status] ?? status
  );
}
