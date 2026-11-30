import { Building2, Users, DoorOpen, CalendarCheck, Star } from '@/components/ui/hugeicons';
import { useOrganizerCopy } from '@/hooks/use-organizer-copy';
import type { OrganizerWorkspace } from '../types';

export function WorkspaceFacts({
  workspace,
  compact = false
}: {
  workspace: OrganizerWorkspace;
  compact?: boolean;
}) {
  const c = useOrganizerCopy();
  const chipClass = compact
    ? 'inline-flex items-center gap-1.5 rounded-md bg-muted/35 px-1.5 py-1 text-[11px] text-muted-foreground'
    : 'inline-flex items-center gap-1.5 rounded-md border bg-muted/30 px-2 py-1.5';
  return (
    <div
      className={
        compact
          ? 'grid min-h-10 grid-cols-[minmax(0,1fr)_112px] items-center gap-3'
          : 'flex flex-wrap items-center justify-between gap-3'
      }
    >
      <div
        className={
          compact
            ? 'flex min-h-10 flex-wrap content-center items-center gap-x-2 gap-y-1 text-xs'
            : 'flex flex-wrap items-center gap-2 text-xs'
        }
      >
        {workspace.bookingCount != null && Number.isFinite(workspace.bookingCount) && (
          <span className={chipClass}>
            <CalendarCheck className='size-3.5 text-muted-foreground' />
            <span className='font-medium tabular-nums'>
              {workspace.bookingCount.toLocaleString('vi-VN')}
            </span>{' '}
            {c('bookings', 'lượt đặt')}
          </span>
        )}
        {workspace.areaSqm != null && workspace.areaSqm > 0 && (
          <span className={chipClass} title={c('Usable area', 'Diện tích sử dụng')}>
            <Building2 className='size-3.5 text-muted-foreground' />
            {workspace.areaSqm.toLocaleString('vi-VN', { maximumFractionDigits: 2 })} m²
          </span>
        )}
        {workspace.desksCount != null && workspace.desksCount > 0 && (
          <span className={chipClass}>
            <Users className='size-3.5 text-muted-foreground' />
            {workspace.desksCount} {c('seats', 'ghế')}
          </span>
        )}
        {workspace.meetingRoomsCount != null && workspace.meetingRoomsCount > 0 && (
          <span className={chipClass}>
            <DoorOpen className='size-3.5 text-muted-foreground' />
            {workspace.meetingRoomsCount} {c('meeting rooms', 'phòng họp')}
          </span>
        )}
        {compact &&
          workspace.reviewsCount != null &&
          workspace.reviewsCount > 0 &&
          Number.isFinite(workspace.rating) &&
          workspace.rating > 0 && (
            <span className={chipClass} title={c('Customer reviews', 'Đánh giá của khách')}>
              <Star className='size-3.5 fill-amber-400 text-amber-500' />
              <span className='font-semibold tabular-nums text-foreground'>
                {workspace.rating.toLocaleString('vi-VN', { maximumFractionDigits: 1 })}
              </span>
              <span>({workspace.reviewsCount.toLocaleString('vi-VN')})</span>
            </span>
          )}
        {compact && workspace.reviewsCount === 0 && (
          <span className='inline-flex items-center gap-1 text-[10px] text-muted-foreground/75'>
            <Star className='size-3' />
            {c('No reviews yet', 'Chưa có đánh giá')}
          </span>
        )}
      </div>
      {workspace.startingPricePerHour != null && workspace.startingPricePerHour > 0 && (
        <p
          className={
            compact
              ? 'flex min-h-10 w-28 flex-col justify-center border-l border-border/70 pl-3 text-right text-xs text-muted-foreground'
              : 'text-xs text-muted-foreground'
          }
        >
          <span className={compact ? 'mb-0.5 block text-[10px]' : undefined}>
            {compact ? c('Starting price', 'Giá từ') : c('From ', 'Từ ')}
          </span>
          <span className='whitespace-nowrap text-sm font-semibold tabular-nums text-primary'>
            {new Intl.NumberFormat('vi-VN', {
              style: 'currency',
              currency: 'VND',
              maximumFractionDigits: 0
            }).format(workspace.startingPricePerHour)}
            <span className='ml-0.5 text-[10px] font-normal text-muted-foreground'>
              /{c('hour', 'giờ')}
            </span>
          </span>
        </p>
      )}
      {compact &&
        !(workspace.startingPricePerHour != null && workspace.startingPricePerHour > 0) && (
          <p className='flex min-h-10 w-28 flex-col justify-center border-l border-border/70 pl-3 text-right text-xs text-muted-foreground'>
            <span className='mb-0.5 block text-[10px]'>{c('Starting price', 'Giá từ')}</span>
            <span className='whitespace-nowrap text-[11px] font-medium'>
              {c('Not available', 'Chưa có giá')}
            </span>
          </p>
        )}
    </div>
  );
}
