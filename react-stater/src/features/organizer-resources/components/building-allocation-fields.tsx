
import { Spinner as LoaderCircle } from '@/components/ui/spinner';
import { PhysicalFloorMeasurements } from './physical-floor-measurements';
import { useState } from 'react';
import { useQuery } from '@tanstack/react-query';
import { Building2, Layers3, MapPin } from '@/components/ui/hugeicons';
import { useAuthStore } from '@/features/auth/store/auth-store';
import { useLanguage } from '@/features/landing/context/language-context';
import { Button } from '@/components/ui/button';
import { buildingsOptions } from '../api/buildings';

const selectClass = 'h-10 w-full rounded-xl border border-input bg-background px-3 text-sm';
export function BuildingAllocationFields({
  value,
  onChange,
  disabled = false,
  buildingId: fixedBuilding,
  error,
  onMeasurementEditingChange
}: {
  value: number | null;
  onChange: (value: number | null) => void;
  disabled?: boolean;
  buildingId?: number;
  error?: string;
  onMeasurementEditingChange?: (editing: boolean) => void;
}) {
  const actor = useAuthStore((s) => s.user?.id ?? 0);
  const { language } = useLanguage();
  const c = (en: string, vi: string) => (language === 'vi' ? vi : en);
  const query = useQuery({ ...buildingsOptions(actor), enabled: actor > 0 });
  const [buildingId, setBuildingId] = useState(fixedBuilding ?? 0);
  const building = query.data?.find((b) => b.id === buildingId);
  const physical = building?.floors.find((f) => f.id === value);
  return (
    <div className='space-y-4'>
      <div className='flex items-start justify-between gap-3 rounded-2xl border border-primary/15 bg-primary/5 p-4'>
        <div className='flex gap-3'>
          <Building2 className='mt-1 size-5 shrink-0 text-primary' />
          <div>
            <p className='text-sm font-semibold'>
              {c(
                'Use the entire physical floor',
                'Sử dụng toàn bộ tầng vật lý'
              )}
            </p>
            <p className='mt-1 text-xs leading-relaxed text-muted-foreground'>
              {c(
                'Choose an existing building and floor. Seats, rooms and bookings remain assigned to this workspace.',
                'Chọn tòa nhà và tầng đã có. Ghế, phòng và booking vẫn được phân biệt theo workspace; Organizer quản lý tất cả.'
              )}
            </p>
          </div>
        </div>
      </div>
      {query.isPending ? (
        <p className='flex items-center gap-2 text-sm text-muted-foreground'>
          <LoaderCircle className='size-4' />
          {c('Loading buildings…', 'Đang tải tòa nhà…')}
        </p>
      ) : query.isError ? (
        <div role='alert' className='text-sm text-destructive'>
          {query.error.message}
          <Button type='button' variant='ghost' onClick={() => void query.refetch()}>
            {c('Retry', 'Thử lại')}
          </Button>
        </div>
      ) : (
        <>
          <div className='grid gap-4 sm:grid-cols-2'>
            <label className='space-y-2 text-sm font-medium'>
              <span className='flex items-center gap-2'>
                <Building2 className='size-4' />
                {c('Building', 'Tòa nhà')}
              </span>
              <select
                className={selectClass}
                value={buildingId}
                disabled={disabled || !!fixedBuilding}
                onChange={(e) => {
                  setBuildingId(Number(e.target.value));
                  onChange(null);
                }}
              >
                <option value={0}>{c('Choose a building', 'Chọn tòa nhà')}</option>
                {query.data?.map((b) => (
                  <option key={b.id} value={b.id}>
                    {b.name}
                  </option>
                ))}
              </select>
            </label>
            <label className='space-y-2 text-sm font-medium'>
              <span className='flex items-center gap-2'>
                <Layers3 className='size-4' />
                {c('Physical floor', 'Tầng vật lý')}
              </span>
              <select
                className={selectClass}
                value={value ?? 0}
                disabled={disabled || !building}
                onChange={(e) => onChange(Number(e.target.value) || null)}
              >
                <option value={0}>{c('Choose an existing floor', 'Chọn tầng đã có')}</option>
                {building?.floors.map((f) => (
                  <option key={f.id} value={f.id}>
                    {c('Floor', 'Tầng')} {f.floorNumber}
                  </option>
                ))}
              </select>
            </label>
          </div>
          {building && (
            <p className='flex gap-2 text-xs text-muted-foreground'>
              <MapPin className='size-4 shrink-0' />
              {building.address}
            </p>
          )}
          {!query.data?.length && (
            <p className='text-sm text-muted-foreground'>
              {c(
                'No buildings are available. Add them through building management first.',
                'Chưa có tòa nhà để chọn. Cần thêm dữ liệu tòa nhà trước.'
              )}
            </p>
          )}
          {physical && (
            <PhysicalFloorMeasurements
              key={physical.id}
              buildingId={buildingId}
              floor={physical}
              disabled={disabled}
              onEditingChange={onMeasurementEditingChange}
            />
          )}
          {error && (
            <p role='alert' className='rounded-xl bg-destructive/10 p-3 text-sm text-destructive'>
              {error}
            </p>
          )}
        </>
      )}
    </div>
  );
}
