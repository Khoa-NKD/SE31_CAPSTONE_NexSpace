
import { UiText } from '@/components/ui/ui-text';
import { PhysicalFloorMeasurements } from './physical-floor-measurements';
import { Building2, Layers3, CheckCircle2, AlertCircle } from '@/components/ui/hugeicons';
import { Button } from '@/components/ui/button';
import { useLanguage } from '@/features/landing/context/language-context';
import type { Building } from '../api/buildings';
import {
  floorBatchSelection,
  initialFloorSelection,
  type FloorSelection
} from '../utils/floor-batch-selection';

const selectClass = 'h-10 w-full rounded-xl border border-input bg-background px-3 text-sm';
export function FloorBatchSelector({
  buildings,
  value,
  onChange,
  result,
  fixedBuilding,
  disabled = false,
  onMeasurementEditingChange
}: {
  buildings: Building[];
  value: FloorSelection;
  onChange: (value: FloorSelection) => void;
  result: ReturnType<typeof floorBatchSelection>;
  fixedBuilding?: number;
  disabled?: boolean;
  onMeasurementEditingChange?: (editing: boolean) => void;
}) {
  const { language } = useLanguage();
  const c = (en: string, vi: string) => (language === 'vi' ? vi : en);
  const building = buildings.find((b) => b.id === value.buildingId);
  const set = (patch: Partial<FloorSelection>) => onChange({ ...value, ...patch });
  return (
    <div className='space-y-4'>
      <label className='block space-y-2 text-sm font-medium'>
        <span className='flex gap-2'>
          <Building2 className='size-4 text-primary' />
          {c('Building', 'Tòa nhà')}
        </span>
        <select
          className={selectClass}
          value={value.buildingId}
          disabled={!!fixedBuilding}
          onChange={(e) =>
            onChange({ ...initialFloorSelection(Number(e.target.value)), mode: value.mode })
          }
        >
          <option value={0}>{c('Choose a building', 'Chọn tòa nhà')}</option>
          {buildings.map((b) => (
            <option key={b.id} value={b.id}>
              {b.name}
            </option>
          ))}
        </select>
      </label>
      {building && <p className='text-xs text-muted-foreground'>{building.address}</p>}
      <div className='rounded-xl border border-primary/20 bg-primary/5 px-4 py-3 text-sm text-muted-foreground'>
        <p>
          {c(
            'A building can host multiple workspaces. This workspace can use one or more floors within a single building.',
            'Một tòa nhà có thể có nhiều workspace. Workspace này được sử dụng một hoặc nhiều tầng trong cùng một tòa nhà.'
          )}
        </p>
        <p className='mt-1 text-xs'>
          {c(
            'Each linked layout uses the entire selected floor.',
            'Mỗi sơ đồ liên kết sử dụng toàn bộ tầng đã chọn.'
          )}
        </p>
      </div>
      <div className='grid grid-cols-3 gap-1 rounded-xl border border-border bg-muted/40 p-1'>
        {(['single', 'range', 'multiple'] as const).map((mode) => (
          <Button
            key={mode}
            type='button'
            size='sm'
            variant={value.mode === mode ? 'default' : 'ghost'}
            className='rounded-lg text-xs'
            aria-pressed={value.mode === mode}
            onClick={() => set({ mode })}
          >
            {
              {
                single: c('One floor', 'Một tầng'),
                range: c('Floor range', 'Khoảng tầng'),
                multiple: c('Multiple floors', 'Nhiều tầng')
              }[mode]
            }
          </Button>
        ))}
      </div>
      {!building ? (
        <p className='rounded-xl border border-dashed p-5 text-center text-sm text-muted-foreground'>
          {c(
            'Choose a building to select its floors.',
            'Chọn tòa nhà để chọn các tầng của tòa nhà đó.'
          )}
        </p>
      ) : value.mode === 'single' ? (
        <label className='block space-y-2 text-sm'>
          {c('Physical floor', 'Tầng vật lý')}
          <select
            className={selectClass}
            value={value.single}
            onChange={(e) => set({ single: Number(e.target.value) })}
          >
            <option value={0}>{c('Choose a floor', 'Chọn tầng')}</option>
            {building.floors.map((f) => (
              <option key={f.id} value={f.id}>
                {c('Floor', 'Tầng')} {f.floorNumber} · {f.occupants.length}<UiText value={" workspace"} /></option>
            ))}
          </select>
        </label>
      ) : value.mode === 'range' ? (
        <div className='grid grid-cols-2 gap-3'>
          {(['from', 'to'] as const).map((key) => (
            <label key={key} className='space-y-2 text-sm'>
              {key === 'from' ? c('From floor', 'Từ tầng') : c('To floor', 'Đến tầng')}
              <select
                className={selectClass}
                value={value[key]}
                onChange={(e) => set({ [key]: e.target.value })}
              >
                <option value=''>{c('Select', 'Chọn tầng')}</option>
                {building.floors.map((f) => (
                  <option key={f.id} value={f.floorNumber}>
                    {c('Floor', 'Tầng')} {f.floorNumber}
                  </option>
                ))}
              </select>
            </label>
          ))}
        </div>
      ) : (
        <div className='grid max-h-44 grid-cols-2 gap-2 overflow-y-auto rounded-xl border border-border p-3 sm:grid-cols-4'>
          {building.floors.map((f) => (
            <label
              key={f.id}
              className={`flex cursor-pointer items-center gap-2 rounded-lg border px-3 py-2 text-xs ${value.ids.includes(f.id) ? 'border-primary/30 bg-primary/5 text-primary' : 'border-border'}`}
            >
              <input
                type='checkbox'
                checked={value.ids.includes(f.id)}
                onChange={(e) =>
                  set({
                    ids: e.target.checked
                      ? [...value.ids, f.id]
                      : value.ids.filter((id) => id !== f.id)
                  })
                }
              />
              {c('Floor', 'Tầng')} {f.floorNumber}
            </label>
          ))}
        </div>
      )}
      {building && building.floors.length === 0 && (
        <p className='text-sm text-muted-foreground'>
          {c('This building has no physical floors yet.', 'Tòa nhà này chưa có tầng vật lý.')}
        </p>
      )}
      {result.error && (
        <p role='alert' className='rounded-xl bg-destructive/10 p-3 text-sm text-destructive'>
          {result.error === 'missing'
            ? c(
                'Some floors in this range do not exist. Select individual floors instead.',
                'Có tầng trong khoảng chưa tồn tại. Hãy chọn riêng những tầng hiện có.'
              )
            : result.error === 'limit'
              ? c('Select no more than 100 floors per operation.', 'Mỗi lần chọn tối đa 100 tầng.')
              : c(
                  'The start floor must not be above the end floor.',
                  'Tầng bắt đầu phải nhỏ hơn hoặc bằng tầng kết thúc.'
                )}
        </p>
      )}
      {!!result.rows.length && (
        <section className='space-y-3'>
          <header className='flex items-center justify-between gap-3 rounded-xl border border-border bg-muted/25 px-4 py-3'>
            <div>
              <h3 className='flex items-center gap-2 text-sm font-semibold'>
                <Layers3 className='size-4 text-primary' />
                {c('Review selected floors', 'Kiểm tra các tầng đã chọn')}
              </h3>
              <p className='mt-1 text-xs text-muted-foreground'>
                {c(
                  'Confirm the real dimensions of each floor before linking.',
                  'Xác nhận kích thước thực của từng tầng trước khi liên kết.'
                )}
              </p>
            </div>
            <span className='rounded-full bg-primary/10 px-3 py-1 text-xs font-semibold text-primary'>
              {result.rows.length} {c('floors', 'tầng')}
            </span>
          </header>
          <div className='grid gap-4 lg:grid-cols-2'>
            {result.rows.map(({ floor, problem }) => {
              return (
                <article
                  key={floor.id}
                  className={
                    problem
                      ? 'min-w-0 space-y-3 rounded-2xl border border-destructive/30 bg-destructive/5 p-4'
                      : 'min-w-0 space-y-3 rounded-2xl border border-border bg-card p-4 shadow-sm'
                  }
                >
                  <div className='flex items-center justify-between gap-3'>
                    <h4 className='flex items-center gap-2 text-sm font-semibold'>
                      {problem ? (
                        <AlertCircle className='size-4 text-destructive' />
                      ) : (
                        <CheckCircle2 className='size-4 text-emerald-500' />
                      )}
                      {c('Floor', 'Tầng')} {floor.floorNumber}
                    </h4>
                  </div>
                  <PhysicalFloorMeasurements
                    buildingId={value.buildingId}
                    floor={floor}
                    disabled={disabled}
                    onEditingChange={onMeasurementEditingChange}
                  />
                  {problem && (
                    <p
                      role='alert'
                      className='rounded-lg bg-destructive/10 px-3 py-2 text-xs text-destructive'
                    >
                      {problem === 'measurements' ? c('Set the real floor dimensions first.', 'Thiết lập kích thước thực của tầng trước khi liên kết.') : problem === 'duplicate'
                        ? c(
                            'This workspace already has a layout here. Open or map that layout.',
                            'Workspace đã có sơ đồ tại tầng này. Hãy mở hoặc liên kết sơ đồ cũ.'
                          )
                        : problem === 'occupied'
                          ? c(
                              'This floor already has a linked layout.',
                              'Tầng này đã có sơ đồ liên kết.'
                            )
                          : problem === 'name'
                            ? c('Enter a layout name.', 'Nhập tên sơ đồ.')
                            : c(
                                'The floor dimensions are invalid.',
                                'Kích thước tầng không hợp lệ.'
                              )}
                    </p>
                  )}
                </article>
              );
            })}
          </div>
        </section>
      )}
    </div>
  );
}
