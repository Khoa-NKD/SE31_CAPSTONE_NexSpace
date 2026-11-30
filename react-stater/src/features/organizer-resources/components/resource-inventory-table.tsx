import { Fragment, useId, useState } from 'react';
import { buildResourceTree, type ResourceTreeGroup } from '../utils/resource-tree';
import { Chair, DoorOpen, Pencil, Trash2, ChevronRight, Layers3 } from '@/components/ui/hugeicons';
import { Link } from '@tanstack/react-router';
import { useLanguage } from '@/features/landing/context/language-context';
import { Button } from '@/components/ui/button';
import { Badge } from '@/components/ui/badge';
import { Switch } from '@/components/ui/switch';
import { resourceMoney } from '../api/resources';
import type { ResourceDetail, ResourceOptions, ResourcePage } from '../api/resources';
export function ResourceInventoryTable({
  data,
  maintainedIds,
  maintenanceUnavailable,
  options,
  workspaceId,
  workspaceStatus,
  writable,
  busy,
  onEdit,
  onDelete,
  onStatus
}: {
  data: ResourcePage;
  maintainedIds: Set<number>;
  maintenanceUnavailable: boolean;
  options?: ResourceOptions;
  workspaceId: number;
  workspaceStatus: string;
  writable: boolean;
  busy: boolean;
  onEdit: (resource: ResourceDetail) => void;
  onDelete: (resource: ResourceDetail) => void;
  onStatus: (resource: ResourceDetail, status: 'ACTIVE' | 'DISABLED') => void;
}) {
  const { language } = useLanguage();
  const vi = language === 'vi';
  const c = (en: string, vn: string) => (vi ? vn : en);
  const statusLabel = (status: string) =>
    ({
      MAINTENANCE: c('Under maintenance', 'Đang bảo trì'),
      DRAFT: c('Not activated', 'Chưa kích hoạt'),
      ACTIVE: c('Active', 'Đang bật'),
      DISABLED: c('Not accepting bookings', 'Ngừng nhận đặt'),
      ARCHIVED: c('Archived', 'Lưu trữ')
    })[status] ?? status;
  const groups = buildResourceTree(data.listObjects, options?.rooms, options?.floors);
  const treeId = useId().replaceAll(':', '');
  const [collapsed, setCollapsed] = useState<Set<string>>(() => new Set());
  const groupId = (group: ResourceTreeGroup) => treeId + '-' + group.key;
  const expanded = (group: ResourceTreeGroup) =>
    group.seats.length > 0 && !collapsed.has(group.key);
  const toggle = (key: string) =>
    setCollapsed((previous) => {
      const next = new Set(previous);
      if (next.has(key)) next.delete(key);
      else next.add(key);
      return next;
    });
  const disclosure = (group: ResourceTreeGroup, name: string) => (
    <Button
      type='button'
      variant='ghost'
      size='icon'
      className='mt-0.5 size-7 shrink-0 rounded-lg text-primary hover:bg-primary/10'
      disabled={!group.seats.length}
      aria-expanded={expanded(group)}
      aria-controls={groupId(group)}
      aria-label={
        (expanded(group) ? c('Collapse', 'Thu gọn') : c('Expand', 'Mở rộng')) + ' ' + name
      }
      onClick={() => toggle(group.key)}
    >
      <ChevronRight
        className={
          'size-4 transition-transform motion-reduce:transition-none ' +
          (expanded(group) ? 'rotate-90' : '')
        }
      />
    </Button>
  );
  function renderResource(resource: ResourceDetail, nested: boolean, group?: ResourceTreeGroup) {
    const floor = options?.floors.find((f) => f.id === resource.floorPlanId);
    const type = options?.types.find((t) => t.id === resource.resourceTypeId);
    const archived = resource.status === 'ARCHIVED';
    const room = options?.rooms?.find((item) => item.id === resource.parentRoomId);
    const maintenance =
      maintainedIds.has(resource.id) ||
      (resource.parentRoomId != null && maintainedIds.has(resource.parentRoomId));
    const displayStatus = maintenance
      ? 'MAINTENANCE'
      : archived
        ? resource.status
        : resource.parentRoomId != null && room?.status !== 'ACTIVE'
          ? 'DISABLED'
          : resource.status;
    const hasPrice = [
      resource.pricePerHour,
      type?.pricePerHour,
      type?.pricePerDay,
      type?.pricePerMonth
    ].some((price) => Number(price) > 0);
    const activationIssue =
      workspaceStatus !== 'ACTIVE'
        ? c('Workspace is not active.', 'Workspace chưa hoạt động.')
        : floor?.status !== 'PUBLISHED'
          ? c('Floor plan is not published.', 'Sơ đồ tầng chưa xuất bản.')
          : !type?.active || !type.currency
            ? c('Check the resource type and currency.', 'Kiểm tra loại chỗ và tiền tệ.')
            : !hasPrice
              ? c('Add a base price before activation.', 'Cần có giá cơ bản để bật nhận đặt.')
              : null;
    const canActivate = !activationIssue;
    return (
      <tr
        key={resource.id}
        className={
          nested
            ? 'group bg-muted/[0.06] transition-colors hover:bg-primary/[0.035]'
            : 'group border-t border-primary/15 bg-primary/[0.04] transition-colors hover:bg-primary/[0.07]'
        }
      >
        <td className='relative px-5 py-3' aria-label={resource.name}>
          {nested && (
            <span
              aria-hidden='true'
              className='pointer-events-none absolute inset-y-0 left-10 w-9 border-l border-primary/15 before:absolute before:left-0 before:top-1/2 before:w-9 before:border-t before:border-primary/20'
            />
          )}
          <div className={'relative flex items-start gap-2.5 ' + (nested ? 'pl-14' : '')}>
            {group && disclosure(group, resource.name)}
            <span className='bg-primary/10 text-primary flex size-9 shrink-0 items-center justify-center rounded-lg'>
              {resource.category === 'DESK' ? (
                <Chair className='size-4' />
              ) : (
                <DoorOpen className='size-4' />
              )}
            </span>
            <div>
              <p className={nested ? 'font-medium' : 'font-semibold'}>{resource.name}</p>
              {group && (
                <p className='mt-1 text-[10px] font-medium text-primary'>
                  {group.seats.length} {c('matching seats', 'ghế trong kết quả')}
                </p>
              )}
              <p className='text-muted-foreground mt-1 font-mono text-xs'>{resource.code}</p>
              {resource.zoneName && (
                <p className='text-muted-foreground mt-1 text-xs'>{resource.zoneName}</p>
              )}
            </div>
          </div>
        </td>
        <td className='px-5 py-3'>
          <p>
            {c('Floor', 'Tầng')} {floor?.floorNumber ?? '—'}
          </p>
          <p className='text-muted-foreground mt-1 text-xs'>{resource.resourceTypeName}</p>
          {resource.category === 'DESK' && !nested && (
            <Badge variant='outline' className='mt-2 text-[11px]'>
              {resource.parentRoomId
                ? `${c('Inside', 'Trong phòng')}: ${resource.parentRoomName ?? resource.parentRoomId}`
                : c('Open area', 'Khu làm việc mở')}
            </Badge>
          )}
        </td>
        <td className='px-5 py-3 tabular-nums'>
          {resource.capacity} {c('people', 'người')}
        </td>
        <td className='px-5 py-3'>
          <p className='whitespace-nowrap font-medium tabular-nums'>
            {resourceMoney(resource.effectivePricePerHour, resource.currency, vi)}{' '}
            <span className='text-muted-foreground text-xs'>/{c('hour', 'giờ')}</span>
          </p>
          {resource.pricePerDay && (
            <p className='text-muted-foreground mt-1 whitespace-nowrap text-xs'>
              {resourceMoney(resource.pricePerDay, resource.currency, vi)} /{c('day', 'ngày')}
            </p>
          )}
          {resource.pricePerHour === null && (
            <p className='text-muted-foreground mt-1 text-[11px]'>
              {c('Inherited from type', 'Kế thừa từ loại chỗ')}
            </p>
          )}
        </td>
        <td className='px-5 py-3'>
          <div className='flex items-center gap-2'>
            {resource.status === 'DRAFT' ? (
              <Button
                size='sm'
                variant='outline'
                aria-label={`${c('Activate', 'Kích hoạt')} ${resource.code}`}
                disabled={
                  busy ||
                  !writable ||
                  !canActivate ||
                  maintenance ||
                  maintenanceUnavailable ||
                  (resource.parentRoomId != null && room?.status !== 'ACTIVE')
                }
                onClick={() => onStatus(resource, 'ACTIVE')}
              >
                {c('Activate', 'Kích hoạt')}
              </Button>
            ) : (
              <Switch
                checked={!maintenance && displayStatus === 'ACTIVE'}
                disabled={
                  maintenance ||
                  (resource.parentRoomId != null && room?.status !== 'ACTIVE') ||
                  maintenanceUnavailable ||
                  busy ||
                  !writable ||
                  archived ||
                  (resource.status !== 'ACTIVE' && !canActivate)
                }
                aria-label={`${c('Enable/disable', 'Bật/tắt')} ${resource.code}`}
                onCheckedChange={(checked) => onStatus(resource, checked ? 'ACTIVE' : 'DISABLED')}
              />
            )}
            <Badge
              variant={displayStatus === 'ACTIVE' ? 'default' : 'secondary'}
              className={
                maintenance
                  ? 'border-purple-500/30 bg-purple-500/15 text-purple-600 dark:text-purple-300'
                  : undefined
              }
            >
              {statusLabel(displayStatus)}
            </Badge>
          </div>
          {maintenance && (
            <p className='text-muted-foreground mt-2 text-xs'>
              {c('Controlled by maintenance schedule', 'Điều khiển tại Lịch bảo trì')}
            </p>
          )}
          {resource.parentRoomId != null && !archived && !maintenance && (
            <p className='text-muted-foreground mt-2 text-xs'>
              {room?.status === 'ACTIVE'
                ? c(
                    'Independent seat control; room changes apply to every seat.',
                    'Bật/tắt riêng; đổi trạng thái phòng áp dụng cho tất cả ghế.'
                  )
                : c(
                    'Enable the room before controlling this seat.',
                    'Bật phòng trước để bật/tắt riêng ghế.'
                  )}
            </p>
          )}
          {resource.parentRoomId == null &&
            resource.status !== 'ACTIVE' &&
            !canActivate &&
            !archived && (
              <p className='text-muted-foreground mt-2 max-w-52 text-[11px]'>
                {activationIssue}
                {workspaceStatus === 'ACTIVE' && floor && floor.status !== 'PUBLISHED' && (
                  <Link
                    className='mt-1 block text-primary hover:underline'
                    to='/dashboard/organizer/floorplan'
                    search={{ workspaceId, floorId: floor.id }}
                  >
                    {c('Open floor plan', 'Mở sơ đồ tầng')}
                  </Link>
                )}
              </p>
            )}
        </td>
        <td className='px-5 py-3 text-right sticky right-0 z-10 bg-card group-hover:bg-muted/50 transition-colors border-l border-border after:pointer-events-none after:absolute after:inset-y-0 after:left-0 after:w-px after:bg-border shadow-[-6px_0_12px_-2px_rgba(0,0,0,0.08)] dark:shadow-[-8px_0_16px_-2px_rgba(0,0,0,0.45)]'>
          <div className='flex items-center justify-end gap-1'>
            <Button
              size='icon'
              variant='ghost'
              disabled={busy || !writable || archived}
              aria-label={`${c('Edit', 'Sửa')} ${resource.code}`}
              onClick={() => onEdit(resource)}
            >
              <Pencil className='size-4' />
            </Button>
            <Button
              size='icon'
              variant='ghost'
              className='text-destructive hover:text-destructive'
              disabled={busy || !writable}
              aria-label={`${c('Delete', 'Xóa')} ${resource.code}`}
              onClick={() => onDelete(resource)}
            >
              <Trash2 className='size-4' />
            </Button>
          </div>
        </td>
      </tr>
    );
  }
  return (
    <div>
      <div className='flex flex-wrap items-center justify-between gap-3 border-b border-border/70 bg-gradient-to-r from-primary/[0.04] to-transparent px-5 py-2.5'>
        <div className='flex items-center gap-2 text-xs font-medium'>
          <Layers3 className='size-4 text-primary' />
          {c('Rooms & their seats', 'Phòng & ghế bên trong')}
          <span className='text-[11px] font-normal text-muted-foreground'>
            · {groups.filter((group) => group.kind === 'room').length}{' '}
            {c('room groups', 'nhóm phòng')}
          </span>
        </div>
        <div className='flex items-center gap-1'>
          <Button
            type='button'
            size='sm'
            variant='ghost'
            className='h-7 rounded-lg text-xs'
            onClick={() => setCollapsed(new Set())}
          >
            {c('Expand all', 'Mở rộng tất cả')}
          </Button>
          <Button
            type='button'
            size='sm'
            variant='ghost'
            className='h-7 rounded-lg text-xs'
            onClick={() => setCollapsed(new Set(groups.map((group) => group.key)))}
          >
            {c('Collapse all', 'Thu gọn tất cả')}
          </Button>
        </div>
      </div>
      {data.totalPages > 1 && (
        <p className='px-5 py-2 text-[11px] text-muted-foreground'>
          {c(
            'Groups show matching resources on the current page.',
            'Các nhóm hiển thị ghế/phòng phù hợp trên trang hiện tại.'
          )}
        </p>
      )}
      <div className='overflow-x-auto'>
        <table className='w-full min-w-[850px] text-sm'>
          <thead className='bg-muted/40 text-muted-foreground border-border border-y text-left text-xs'>
            <tr>
              {[
                c('Resource', 'Ghế/phòng'),
                c('Floor & type', 'Tầng & loại chỗ'),
                c('Capacity', 'Sức chứa'),
                c('Base price', 'Giá cơ bản'),
                c('Status', 'Trạng thái'),
                c('Actions', 'Thao tác')
              ].map((label, idx) => (
                <th
                  key={label}
                  className={
                    idx === 5
                      ? 'px-5 py-3 font-medium text-right sticky right-0 z-20 bg-muted/95 backdrop-blur-xs border-l border-border after:pointer-events-none after:absolute after:inset-y-0 after:left-0 after:w-px after:bg-border shadow-[-6px_0_12px_-2px_rgba(0,0,0,0.08)] dark:shadow-[-8px_0_16px_-2px_rgba(0,0,0,0.45)]'
                      : 'px-5 py-3 font-medium'
                  }
                >
                  {label}
                </th>
              ))}
            </tr>
          </thead>
          {groups.map((group) => {
            const floor = options?.floors.find((item) => item.id === group.floorPlanId);
            const name =
              group.kind === 'open'
                ? c('Open-area seats', 'Ghế khu làm việc mở')
                : (group.contextRoom?.name ??
                  group.seats[0]?.parentRoomName ??
                  c('Room', 'Phòng') + ' #' + group.roomId);
            return (
              <Fragment key={group.key}>
                <tbody>
                  {group.room ? (
                    renderResource(group.room, false, group)
                  ) : (
                    <tr className='border-y border-border/70 bg-gradient-to-r from-primary/[0.06] to-muted/15'>
                      <td colSpan={6} className='px-5 py-3'>
                        <div className='flex items-center gap-2.5'>
                          {disclosure(group, name)}
                          <span className='flex size-9 shrink-0 items-center justify-center rounded-lg border border-primary/15 bg-primary/10 text-primary'>
                            {group.kind === 'room' ? (
                              <DoorOpen className='size-4' />
                            ) : (
                              <Chair className='size-4' />
                            )}
                          </span>
                          <div className='min-w-0'>
                            <p className='truncate text-sm font-semibold'>{name}</p>
                            <p className='mt-0.5 text-[11px] text-muted-foreground'>
                              {c('Floor', 'Tầng')} {floor?.floorNumber ?? '—'}
                              {group.contextRoom?.code && <> · {group.contextRoom.code}</>}
                            </p>
                          </div>
                          <Badge
                            variant='outline'
                            className='ml-auto shrink-0 border-primary/15 bg-background/60 text-[10px]'
                          >
                            {group.seats.length} {c('matching seats', 'ghế trong kết quả')}
                          </Badge>
                        </div>
                      </td>
                    </tr>
                  )}
                </tbody>
                <tbody
                  id={groupId(group)}
                  hidden={!expanded(group)}
                  className='divide-y divide-border/60'
                >
                  {group.seats.map((seat) => renderResource(seat, true))}
                </tbody>
              </Fragment>
            );
          })}
        </table>
      </div>
    </div>
  );
}
