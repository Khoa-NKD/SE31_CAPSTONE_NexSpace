import { Spinner as LoaderCircle } from '@/components/ui/spinner';
import { UiText } from '@/components/ui/ui-text';
import { translateUiText } from '@/lib/ui-translation';
import { useApplicationNotice } from '@/features/organizer-application/hooks/use-application-notice';
import { useRef, useState } from 'react';
import { useQueries, useQueryClient } from '@tanstack/react-query';
import {
  Layers3,
  Check,
  Pencil,
  AlertCircle,
  Focus,
  Chair,
  DoorOpen
} from '@/components/ui/hugeicons';
import { useLanguage } from '@/features/landing/context/language-context';
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogDescription
} from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { Badge } from '@/components/ui/badge';
import { floorLayoutOptions, publishResourceFloor, saveFloorDecorations } from '../api/resources';
import type { FloorDecoration, FloorLayout, FloorOption } from '../api/resources';
import { floorNeedsPublication, savedFloorDimensions } from '../utils/floor-publishing';
import { FloorLayoutPreview } from './floor-layout-preview';

import { FloorDecorationEditor } from './floor-decoration-editor';

export function ResourceFloorManager({
  actorId,
  workspaceId,
  floors,
  writable,
  onClose,
  onSaved,
  onFix
}: {
  actorId: number;
  workspaceId: number;
  floors: FloorOption[];
  writable: boolean;
  onClose: () => void;
  onSaved: () => Promise<void>;
  onFix: (id: number) => void;
}) {
  const { language } = useLanguage();
  const c = (en: string, vi: string) => (language === 'vi' ? vi : en);
  const client = useQueryClient();
  // Sort a copy without mutating the cached options.
  // oxlint-disable-next-line unicorn/no-array-sort
  const orderedFloors = [...floors].sort((left, right) => left.floorNumber - right.floorNumber);
  const [selectedFloorId, setFloorId] = useState<number | null>(null);
  const currentFloor = orderedFloors.find((floor) => floor.id === selectedFloorId) ??
    orderedFloors.find((floor) => floor.floorNumber === 1) ?? orderedFloors[0];
  const floorId = currentFloor?.id ?? 0;
  const [previewFocus, setPreviewFocus] = useState<{ key: string | null; sequence: number }>({
    key: null,
    sequence: 0
  });
  const focusObject = (key: string | null) =>
    setPreviewFocus((current) => ({ key, sequence: current.sequence + 1 }));
  const [decoration, setDecoration] = useState<FloorDecoration | null>(null);
  const [removingDecoration, setRemovingDecoration] = useState<FloorDecoration | null>(null);
  const [confirmed, setConfirmed] = useState(false);
  const [busy, setBusy] = useState(false);
  const publishing = useRef(false);
  const [error, setError] = useState('');
  const [success, setSuccess] = useState('');
  useApplicationNotice(success, '', busy);
  const floorQueries = useQueries({
    queries: orderedFloors.map((floor) => ({
      ...floorLayoutOptions(actorId, workspaceId, floor.id),
      refetchOnMount: 'always' as const
    }))
  });
  const query = floorQueries[orderedFloors.findIndex((floor) => floor.id === floorId)];
  const layout = query?.data;
  const canvas = layout && savedFloorDimensions(layout);
  const layouts = floorQueries.flatMap((result) => result.data ? [result.data] : []);
  const complete = layouts.length === orderedFloors.length && floorQueries.every((result) => !result.isError);
  const loadingFloors = floorQueries.some((result) => result.isFetching);
  const pending = layouts.filter(floorNeedsPublication);
  const allPublished = complete && layouts.length > 0 && !pending.length;

  function cacheLayout(saved: FloorLayout) {
    client.setQueryData(floorLayoutOptions(actorId, workspaceId, saved.floor.id).queryKey, saved);
  }

  async function saveObjects(items: FloorDecoration[]) {
    if (!layout || !canvas || busy || !writable)
      throw new Error(c('Layout cannot be changed right now.', 'Hiện không thể thay đổi bố trí.'));
    setBusy(true);
    setError('');
    setConfirmed(false);
    try {
      cacheLayout(await saveFloorDecorations(workspaceId, layout, items, String(canvas.width), String(canvas.height)));
      await onSaved();
      setSuccess(
        c(
          'Layout draft saved. Publish when ready.',
          'Đã lưu bố trí nháp. Xuất bản để cập nhật sơ đồ phía người dùng.'
        )
      );
    } finally {
      setBusy(false);
    }
  }
  const missing =
    layout?.resources.filter(
      (item) => item.posX === null || item.posY === null || !item.width || !item.height
    ) ?? [];
  async function publish() {
    if (publishing.current || busy || !writable || !confirmed || !complete || loadingFloors || allPublished) return;
    setError('');
    setSuccess('');
    const invalid = pending.find((floor) =>
      !floor.editableLayout || !savedFloorDimensions(floor) ||
      floor.resources.some((item) => item.posX == null || item.posY == null || !item.width || !item.height)
    );
    if (invalid) {
      setFloorId(invalid.floor.id);
      focusObject(null);
      setError(
        c(
          `Floor ${invalid.floor.floorNumber} needs a valid layout and complete resource positions before publishing.`,
          `Tầng ${invalid.floor.floorNumber} cần có sơ đồ hợp lệ và đủ vị trí ghế/phòng trước khi xuất bản.`
        )
      );
      setConfirmed(false);
      return;
    }
    publishing.current = true;
    setBusy(true);
    let publishedCount = 0;
    let current: FloorLayout | undefined;
    try {
      for (const floor of pending) {
        current = floor;
        const size = savedFloorDimensions(floor)!;
        const saved = await publishResourceFloor(workspaceId, floor, String(size.width), String(size.height));
        cacheLayout(saved);
        publishedCount++;
      }
      setSuccess(
        c(
          `All ${layouts.length} floors are published.`,
          `Đã xuất bản toàn bộ ${layouts.length} tầng.`
        )
      );
    } catch (e) {
      if (current) {
        setFloorId(current.floor.id);
        focusObject(null);
      }
      const detail = e instanceof Error ? translateUiText(e.message, language) : '';
      setError(c(
        `Published ${publishedCount}/${pending.length} pending floors. Floor ${current?.floor.floorNumber} failed: ${detail}`,
        `Đã xuất bản ${publishedCount}/${pending.length} tầng cần cập nhật. Tầng ${current?.floor.floorNumber} gặp lỗi: ${detail}`
      ));
    } finally {
      setConfirmed(false);
      try {
        await onSaved();
      } finally {
        publishing.current = false;
        setBusy(false);
      }
    }
  }
  return (
    <Dialog
      open
      onOpenChange={(open) => {
        if (!open && !busy) onClose();
      }}
    >
      <DialogContent className='max-h-[94dvh] overflow-y-auto rounded-2xl sm:max-w-6xl'>
        <DialogHeader className='border-b border-border/70 pb-4'>
          <DialogTitle className='flex items-center gap-2'>
            <Layers3 className='text-primary size-5' />
            {c('Floor layout & publishing', 'Sơ đồ tầng & xuất bản')}
          </DialogTitle>
          <DialogDescription>
            {c(
              'Review the floors of this workspace, then publish their pending layouts together.',
              'Kiểm tra các tầng của workspace này rồi xuất bản các sơ đồ còn nháp trong một lượt.'
            )}
          </DialogDescription>
        </DialogHeader>
        {!floors.length ? (
          <p className='text-muted-foreground py-8 text-center'>
            {c('Add a floor first.', 'Vui lòng tạo tầng trước.')}
          </p>
        ) : (
          <>
            <div className='grid gap-4 sm:grid-cols-3'>
              <label className='space-y-2 text-sm font-medium'>
                <span>{c('Floor', 'Tầng')}</span>
                <select
                  className='border-input bg-background h-10 w-full rounded-md border px-3'
                  value={floorId}
                  disabled={busy}
                  onChange={(e) => {
                    setFloorId(Number(e.target.value));
                    focusObject(null);
                    setError('');
                  }}
                >
                  {orderedFloors.map((floor, index) => {
                    const currentLayout = floorQueries[index]?.data;
                    const label = !currentLayout ? '' : floorNeedsPublication(currentLayout)
                      ? c('Pending publication', 'Chờ xuất bản')
                      : c('Published', 'Đã xuất bản');
                    return (
                      <option key={floor.id} value={floor.id}>
                        {c('Floor', 'Tầng')} {floor.floorNumber}{label && ` · ${label}`}
                      </option>
                    );
                  })}
                </select>
              </label>
            </div>
            {!query || query.isPending ? (
              <p role='status' className='text-muted-foreground p-6'>
                {c('Loading floor…', 'Đang tải tầng…')}
              </p>
            ) : query.isError ? (
              <div role='alert' className='space-y-2'>
                <p className='text-destructive text-sm'><UiText value={query.error.message} /></p>
                <Button variant='outline' onClick={() => void query.refetch()}>
                  {c('Try again', 'Thử lại')}
                </Button>
              </div>
            ) : !canvas ? (
              <p role='status' className='rounded-lg border p-4 text-sm text-muted-foreground'>
                {c(
                  'This floor has no saved dimensions. Configure it in Location & floors.',
                  'Tầng này chưa có kích thước đã lưu. Hãy cấu hình tại Địa điểm & tầng.'
                )}
              </p>
            ) : (
              query.data && (
                <>
                  {!query.data.editableLayout && (
                    <p
                      role='alert'
                      className='border-border bg-muted text-muted-foreground rounded-lg border p-3 text-sm'
                    >
                      {c(
                        'This floor has an existing layout format or an editor draft. It is preserved; use its dedicated Floor Plan workflow to publish.',
                        'Tầng có sơ đồ định dạng khác hoặc bản đang chỉnh sửa. Mở trình thiết kế sơ đồ tương ứng để xuất bản.'
                      )}
                    </p>
                  )}
                  <div className='grid items-start gap-5 lg:grid-cols-[minmax(0,1fr)_280px]'>
                    <div className='min-w-0 space-y-4'>
                      <FloorLayoutPreview
                        key={floorId}
                        layout={query.data}
                        width={canvas.width}
                        height={canvas.height}
                        focus={previewFocus}
                        onFocus={focusObject}
                      />
                      <div className='space-y-4 rounded-2xl border border-border/80 bg-card p-4 shadow-sm'>
                        <div>
                          <h3 className='text-sm font-semibold'>
                            {c('Layout objects', 'Đồ bố trí')}
                          </h3>
                          <p className='mt-1 text-xs text-muted-foreground'>
                            {c(
                              'Tables, plants and partitions. Display only — never bookable.',
                              'Bàn, cây xanh, vách ngăn. Chỉ bố trí — không đặt chỗ hay tính giá.'
                            )}
                          </p>
                        </div>
                        {query.data.draftChanges && (
                          <Badge variant='secondary'>
                            {c('Unpublished layout draft', 'Bố trí nháp chưa xuất bản')}
                          </Badge>
                        )}
                        <div className='grid gap-2 sm:grid-cols-2'>
                          {(query.data.decorations ?? []).map((item) => (
                            <div
                              key={item.id}
                              className={`flex items-center justify-between gap-2 rounded-xl border p-3 transition-colors ${previewFocus.key === `decoration:${item.id}` ? 'border-primary/40 bg-primary/5' : 'border-border bg-background'}`}
                            >
                              <div className='min-w-0'>
                                <p className='truncate text-sm font-medium'>{item.label}</p>
                                <p className='text-xs text-muted-foreground'>
                                  {item.kind} · {item.width} × {item.height} px
                                </p>
                              </div>
                              <div className='flex gap-1'>
                                <Button
                                  type='button'
                                  size='icon'
                                  variant='ghost'
                                  className='size-8'
                                  aria-label={`${c('Focus', 'Phóng tới')} ${item.label}`}
                                  title={c('View on map', 'Xem trên sơ đồ')}
                                  onClick={() => focusObject(`decoration:${item.id}`)}
                                >
                                  <Focus className='size-4' />
                                </Button>
                                <Button
                                  type='button'
                                  size='sm'
                                  variant='ghost'
                                  disabled={busy || !writable}
                                  onClick={() => setDecoration(item)}
                                >
                                  {c('Edit', 'Sửa')}
                                </Button>
                                <Button
                                  type='button'
                                  size='sm'
                                  variant='ghost'
                                  className='text-destructive'
                                  disabled={busy || !writable}
                                  onClick={() => setRemovingDecoration(item)}
                                >
                                  {c('Remove', 'Xóa')}
                                </Button>
                              </div>
                            </div>
                          ))}
                        </div>
                      </div>
                    </div>
                    <div className='space-y-3 rounded-2xl border border-border/80 bg-card p-4 shadow-sm'>
                      <div className='flex items-center justify-between'>
                        <h3 className='flex items-center gap-2 text-sm font-semibold'>
                          <Layers3 className='size-4 text-primary' />
                          {c('Current resources', 'Các chỗ hiện tại')}
                        </h3>
                        <Badge variant='secondary'>{query.data.resources.length}</Badge>
                      </div>
                      {missing.length > 0 && (
                        <p className='text-destructive flex items-start gap-2 text-xs'>
                          <AlertCircle className='size-4 shrink-0' />
                          {missing.length}{' '}
                          {c(
                            'resources need coordinates and dimensions.',
                            'chỗ cần bổ sung tọa độ và kích thước.'
                          )}
                        </p>
                      )}
                      <ul className='max-h-[32rem] space-y-2.5 overflow-y-auto pr-1'>
                        {query.data.resources.map((item) => (
                          <li
                            key={item.id}
                            className={`flex items-center justify-between gap-2 rounded-xl border p-3 transition-colors ${previewFocus.key === `resource:${item.id}` ? 'border-primary/40 bg-primary/5' : 'border-border bg-background hover:border-primary/20'}`}
                          >
                            <div className='min-w-0'>
                              <p className='flex items-center gap-2 truncate text-sm font-medium'>
                                {item.category === 'ROOM' ? (
                                  <DoorOpen className='size-4 shrink-0 text-muted-foreground' />
                                ) : (
                                  <Chair className='size-4 shrink-0 text-primary' />
                                )}
                                {item.code}
                              </p>
                              <p className='text-xs text-muted-foreground'>
                                {item.category === 'ROOM'
                                  ? c('Room', 'Phòng')
                                  : item.parentRoomId
                                    ? `${c('Inside', 'Trong phòng')}: ${query.data.resources.find((room) => room.id === item.parentRoomId)?.name ?? item.parentRoomId}`
                                    : c('Open area', 'Khu làm việc mở')}
                              </p>
                              <p className='text-muted-foreground mt-1 text-xs'>
                                {item.posX ?? '—'}, {item.posY ?? '—'} · {item.width ?? '—'} ×{' '}
                                {item.height ?? '—'}
                              </p>
                            </div>
                            <div className='flex shrink-0 flex-col gap-1'>
                              <Button
                                type='button'
                                size='icon'
                                variant='ghost'
                                className='size-8'
                                title={c('View on map', 'Xem trên sơ đồ')}
                                aria-label={`${c('Focus', 'Phóng tới')} ${item.code}`}
                                onClick={() => focusObject(`resource:${item.id}`)}
                              >
                                <Focus className='size-4' />
                              </Button>
                              <Button
                                size='icon'
                                variant='ghost'
                                disabled={busy || !writable || item.status === 'ARCHIVED'}
                                aria-label={`${c('Edit', 'Sửa')} ${item.code}`}
                                onClick={() => onFix(item.id)}
                              >
                                <Pencil className='size-4' />
                              </Button>
                            </div>
                          </li>
                        ))}
                      </ul>
                      {!query.data.resources.length && (
                        <p className='text-muted-foreground text-sm'>
                          {c(
                            'This floor is empty. You can publish its canvas and add draft resources later.',
                            'Tầng chưa có chỗ. Có thể xuất bản mặt bằng trước rồi thêm ghế/phòng nháp sau.'
                          )}
                        </p>
                      )}
                    </div>
                  </div>
                </>
              )
            )}
            {!complete && !loadingFloors && (
              <div role='alert' className='flex flex-wrap items-center gap-2 text-sm text-destructive'>
                {c('Some floors could not be loaded.', 'Có tầng chưa tải được dữ liệu.')}
                <Button type='button' size='sm' variant='outline' onClick={() => {
                  void Promise.all(floorQueries.filter((result) => result.isError).map((result) => result.refetch()));
                }}>
                  {c('Retry', 'Thử lại')}
                </Button>
              </div>
            )}
            {!allPublished && (
              <label className='border-border flex items-start gap-3 rounded-lg border p-3 text-sm'>
                <input
                  type='checkbox'
                  className='mt-0.5 size-4 accent-primary'
                  checked={confirmed}
                  disabled={busy || !writable || !complete || loadingFloors}
                  onChange={(e) => setConfirmed(e.target.checked)}
                />
                <span>{c(
                  'I have reviewed the layouts and resource positions of all floors.',
                  'Tôi đã kiểm tra sơ đồ và vị trí ghế/phòng của tất cả các tầng.'
                )}</span>
              </label>
            )}
            {error && (
              <p role='alert' className='text-destructive text-sm'>
                <UiText value={error} />
              </p>
            )}
            <div className='flex justify-end gap-3'>
              <Button variant='outline' disabled={busy} onClick={onClose}>
                {c('Close', 'Đóng')}
              </Button>
              <Button
                variant={allPublished ? 'secondary' : 'default'}
                disabled={allPublished || busy || !writable || !complete || loadingFloors || !confirmed}
                onClick={() => void publish()}
              >
                {busy ? <LoaderCircle className='size-4' /> : <Check className='size-4' />}
                {allPublished
                  ? c('All floors published', 'Đã xuất bản tất cả tầng')
                  : c('Validate & publish all floors', 'Kiểm tra và xuất bản tất cả tầng')}
              </Button>
            </div>
          </>
        )}
      </DialogContent>
      {decoration && (
        <FloorDecorationEditor
          workspaceId={workspaceId}
          floorId={floorId}
          item={decoration}
          onClose={() => setDecoration(null)}
          onSave={async (updated) => {
            const previous = layout?.decorations ?? [];
            await saveObjects(previous.map((item) => (item.id === updated.id ? updated : item)));
          }}
        />
      )}
      {removingDecoration && (
        <Dialog
          open
          onOpenChange={(open) => {
            if (!open && !busy) setRemovingDecoration(null);
          }}
        >
          <DialogContent className='sm:max-w-md'>
            <DialogHeader>
              <DialogTitle>{c('Remove layout object?', 'Xóa đồ bố trí?')}</DialogTitle>
              <DialogDescription>
                {removingDecoration.label} —{' '}
                {c(
                  'No seats or bookings will be removed. Customer changes only after publishing.',
                  'Ghế và lượt đặt chỗ được giữ nguyên. Sơ đồ phía người dùng cập nhật sau khi xuất bản.'
                )}
              </DialogDescription>
            </DialogHeader>
            <div className='flex justify-end gap-2'>
              <Button
                type='button'
                variant='outline'
                disabled={busy}
                onClick={() => setRemovingDecoration(null)}
              >
                {c('Cancel', 'Hủy')}
              </Button>
              <Button
                type='button'
                variant='destructive'
                disabled={busy}
                onClick={async () => {
                  try {
                    await saveObjects(
                      (layout?.decorations ?? []).filter(
                        (item) => item.id !== removingDecoration.id
                      )
                    );
                    setRemovingDecoration(null);
                  } catch (failure) {
                    setError(
                      failure instanceof Error ? failure.message : 'Could not remove object'
                    );
                  }
                }}
              >
                {c('Remove', 'Xóa')}
              </Button>
            </div>
          </DialogContent>
        </Dialog>
      )}
    </Dialog>
  );
}
