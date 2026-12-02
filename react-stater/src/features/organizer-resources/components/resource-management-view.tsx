
import { UiText } from '@/components/ui/ui-text';
import { maintenanceApi } from '@/features/organizer-blockout/api';
import { maintainedResourceIds, maintenanceLocalTime } from '../utils/maintenance-availability';
import { Spinner, Spinner as LoaderCircle } from '@/components/ui/spinner';
import { OrganizerPageHeader } from '@/components/layout/organizer-page-header';
import { useNavigate } from '@tanstack/react-router';
import { resourceUsageKinds } from '../utils/resource-usage-kinds';
import { ResourceInventoryTable } from './resource-inventory-table';
import { ResourceFloorManager } from './resource-floor-manager';
import { getResource } from '../api/resources';
import { useRef, useState, useSyncExternalStore } from 'react';
import { useQuery, useQueryClient } from '@tanstack/react-query';
import {
  Chair,
  Building2,
  Layers3,
  Plus,
  Search,
  RefreshCw,
  Pencil,
  Trash2,
  Settings2,
  ChevronLeft,
  ChevronRight,
  LockKeyhole
} from '@/components/ui/hugeicons';
import { useAuthStore } from '@/features/auth/store/auth-store';
import { getUserRole } from '@/features/auth/utils/role-guard';
import { useLanguage } from '@/features/landing/context/language-context';
import { useApplicationNotice } from '@/features/organizer-application/hooks/use-application-notice';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Badge } from '@/components/ui/badge';
import { Card, CardContent } from '@/components/ui/card';
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogDescription
} from '@/components/ui/dialog';
import {
  resourceWorkspacesOptions,
  resourceOptions,
  resourcesOptions,
  invalidateResources,
  setResourceStatus,
  deleteResource,
  deleteResourceType,
  resourceMoney,
  canConfigureWorkspaceResources
} from '../api/resources';
import type {
  ResourceDetail,
  ResourceFilters,
  TypeOption,
  ResourceOptions
} from '../api/resources';
import { ResourceEditor, ResourceSetupDialog } from './resource-editor';
import { WorkspaceSelector } from './workspace-selector';

const subscribe = () => () => {};
const initialFilters: ResourceFilters = {
  page: 1,
  size: 20,
  search: '',
  category: '',
  status: '',
  floorPlanId: ''
};
const selectClass =
  'border-input bg-background h-10 min-w-0 rounded-lg border px-3 text-sm focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring';

export function ResourceManagementView({
  initialCreate = false,
  initialWorkspaceId = 0,
  initialFloorId
}: {
  initialCreate?: boolean;
  initialWorkspaceId?: number;
  initialFloorId?: number;
}) {
  const navigate = useNavigate();
  const mounted = useSyncExternalStore(
    subscribe,
    () => true,
    () => false
  );
  const user = useAuthStore((s) => s.user);
  const token = useAuthStore((s) => s.accessToken);
  const actorId = user?.id ?? 0;
  const allowed = mounted && !!token && getUserRole(user) === 'ORGANIZER';
  const { language } = useLanguage();
  const vi = language === 'vi';
  const c = (en: string, vn: string) => (vi ? vn : en);
  const client = useQueryClient();
  const [workspaceId, setWorkspaceId] = useState(initialWorkspaceId);
  const [filters, setFilters] = useState<ResourceFilters>({
    ...initialFilters,
    floorPlanId: initialFloorId ?? ''
  });
  const [search, setSearch] = useState('');
  const [editor, setEditor] = useState<ResourceDetail | 'new' | null>(initialCreate ? 'new' : null);
  const [setup, setSetup] = useState<{ kind: 'floor' | 'type'; current?: TypeOption } | null>(null);
  const [typesOpen, setTypesOpen] = useState(false);
  const [removeType, setRemoveType] = useState<{ workspaceId: number; type: TypeOption } | null>(
    null
  );
  const [typeDeleteError, setTypeDeleteError] = useState('');
  const [floorManager, setFloorManager] = useState(false);
  const [remove, setRemove] = useState<ResourceDetail | null>(null);
  const [bulkStatus, setBulkStatus] = useState<'ACTIVE' | 'DISABLED' | null>(null);
  const [busy, setBusy] = useState(false);
  const operation = useRef(false);
  const [notice, setNotice] = useState({ success: '', error: '' });
  useApplicationNotice(notice.success, notice.error, busy || !!editor || !!setup || floorManager);
  const workspaces = useQuery({ ...resourceWorkspacesOptions(actorId), enabled: allowed });
  const selectedWorkspace = workspaceId
    ? workspaces.data?.find((w) => w.id === workspaceId)
    : workspaces.data?.[0];
  const selectedId = selectedWorkspace?.id ?? 0;
  const options = useQuery({
    ...resourceOptions(actorId, selectedId),
    enabled: allowed && selectedId > 0
  });
  const query = useQuery({
    ...resourcesOptions(actorId, selectedId, filters),
    enabled: allowed && selectedId > 0
  });
  const maintenance = useQuery({
    queryKey: ['organizer-operations', actorId, selectedId, 'current-maintenance'],
    queryFn: ({ signal }) => {
      const now = new Date();
      return maintenanceApi.list(
        selectedId,
        maintenanceLocalTime(now),
        maintenanceLocalTime(new Date(now.getTime() + 1000)),
        signal
      );
    },
    enabled: allowed && selectedId > 0,
    refetchInterval: 3000
  });
  const maintainedIds = maintainedResourceIds(maintenance.data ?? []);
  // A deletion may remove the last page. Retry this render with a valid page before showing controls.
  const lastPage = Math.max(query.data?.totalPages ?? filters.page, 1);
  if (query.data && filters.page > lastPage) {
    setFilters({ ...filters, page: lastPage });
  }
  const updateFilters = (value: Partial<ResourceFilters>) =>
    setFilters((current) => ({ ...current, ...value, page: 1 }));
  const writable = canConfigureWorkspaceResources(selectedWorkspace?.status);
  const openEditor = (value: ResourceDetail | 'new') => {
    setNotice({ success: '', error: '' });
    setEditor(value);
  };
  const openSetup = (value: { kind: 'floor' | 'type'; current?: TypeOption }) => {
    if (value.kind === 'floor' && selectedWorkspace) {
      void navigate({
        to: '/dashboard/organizer/workspaces/create/location',
        search: { id: String(selectedWorkspace.id), studio: true }
      });
      return;
    }
    setNotice({ success: '', error: '' });
    setSetup(value);
  };
  async function saved() {
    await invalidateResources(client, actorId);
    setNotice({ success: c('Saved successfully.', 'Đã lưu thành công.'), error: '' });
  }
  async function confirmTypeDeletion() {
    if (!removeType || operation.current || !writable) return;
    const target = removeType;
    operation.current = true;
    setBusy(true);
    setTypeDeleteError('');
    try {
      await deleteResourceType(target.workspaceId, target.type);
      const key = resourceOptions(actorId, target.workspaceId).queryKey;
      await client.cancelQueries({ queryKey: key, exact: true });
      client.setQueryData<ResourceOptions>(key, (previous) =>
        previous
          ? {
              ...previous,
              types: previous.types.filter((type) => type.id !== target.type.id)
            }
          : previous
      );
      setRemoveType(null);
      await invalidateResources(client, actorId);
      setNotice({ success: c('Resource type deleted.', 'Đã xóa loại chỗ.'), error: '' });
    } catch (failure) {
      const message =
        failure instanceof Error
          ? failure.message
          : c('Could not delete the resource type.', 'Không thể xóa loại chỗ.');
      setTypeDeleteError(
        message.startsWith('This resource type is still used by ')
          ? c(
              'This type is still used by seats or rooms, including drafts, disabled and archived records. It cannot be deleted.',
              'Không thể xóa: vẫn còn ghế/phòng sử dụng loại chỗ này, kể cả bản nháp, đã tắt hoặc lưu trữ.'
            )
          : message === 'This resource type is linked to pricing or discount rules'
            ? c(
                'Remove the linked pricing or discount rules before deleting this type.',
                'Không thể xóa: loại chỗ còn liên kết với quy tắc giá hoặc giảm giá. Cần xử lý các quy tắc liên quan trước.'
              )
            : message === 'The resource type changed. Refresh before deleting it'
              ? c(
                  'This type changed. Close this confirmation and choose Delete again to review the latest data.',
                  'Loại chỗ đã thay đổi. Đóng hộp thoại rồi chọn Xóa lại để kiểm tra dữ liệu mới nhất.'
                )
              : message
      );
      await invalidateResources(client, actorId);
    } finally {
      operation.current = false;
      setBusy(false);
    }
  }
  async function act<T>(
    action: () => Promise<T>,
    resultNotice: string | ((result: T) => { success: string; error: string })
  ) {
    if (operation.current) return;
    operation.current = true;
    setBusy(true);
    setNotice({ success: '', error: '' });
    try {
      const result = await action();
      await invalidateResources(client, actorId);
      setRemove(null);
      setNotice(
        typeof resultNotice === 'string'
          ? { success: resultNotice, error: '' }
          : resultNotice(result)
      );
    } catch (e) {
      setNotice({
        success: '',
        error: e instanceof Error ? e.message : c('Operation failed.', 'Thao tác thất bại.')
      });
      await invalidateResources(client, actorId);
    } finally {
      operation.current = false;
      setBusy(false);
    }
  }
  async function changeAllStatuses(status: 'ACTIVE' | 'DISABLED') {
    const rows = new Map<number, ResourceDetail>();
    const bulkFilters = { ...initialFilters, size: 50 };
    let totalPages = 1;
    for (let page = 1; page <= totalPages; page++) {
      const result = await client.fetchQuery(
        resourcesOptions(actorId, selectedId, { ...bulkFilters, page })
      );
      totalPages = result.totalPages;
      for (const resource of result.listObjects) rows.set(resource.id, resource);
    }

    const roomsWithUnsyncedSeats = new Set(
      [...rows.values()]
        .filter(
          (seat) =>
            seat.parentRoomId != null && seat.status !== 'ARCHIVED' && seat.status !== status
        )
        .map((seat) => seat.parentRoomId)
    );
    let changed = 0;
    const failures: string[] = [];
    for (const resource of rows.values()) {
      if (
        resource.status === 'ARCHIVED' ||
        resource.parentRoomId != null ||
        maintainedIds.has(resource.id)
      )
        continue;
      if (
        resource.category !== 'ROOM' &&
        (resource.status === status || (status === 'DISABLED' && resource.status !== 'ACTIVE'))
      )
        continue;
      if (resource.status === status && !roomsWithUnsyncedSeats.has(resource.id)) continue;
      if (status === 'DISABLED' && resource.status === 'DRAFT') continue;
      try {
        await setResourceStatus(resource, status);
        changed++;
      } catch (error) {
        failures.push(
          resource.name +
            ' — ' +
            (error instanceof Error ? error.message : c('Operation failed.', 'Thao tác thất bại.'))
        );
      }
    }
    setBulkStatus(null);
    const summary = c(
      `Updated ${changed} rooms or open-area seats.`,
      `Đã cập nhật ${changed} phòng hoặc ghế khu mở.`
    );
    if (failures.length) {
      return {
        success: '',
        error:
          summary +
          ' ' +
          c(`${failures.length} failed.`, `${failures.length} chỗ không cập nhật được.`) +
          ' ' +
          failures.slice(0, 3).join(' · ')
      };
    }
    return { success: summary, error: '' };
  }
  if (!mounted)
    return (
      <p role='status' className='text-muted-foreground flex items-center gap-2 p-6'>
        <LoaderCircle className='size-4' />
        {c('Loading your resources…', 'Đang tải ghế/phòng của bạn…')}
      </p>
    );
  if (!allowed)
    return (
      <p role='alert'>
        {c('Sign in with an Organizer account.', 'Vui lòng đăng nhập bằng tài khoản Organizer.')}
      </p>
    );
  if (workspaces.isPending)
    return <p role='status'>{c('Loading your resources…', 'Đang tải ghế/phòng…')}</p>;
  if (editor && options.data && writable)
    return (
      <ResourceEditor
        key={editor === 'new' ? `new-${selectedId}` : editor.id}
        workspaceId={selectedId}
        options={options.data}
        current={editor === 'new' ? undefined : editor}
        onClose={() => setEditor(null)}
        onSaved={saved}
      />
    );
  const statusLabel = (status: string) =>
    ({
      DRAFT: c('Draft', 'Nháp'),
      ACTIVE: c('Active', 'Đang bật'),
      DISABLED: c('Disabled', 'Đã tắt'),
      ARCHIVED: c('Archived', 'Lưu trữ')
    })[status] ?? status;
  return (
    <div className='mx-auto w-full max-w-[1600px] space-y-6 pb-6'>
      <OrganizerPageHeader
        title={c('Seats & Rooms', 'Quản lý ghế & phòng')}
        description={c(
          'Manage seats, rooms and booking availability.',
          'Quản lý ghế, phòng và trạng thái nhận đặt.'
        )}
        icon={<Chair aria-hidden='true' />}
      >
        <Button
          size='sm'
          disabled={!writable || busy || !options.data}
          onClick={() => openEditor('new')}
        >
          <Plus className='size-4' />
          {c('Create resource', 'Tạo ghế/phòng')}
        </Button>
      </OrganizerPageHeader>
      {workspaces.isError ? (
        <div role='alert' className='border-destructive/20 text-destructive rounded-xl border p-4'>
          <p>{workspaces.error.message}</p>
          <Button className='mt-3' variant='outline' onClick={() => void workspaces.refetch()}>
            {c('Try again', 'Thử lại')}
          </Button>
        </div>
      ) : !selectedWorkspace ? (
        <Card>
          <CardContent className='text-muted-foreground flex min-h-56 flex-col items-center justify-center gap-3 text-center'>
            <Building2 className='size-10' />
            <h2 className='text-foreground font-semibold'>
              {c('Create a workspace first', 'Bạn chưa có workspace')}
            </h2>
            <p className='text-sm'>
              {c(
                'Resources belong to a workspace, a floor and a resource type.',
                'Ghế/phòng phải thuộc một workspace, tầng và loại chỗ.'
              )}
            </p>
            <Button
              variant='outline'
              onClick={() => {
                window.location.href = '/dashboard/organizer/workspaces';
              }}
            >
              {c('My workspaces', 'Workspace của tôi')}
            </Button>
          </CardContent>
        </Card>
      ) : (
        <>
          <div className='border-border bg-card flex flex-wrap items-end justify-between gap-4 rounded-xl border p-4 sm:p-5'>
            <div className='min-w-56 flex-1 space-y-2'>
              <span className='text-muted-foreground text-xs font-medium'>
                {c('Workspace', 'Không gian làm việc')}
              </span>
              <WorkspaceSelector
                workspaces={workspaces.data ?? []}
                value={selectedId}
                onChange={(id) => {
                  setWorkspaceId(id);
                  setFilters(initialFilters);
                  setSearch('');
                  setEditor(null);
                }}
              />
            </div>
            <div className='flex flex-wrap gap-2'>
              <Button
                variant='outline'
                disabled={busy || selectedWorkspace.status !== 'ACTIVE'}
                onClick={() => setBulkStatus('ACTIVE')}
              >
                {c('Enable all', 'Bật tất cả')}
              </Button>
              <Button variant='outline' disabled={busy} onClick={() => setBulkStatus('DISABLED')}>
                {c('Disable all', 'Tắt tất cả')}
              </Button>
              <Button
                variant='outline'
                disabled={!writable || busy}
                onClick={() => openSetup({ kind: 'floor' })}
              >
                <Layers3 className='size-4' />
                {c('Location & floors', 'Địa điểm & tầng')}
              </Button>
              <Button
                variant='outline'
                disabled={busy || !options.data}
                onClick={() => setFloorManager(true)}
              >
                <Layers3 className='size-4' />
                {c('Floor canvas', 'Sơ đồ & publish tầng')}
              </Button>
              <Button
                variant='outline'
                disabled={!writable || busy || !options.data}
                onClick={() => setTypesOpen(true)}
              >
                <Settings2 className='size-4' />
                {c('Resource types', 'Loại chỗ & giá')}
              </Button>
              <Button
                variant='outline'
                aria-label={c('Refresh', 'Làm mới')}
                disabled={query.isFetching || options.isFetching}
                onClick={() => void invalidateResources(client, actorId)}
              >
                {query.isFetching ? (
                  <Spinner className={"size-4 "} />
                ) : (
                  <RefreshCw className={"size-4 "} />
                )}
              </Button>
            </div>
          </div>
          {!writable && (
            <p
              role='status'
              className='border-border bg-muted text-muted-foreground rounded-lg border p-3 text-sm'
            >
              {c(
                'This workspace is read-only. Floors, resource types and seats/rooms can only be changed while the workspace is Draft, Active or Inactive.',
                'Không gian này chỉ được xem. Chỉ có thể chỉnh sửa tầng, loại chỗ và ghế/phòng khi không gian ở trạng thái Nháp, Đang hoạt động hoặc Tạm ngừng hoạt động.'
              )}
            </p>
          )}
          {options.isError && (
            <p role='alert' className='text-destructive text-sm'>
              {options.error.message}
            </p>
          )}
          {options.data &&
            (!options.data.floors.length ||
              !options.data.types.some((t) => t.active && t.currency)) && (
              <div className='border-primary/20 bg-primary/5 flex items-start gap-3 rounded-xl border p-4'>
                <Layers3 className='text-primary mt-0.5 size-5 shrink-0' />
                <div>
                  <p className='font-medium'>
                    {c('Complete your resource setup', 'Hoàn thành cấu hình trước khi tạo chỗ')}
                  </p>
                  <p className='text-muted-foreground mt-1 text-sm'>
                    {c(
                      'Add a real floor and a resource type with a base price and confirmed VND/USD currency. Draft floors support draft resources; activation requires a published floor.',
                      'Thêm tầng và loại chỗ có giá cơ bản, tiền tệ VND/USD rõ ràng. Tầng nháp cho phép tạo ghế/phòng nháp; muốn bật phải có tầng đã publish.'
                    )}
                  </p>
                </div>
              </div>
            )}
          <section className='border-border bg-card overflow-hidden rounded-xl border'>
            <div className='border-border grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-[minmax(220px,2fr)_1fr_1fr_1fr] gap-3 border-b p-4'>
              <form
                className='flex gap-2'
                onSubmit={(e) => {
                  e.preventDefault();
                  updateFilters({ search: search.trim() });
                }}
              >
                <div className='relative min-w-0 flex-1'>
                  <Search className='text-muted-foreground absolute top-3 left-3 size-4' />
                  <Input
                    className='pl-9'
                    aria-label={c('Search code or name', 'Tìm mã hoặc tên')}
                    value={search}
                    maxLength={100}
                    onChange={(e) => setSearch(e.target.value)}
                    placeholder={c('Search code or name…', 'Tìm mã hoặc tên…')}
                  />
                </div>
                <Button type='submit' variant='secondary'>
                  {c('Search', 'Tìm')}
                </Button>
              </form>
              <select
                className={selectClass}
                aria-label={c('Floor', 'Tầng')}
                value={filters.floorPlanId}
                onChange={(e) =>
                  updateFilters({ floorPlanId: e.target.value ? Number(e.target.value) : '' })
                }
              >
                <option value=''>{c('All floors', 'Tất cả tầng')}</option>
                {options.data?.floors.map((f) => (
                  <option key={f.id} value={f.id}>
                    {c('Floor', 'Tầng')} {f.floorNumber}
                  </option>
                ))}
              </select>
              <select
                className={selectClass}
                aria-label={c('Category', 'Nhóm chỗ')}
                value={filters.category}
                onChange={(e) =>
                  updateFilters({ category: e.target.value as ResourceFilters['category'] })
                }
              >
                <option value=''>{c('Desks & rooms', 'Tất cả ghế/phòng')}</option>
                <option value='DESK'>{c('Desks', 'Ghế')}</option>
                <option value='ROOM'>{c('Rooms', 'Phòng')}</option>
              </select>
              <select
                className={selectClass}
                aria-label={c('Status', 'Trạng thái')}
                value={filters.status}
                onChange={(e) =>
                  updateFilters({ status: e.target.value as ResourceFilters['status'] })
                }
              >
                <option value=''>{c('All statuses', 'Tất cả trạng thái')}</option>
                {(['DRAFT', 'ACTIVE', 'DISABLED', 'ARCHIVED'] as const).map((status) => (
                  <option key={status} value={status}>
                    {statusLabel(status)}
                  </option>
                ))}
              </select>
            </div>
            <div className='flex items-center justify-between px-5 py-3'>
              <p className='text-muted-foreground text-sm'>
                {query.data?.totalRecords ?? 0} {c('matching resources', 'ghế/phòng phù hợp')}
              </p>
              <Button
                variant='ghost'
                size='sm'
                onClick={() => {
                  setFilters(initialFilters);
                  setSearch('');
                }}
              >
                {c('Reset filters', 'Xóa bộ lọc')}
              </Button>
            </div>
            {maintenance.isError && (
              <div role='alert' className='px-5 py-3 text-sm text-destructive'>
                {c(
                  'Could not load maintenance. Status controls are temporarily locked.',
                  'Không tải được lịch bảo trì. Tạm khóa thao tác bật/tắt.'
                )}
                <Button variant='outline' onClick={() => void maintenance.refetch()}>
                  {c('Retry', 'Thử lại')}
                </Button>
              </div>
            )}
            {query.isPending ? (
              <p role='status' className='text-muted-foreground p-8 text-center'>
                {c('Loading inventory…', 'Đang tải danh sách…')}
              </p>
            ) : query.isError ? (
              <div role='alert' className='space-y-3 p-6'>
                <p className='text-destructive text-sm'>{query.error.message}</p>
                <Button variant='outline' onClick={() => void query.refetch()}>
                  {c('Try again', 'Thử lại')}
                </Button>
              </div>
            ) : !query.data?.listObjects.length ? (
              <div className='text-muted-foreground flex min-h-48 flex-col items-center justify-center gap-3 px-4 text-center'>
                <Chair className='size-9' />
                <p>
                  {c('No resources match your filters.', 'Chưa có ghế/phòng phù hợp với bộ lọc.')}
                </p>
                <Button variant='outline' disabled={!writable} onClick={() => openEditor('new')}>
                  <Plus className='size-4' />
                  {c('Create the first resource', 'Tạo ghế/phòng đầu tiên')}
                </Button>
              </div>
            ) : (
              <ResourceInventoryTable
                key={JSON.stringify([selectedId, filters.page, filters.size, filters.search, filters.category, filters.status, filters.floorPlanId])}
                maintainedIds={maintainedIds}
                maintenanceUnavailable={maintenance.isPending || maintenance.isError}
                data={query.data}
                options={options.data}
                workspaceId={selectedId}
                workspaceStatus={selectedWorkspace.status}
                writable={writable}
                busy={busy}
                onEdit={openEditor}
                onDelete={setRemove}
                onStatus={(resource, status) =>
                  void act(
                    () => setResourceStatus(resource, status),
                    c(
                      'Status updated. Existing bookings are unchanged.',
                      'Đã đổi trạng thái, giữ nguyên booking hiện có.'
                    )
                  )
                }
              />
            )}
            <div className='border-border bg-muted/15 flex flex-wrap items-center justify-between gap-3 border-t px-5 py-4'>
              <div className='text-muted-foreground flex items-center gap-3 text-xs'>
                <span>{c('Rows', 'Số dòng')}</span>
                <select
                  className={`${selectClass} h-8`}
                  value={filters.size}
                  onChange={(e) => updateFilters({ size: Number(e.target.value) })}
                >
                  {[10, 20, 50].map((size) => (
                    <option key={size}>{size}</option>
                  ))}
                </select>
                <span>
                  {c('Page', 'Trang')} {filters.page}/{Math.max(query.data?.totalPages ?? 0, 1)}
                </span>
              </div>
              <div className='flex gap-2'>
                <Button
                  size='sm'
                  variant='outline'
                  disabled={query.isFetching || !query.data?.hasPrevious}
                  onClick={() => setFilters((v) => ({ ...v, page: v.page - 1 }))}
                >
                  <ChevronLeft className='size-4' />
                  {c('Previous', 'Trước')}
                </Button>
                <Button
                  size='sm'
                  variant='outline'
                  disabled={query.isFetching || !query.data?.hasNext}
                  onClick={() => setFilters((v) => ({ ...v, page: v.page + 1 }))}
                >
                  {c('Next', 'Tiếp')}
                  <ChevronRight className='size-4' />
                </Button>
              </div>
            </div>
          </section>
          <p className='text-muted-foreground flex items-start gap-2 text-xs leading-5'>
            <LockKeyhole className='size-4 shrink-0' />
            {c(
              'Displayed prices retain VND/USD as saved, without currency conversion. Disabling stops new availability and does not cancel bookings. Deletion is blocked by booking history or linked records.',
              'Giá hiển thị giữ nguyên VND/USD đã lưu, không tự quy đổi. Tắt chỗ không hủy booking. Không xóa khi có lịch sử booking hoặc dữ liệu liên kết.'
            )}
          </p>
        </>
      )}
      {floorManager && options.data && (
        <ResourceFloorManager
          actorId={actorId}
          workspaceId={selectedId}
          floors={options.data.floors}
          writable={writable}
          onClose={() => setFloorManager(false)}
          onSaved={() => invalidateResources(client, actorId)}
          onFix={(id) => {
            setFloorManager(false);
            void act(async () => {
              openEditor(await getResource(id));
            }, '');
          }}
        />
      )}
      {setup && selectedId > 0 && (
        <ResourceSetupDialog
          workspaceId={selectedId}
          kind={setup.kind}
          current={setup.current}
          floors={options.data?.floors ?? []}
          onClose={() => setSetup(null)}
          onSaved={saved}
        />
      )}
      <Dialog
        open={typesOpen}
        onOpenChange={(open) => {
          if (!busy) setTypesOpen(open);
        }}
      >
        <DialogContent className='max-h-[85dvh] overflow-y-auto sm:max-w-2xl'>
          <DialogHeader>
            <DialogTitle>{c('Resource types & base prices', 'Loại chỗ & giá cơ bản')}</DialogTitle>
            <DialogDescription>
              {c(
                'VND and USD are separate price denominations, not automatic conversions.',
                'VND và USD là tiền tệ của từng loại chỗ, không phải giá tự quy đổi.'
              )}
            </DialogDescription>
          </DialogHeader>
          <div className='space-y-3'>
            {options.data?.types.map((type) => (
              <div
                key={type.id}
                className='border-border flex flex-col sm:flex-row sm:items-start justify-between gap-3 rounded-lg border p-4'
              >
                <div>
                  <p className='font-medium'>
                    {type.name} <Badge variant='outline'>{type.category}</Badge>
                  </p>
                  <p className='text-muted-foreground mt-2 text-xs'>
                    {type.capacity} {c('people', 'người')} ·{' '}
                    {type.currency ?? c('Currency unconfirmed', 'Chưa xác nhận tiền tệ')}
                  </p>
                  <p className='mt-2 text-xs text-muted-foreground'>
                    {type.usageKind
                      ? c(
                          resourceUsageKinds.find((item) => item.value === type.usageKind)?.en ??
                            type.usageKind,
                          resourceUsageKinds.find((item) => item.value === type.usageKind)?.vi ??
                            type.usageKind
                        )
                      : c('Usage unconfirmed', 'Chưa xác nhận kiểu chỗ')}
                    {' · '}
                    {type.standardWidthM && type.standardLengthM
                      ? String(type.standardWidthM) + ' × ' + String(type.standardLengthM) + ' m'
                      : c('Dimensions unconfirmed', 'Chưa xác nhận kích thước')}
                  </p>
                  <p className='mt-2 text-sm'>
                    {resourceMoney(type.pricePerHour, type.currency, vi)} /{c('hour', 'giờ')}
                  </p>
                  {!type.currency && (
                    <p className='text-destructive mt-2 text-xs'>
                      {c(
                        'Confirm denomination before creating or activating resources.',
                        'Cần xác nhận tiền tệ trước khi tạo hoặc bật ghế/phòng.'
                      )}
                    </p>
                  )}
                </div>
                <div className='flex shrink-0 flex-wrap justify-end gap-2'>
                  <Button
                    variant='outline'
                    size='sm'
                    disabled={!writable || busy}
                    onClick={() => {
                      setTypesOpen(false);
                      openSetup({ kind: 'type', current: type });
                    }}
                  >
                    <Pencil className='size-3.5' />
                    {c('Edit', 'Sửa')}
                  </Button>
                  <Button
                    type='button'
                    variant='outline'
                    size='sm'
                    className='text-destructive hover:bg-destructive/10 hover:text-destructive'
                    disabled={!writable || busy}
                    onClick={() => {
                      setTypeDeleteError('');
                      setRemoveType({ workspaceId: selectedId, type });
                    }}
                  >
                    <Trash2 className='size-3.5' />
                    {c('Delete', 'Xóa')}
                  </Button>
                </div>
              </div>
            ))}
          </div>
          <Button
            disabled={!writable || busy}
            onClick={() => {
              setTypesOpen(false);
              openSetup({ kind: 'type' });
            }}
          >
            <Plus className='size-4' />
            {c('Add resource type', 'Thêm loại chỗ')}
          </Button>
        </DialogContent>
      </Dialog>
      <Dialog
        open={!!removeType}
        onOpenChange={(open) => {
          if (!open && !busy) setRemoveType(null);
        }}
      >
        <DialogContent>
          <DialogHeader>
            <DialogTitle>{c('Delete this resource type?', 'Xóa loại chỗ này?')}</DialogTitle>
            <DialogDescription>
              {c(
                'Only unused types can be deleted. Existing seats/rooms, archived records and pricing or discount rules block deletion.',
                'Chỉ xóa được loại chỗ chưa được sử dụng. Ghế/phòng trên sơ đồ, bản nháp, bản lưu trữ và quy tắc giá/giảm giá liên quan sẽ chặn thao tác này.'
              )}
            </DialogDescription>
          </DialogHeader>
          <p className='rounded-xl bg-muted px-3 py-2 text-sm font-medium'>
            {removeType?.type.name}
          </p>
          {typeDeleteError && (
            <p
              role='alert'
              className='rounded-xl border border-destructive/20 bg-destructive/5 p-3 text-sm text-destructive'
            >
              {typeDeleteError}
            </p>
          )}
          <div className='flex justify-end gap-2'>
            <Button
              type='button'
              variant='outline'
              disabled={busy}
              onClick={() => setRemoveType(null)}
            >
              {c('Cancel', 'Hủy')}
            </Button>
            <Button
              type='button'
              variant='destructive'
              disabled={busy || !writable}
              onClick={() => void confirmTypeDeletion()}
            >
              {busy ? <LoaderCircle className='size-4' /> : <Trash2 className='size-4' />}
              {c('Delete type', 'Xóa loại chỗ')}
            </Button>
          </div>
        </DialogContent>
      </Dialog>
      <Dialog
        open={!!bulkStatus}
        onOpenChange={(open) => {
          if (!open && !busy) setBulkStatus(null);
        }}
      >
        <DialogContent>
          <DialogHeader>
            <DialogTitle>
              {bulkStatus === 'ACTIVE'
                ? c('Enable all?', 'Bật tất cả?')
                : c('Disable all?', 'Tắt tất cả?')}
            </DialogTitle>
            <DialogDescription>
              {selectedWorkspace?.name} ·{' '}
              {c('Applies across all floors and pages.', 'Áp dụng trên tất cả tầng và trang.')}
            </DialogDescription>
          </DialogHeader>
          <p className='text-muted-foreground text-sm'>
            {bulkStatus === 'ACTIVE'
              ? c(
                  'Enable eligible rooms and open-area seats. Seats inside a room follow its status and are included in the room booking.',
                  'Bật phòng và ghế khu mở đủ điều kiện. Ghế trong phòng tự bật theo và được sử dụng khi khách đặt nguyên phòng.'
                )
              : c(
                  'Stops new bookings for active seats and rooms. Existing bookings are kept.',
                  'Ngừng nhận đặt mới cho các ghế/phòng đang bật. Booking hiện có vẫn được giữ.'
                )}
          </p>
          <div className='flex justify-end gap-3'>
            <Button variant='outline' disabled={busy} onClick={() => setBulkStatus(null)}>
              {c('Cancel', 'Hủy')}
            </Button>
            <Button
              disabled={busy || !bulkStatus}
              onClick={() => {
                if (bulkStatus)
                  void act(
                    () => changeAllStatuses(bulkStatus),
                    (notice) => notice
                  );
              }}
            >
              {busy && <LoaderCircle className='size-4' />}
              {c('Confirm', 'Xác nhận')}
            </Button>
          </div>
        </DialogContent>
      </Dialog>
      <Dialog
        open={!!remove}
        onOpenChange={(open) => {
          if (!open && !busy) setRemove(null);
        }}
      >
        <DialogContent>
          <DialogHeader>
            <DialogTitle>{c('Delete this resource?', 'Xóa ghế/phòng này?')}</DialogTitle>
            <DialogDescription>
              {remove?.code} · {remove?.name}
            </DialogDescription>
          </DialogHeader>
          <p className='text-muted-foreground text-sm'>
            {c(
              'This permanently deletes a resource only if it has no bookings or linked data. If deletion is blocked, disable it instead.',
              'Chỉ xóa vĩnh viễn khi không có booking và dữ liệu liên kết. Nếu không đủ điều kiện, hãy tắt chỗ để giữ lịch sử.'
            )}
          </p>
          <div className='flex justify-end gap-3'>
            <Button variant='outline' disabled={busy} onClick={() => setRemove(null)}>
              {c('Cancel', 'Hủy')}
            </Button>
            <Button
              variant='destructive'
              disabled={busy || !remove}
              onClick={() =>
                remove &&
                void act(() => deleteResource(remove), c('Resource deleted.', 'Đã xóa ghế/phòng.'))
              }
            >
              {busy && <LoaderCircle className='size-4' />}
              {c('Delete', 'Xóa')}
            </Button>
          </div>
        </DialogContent>
      </Dialog>
    </div>
  );
}
