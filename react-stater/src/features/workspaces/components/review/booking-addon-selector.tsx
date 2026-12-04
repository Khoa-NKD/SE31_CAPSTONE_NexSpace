
import { UiText } from '@/components/ui/ui-text';
import { getAmenityIcon } from '@/features/amenities/components/amenity-icons';
import { Lock } from '@/components/ui/hugeicons';
import { useQuery } from '@tanstack/react-query';
import { amenityQueries } from '@/features/amenities/api/queries';
import { Button } from '@/components/ui/button';
import type { BookingDto } from '../../api/booking-types';

function extractSnapshotAmenityIds(booking?: BookingDto | null): number[] | null {
  if (!booking?.pricingSnapshot) return null;
  try {
    const parsed = JSON.parse(booking.pricingSnapshot);
    if (!Array.isArray(parsed?.addons)) return null;
    return parsed.addons
      .map((item: { amenityId?: unknown }) => Number(item?.amenityId))
      .filter((id: number) => Number.isFinite(id) && id > 0);
  } catch {
    return null;
  }
}

export function BookingAddonSelector({
  workspaceId,
  selectedAmenityIds,
  onSelectionChange,
  booking,
  locked,
  isRecalculating = false
}: {
  workspaceId: number;
  selectedAmenityIds: number[];
  onSelectionChange?: (amenityIds: number[]) => void;
  booking?: BookingDto | null;
  locked: boolean;
  isRecalculating?: boolean;
}) {
  const query = useQuery(amenityQueries.workspaceAmenities(workspaceId));

  const snapshotIds = extractSnapshotAmenityIds(booking);
  const selectedIds = snapshotIds ?? selectedAmenityIds;

  const toggleAmenity = (id: number, checked: boolean) => {
    if (locked || !onSelectionChange) return;
    const nextIds = checked
      ? Array.from(new Set([...selectedIds, id])).sort((a, b) => a - b)
      : selectedIds.filter((value) => value !== id);
    onSelectionChange(nextIds);
  };

  const paid = query.data?.filter((item) => Number(item.addonPricePerHour) > 0) ?? [];

  if (query.isError) {
    return (
      <div role='alert' className='rounded-lg border p-3 text-sm'>
        <UiText value={'Không tải được tiện ích bổ sung.'} />{' '}
        <Button size='sm' variant='link' onClick={() => void query.refetch()}>
          <UiText value={'Thử lại'} />
        </Button>
      </div>
    );
  }
  if (query.isPending) {
    return (
      <p className='text-xs text-muted-foreground'>
        <UiText value={'Đang tải tiện ích bổ sung…'} />
      </p>
    );
  }
  if (!paid.length) return null;

  return (
    <section className='space-y-3 border-b pb-4'>
      <div className='flex items-center justify-between gap-2'>
        <h3 className='text-sm font-semibold'>
          <UiText value={'Thêm tiện ích '} />
          <span className='font-normal text-muted-foreground'>
            <UiText value={'(tùy chọn)'} />
          </span>
        </h3>
        {locked ? (
          <span className='inline-flex items-center gap-1 rounded-full border border-border bg-muted px-2 py-0.5 text-[11px] font-medium text-muted-foreground'>
            <Lock className='size-3' aria-hidden='true' />
            <UiText value={'Đã khóa'} />
          </span>
        ) : (
          isRecalculating && (
            <span className='text-xs text-primary'>
              <UiText value={'Đang cập nhật giá...'} />
            </span>
          )
        )}
      </div>

      <p className='text-xs text-muted-foreground'>
        <UiText value={'Tính theo số giờ sử dụng thực tế, cộng VAT vào tổng thanh toán.'} />
      </p>

      {paid.map((item) => {
        const amenityId = Number(item.amenityId);
        const isChecked = selectedIds.includes(amenityId);
        const Icon = getAmenityIcon(item.icon || item.name);
        return (
          <label
            key={item.amenityId}
            className={`flex items-center gap-3 rounded-lg border p-3 text-sm transition-colors ${
              locked
                ? 'cursor-not-allowed bg-muted/40 opacity-75'
                : 'cursor-pointer hover:bg-muted/30'
            } ${isChecked ? 'border-primary/40 bg-primary/5' : 'border-border'}`}
          >
            <input
              type='checkbox'
              disabled={locked}
              checked={isChecked}
              onChange={(e) => toggleAmenity(amenityId, e.target.checked)}
              className={locked ? 'cursor-not-allowed' : 'cursor-pointer'}
            />
            <span className='flex size-9 shrink-0 items-center justify-center rounded-lg bg-primary/10 text-primary'>
              <Icon className='size-5' aria-hidden='true' />
            </span>
            <span className='flex-1 font-medium'>{item.name}</span>
            <span className='text-xs text-muted-foreground tabular-nums'>
              {Number(item.addonPricePerHour).toLocaleString('vi-VN')}
              <UiText value={' ₫/giờ'} />
            </span>
          </label>
        );
      })}

      {locked && (
        <p className='flex items-center gap-1.5 text-xs text-muted-foreground'>
          <Lock className='size-3.5 shrink-0' aria-hidden='true' />
          <span>
            <UiText value={'Tiện ích và thông tin đặt chỗ đã được chốt sau khi xác nhận.'} />
          </span>
        </p>
      )}
    </section>
  );
}
