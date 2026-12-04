
import { UiText } from '@/components/ui/ui-text';
import { holidayScheduleError } from '@/features/workspaces/utils/workspace-holiday-schedules';
import { WorkspaceOverviewHero, WorkspaceOverviewNavigation } from './workspace-overview-hero';
import { useRef, useState } from 'react';
import { useLocation, useRouter, Link } from '@tanstack/react-router';
import { useQuery, useQueryClient } from '@tanstack/react-query';
import { useAuthStore } from '@/features/auth/store/auth-store';
import { workspaceSiteOptions } from '@/features/organizer-resources/api/buildings';
import { amenityQueries } from '@/features/amenities/api/queries';
import { amenityService } from '@/features/amenities/api/service';
import { Button } from '@/components/ui/button';
import { CheckCircle2, Save, ArrowLeft, Pencil, X } from '@/components/ui/hugeicons';
import { showWizardSaveResult } from '../utils/wizard-save-notification';
import { isDurableMediaUrl } from '../utils/wizard-api-mapper';
import { useOrganizerCopy } from '@/hooks/use-organizer-copy';
import { workspaceService } from '@/features/workspaces/api';
import { useWizardStore } from '../store/wizard-store';
import { useWizardDraftSync } from '../hooks/use-wizard-draft-sync';
import { workspaceEditSnapshot, snapshotFromServer } from '../utils/workspace-edit-snapshot';
import {
  WorkspaceOverviewCards,
  overviewChangedSections,
  formatOverviewNumber
} from './workspace-overview-cards';
import { WizardStepIntro } from './wizard-step-intro';

export function StepReviewChecklistView() {
  const c = useOrganizerCopy();
  const router = useRouter();
  const client = useQueryClient();
  const search = useLocation().search as Record<string, unknown>;
  const editing = search.mode === 'edit';
  const state = useWizardStore();
  const workspaceId = state.canonicalWorkspaceId ?? String(search.id ?? '');
  const { saveDraftToServer, loadWorkspaceFromServer, hasConflict, isSaving } = useWizardDraftSync();
  const submitting = useRef(false);
  const [reloading, setReloading] = useState(false);
  const [error, setError] = useState('');
  const actorId = useAuthStore((s) => s.user?.id ?? 0);
  const site = useQuery({
    ...workspaceSiteOptions(actorId, Number(workspaceId)),
    enabled: actorId > 0 && !!workspaceId
  });
  const catalog = useQuery(amenityQueries.organizerAvailable());
  // Older local drafts may predate comparison snapshots. Fetch their original without replacing edits.
  const originalQuery = useQuery({
    queryKey: ['workspace-editor-original', actorId, workspaceId],
    enabled: editing && actorId > 0 && !!workspaceId && !state.editBaseline,
    staleTime: Infinity,
    queryFn: async () => {
      const [workspace, media, amenities, building] = await Promise.all([
        workspaceService.getWorkspaceById(workspaceId),
        workspaceService.getWorkspaceMedia(Number(workspaceId)),
        amenityService.getWorkspaceAmenities(workspaceId),
        client.fetchQuery(workspaceSiteOptions(actorId, Number(workspaceId)))
      ]);
      return snapshotFromServer(workspace, building, amenities, media);
    }
  });
  const original = editing ? (state.editBaseline ?? originalQuery.data) : undefined;
  const value = workspaceEditSnapshot(state, site.data);
  const changes = overviewChangedSections(value, original);
  const changeCount = changes.filter(Boolean).length;
  const cover = value.media.find((photo) => photo.cover) ?? value.media[0];
  const valid =
    !holidayScheduleError(value.holidayCodes, value.holidaySchedules) &&
    value.name.trim().length >= 3 &&
    value.name.trim().length <= 100 &&
    !!value.address.trim() &&
    value.floors.length > 0 &&
    (value.is247 || value.schedule.some((day) => day.isOpen)) &&
    value.media.some((photo) => photo.cover && isDurableMediaUrl(photo.url));
  const ready = !site.isPending && !site.isError && (!editing || !!original);
  async function save(next: boolean) {
    if (submitting.current || isSaving || reloading || !ready || (!editing && !valid)) return;
    submitting.current = true;
    setError('');
    try {
      const saved = await saveDraftToServer({ commitEdit: editing, silent: true, inlineErrors: true });
      const latest = useWizardStore.getState();
      if (!saved || !latest.isDraftSynced) {
        setError(latest.syncError || c(
          'Review your latest changes before saving again.',
          'Kiểm tra phần vừa chỉnh rồi lưu lại.'
        ));
        return;
      }
      latest.resetDraft();
      showWizardSaveResult('success', c('Workspace saved', 'Đã lưu thông tin không gian'));
      if (next) {
        await router.navigate({
          to: '/dashboard/organizer/floorplan',
          search: { workspaceId: Number(saved.id) }
        });
      } else {
        await router.navigate({
          to: '/dashboard/organizer/workspaces/lifecycle',
          search: { id: String(saved.id) }
        });
      }
    } finally {
      submitting.current = false;
    }
  }
  async function reloadWorkspace() {
    if (reloading || submitting.current || isSaving) return;
    setReloading(true);
    try {
      await client.invalidateQueries({ queryKey: workspaceSiteOptions(actorId, Number(workspaceId)).queryKey });
      if (await loadWorkspaceFromServer(workspaceId)) setError('');
    } finally {
      setReloading(false);
    }
  }
  function cancel() {
    // Discard only this local working copy; no compensating write can overwrite another update.
    useWizardStore.getState().resetDraft();
    void router.navigate({
      to: '/dashboard/organizer/workspaces/lifecycle',
      search: { id: workspaceId }
    });
  }
  const totalArea = value.floors.reduce(
    (sum, floor) =>
      sum +
      floor.widthM * floor.lengthM -
      (floor.outline === 'ROUNDED' ? (4 - Math.PI) * floor.cornerRadiusM ** 2 : 0),
    0
  );
  return (
    <div className='wizard-shell space-y-5'>
      <Link
        to='/dashboard/organizer/workspaces'
        className='inline-flex items-center gap-1.5 text-xs text-muted-foreground hover:text-foreground'
      >
        <ArrowLeft className='size-3.5' /><UiText value={"Không gian của tôi"} /></Link>
      <WizardStepIntro
        icon={CheckCircle2}
        title={editing ? 'Xem lại thay đổi' : 'Kiểm tra và hoàn tất'}
        description={
          editing
            ? 'Kiểm tra toàn bộ thông tin trước khi lưu. Các mục màu tím là phần bạn đã chỉnh sửa.'
            : 'Xem lại đủ 6 mục trước khi hoàn tất thông tin không gian.'
        }
      />
      <section className='overview-hero-shell'>
        <WorkspaceOverviewHero
          preview
          name={value.name || 'Không gian chưa đặt tên'}
          address={value.address}
          coverUrl={cover?.url}
          photoCount={value.media.length}
          metrics={
            <dl className='overview-metrics'>
              <div>
                <dt><UiText value={"Tầng"} /></dt>
                <dd>{value.floors.length}</dd>
              </div>
              <div>
                <dt><UiText value={"Diện tích cấu hình"} /></dt>
                <dd>{formatOverviewNumber(totalArea)} m²</dd>
              </div>
              <div>
                <dt><UiText value={"Tiện ích"} /></dt>
                <dd>{value.amenities.length}</dd>
              </div>
              <div>
                <dt><UiText value={"Hình ảnh"} /></dt>
                <dd>{value.media.length}</dd>
              </div>
              {editing && original && (
                <div>
                  <dt><UiText value={"Mục đã thay đổi"} /></dt>
                  <dd className='text-primary'>{changeCount}/6</dd>
                </div>
              )}
            </dl>
          }
        />
      </section>
      {!ready && (
        <div
          className='wizard-hint'
          role={site.isError || originalQuery.isError ? 'alert' : 'status'}
        >
          {site.isError || originalQuery.isError ? (
            <>
              <p><UiText value={"Chưa tải được dữ liệu gốc để đối chiếu. Bản sửa của bạn vẫn được giữ lại."} /></p>
              <Button
                variant='link'
                onClick={() => {
                  void site.refetch();
                  void originalQuery.refetch();
                }}
              ><UiText value={"Thử lại"} /></Button>
            </>
          ) : (
            'Đang tải thông tin để đối chiếu thay đổi…'
          )}
        </div>
      )}
      <WorkspaceOverviewNavigation changes={changes} />
      <WorkspaceOverviewCards
        value={value}
        original={ready ? original : undefined}
        workspaceId={workspaceId}
        amenityCatalog={catalog.data}
        editing={editing}
      />
      {error && (
        <div
          role='alert'
          className='rounded-xl border border-destructive/20 bg-destructive/5 p-4 text-xs text-destructive'
        >
          <p>{error}</p>
          {hasConflict && (
            <Button className='mt-3' size='sm' variant='outline' onClick={reloadWorkspace} disabled={reloading || isSaving}>
              {c('Discard unsaved changes and reload', 'Bỏ thay đổi chưa lưu và tải lại')}
            </Button>
          )}
        </div>
      )}
      <div className='wizard-actions overview-review-actions'>
        <p className='mr-auto text-xs text-muted-foreground'>
          {editing ? (original && changeCount === 0 ? (<UiText value={"Chưa có thay đổi so với dữ liệu gốc."} />) : (<UiText value={"Thay đổi chỉ được áp dụng sau khi bạn xác nhận lưu."} />)) : (<UiText value={"Thông tin vẫn là bản nháp cho đến khi bật hoạt động."} />)}
        </p>
        {editing ? (
          <>
            <Button variant='ghost' disabled={isSaving || reloading} onClick={cancel}>
              <X className='size-4' /><UiText value={"Hủy thay đổi"} /></Button>
            <Button variant='outline' disabled={isSaving} asChild>
              <Link
                to='/dashboard/organizer/workspaces/create'
                search={{ id: workspaceId, mode: 'edit' }}
              >
                <Pencil className='size-4' /><UiText value={"Tiếp tục chỉnh sửa"} /></Link>
            </Button>
            <Button
              disabled={isSaving || reloading || !ready || changeCount === 0}
              onClick={() => void save(false)}
            >
              <Save className='size-4' />
              {isSaving ? (<UiText value={"Đang lưu…"} />) : (<UiText value={"Lưu thay đổi"} />)}
            </Button>
          </>
        ) : (
          <>
            <Button
              variant='outline'
              disabled={isSaving || reloading || !ready || !valid}
              onClick={() => void save(false)}
            ><UiText value={"Lưu và hoàn tất"} /></Button>
            <Button disabled={isSaving || reloading || !ready || !valid} onClick={() => void save(true)}><UiText value={"Lưu và thiết lập sơ đồ"} /></Button>
          </>
        )}
      </div>
    </div>
  );
}
