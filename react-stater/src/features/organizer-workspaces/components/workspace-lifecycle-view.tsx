import { UiText } from '@/components/ui/ui-text';
import {
  WorkspaceOverviewHero,
  WorkspaceOverviewNavigation
} from '@/features/organizer-onboarding/components/workspace-overview-hero';
import { WorkspaceHolidayNotice } from '@/features/workspaces/components/detail/workspace-holiday-notice';
import { useQuery } from '@tanstack/react-query';
import { Link, useNavigate } from '@tanstack/react-router';
import { Button } from '@/components/ui/button';
import {
  ArrowLeft,
  Layers3,
  Wrench,
  Pencil,
  ExternalLink,
  PlayCircle,
  PauseCircle
} from '@/components/ui/hugeicons';
import { useAuthStore } from '@/features/auth/store/auth-store';
import { useWizardStore } from '@/features/organizer-onboarding/store/wizard-store';
import {
  WorkspaceOverviewCards,
  formatOverviewNumber
} from '@/features/organizer-onboarding/components/workspace-overview-cards';
import { snapshotFromServer } from '@/features/organizer-onboarding/utils/workspace-edit-snapshot';
import { workspaceSiteOptions } from '@/features/organizer-resources/api/buildings';
import { amenityQueries } from '@/features/amenities/api/queries';
import {
  useWorkspaceDetailQuery,
  useWorkspaceMediaQuery,
  useWorkspaceLifecycleMutation
} from '@/features/workspaces/api';
import { mapCanonicalToOrganizerWorkspace } from '../utils/workspace-mapper';
import { WorkspaceStatusBadge } from './workspace-status-badge';

export function WorkspaceLifecycleView({
  workspaceId
}: {
  workspaceId?: string;
  initialTab?: 'overview' | 'bookings' | 'settings' | 'audit' | 'assets';
}) {
  const navigate = useNavigate();
  const actorId = useAuthStore((s) => s.user?.id ?? 0);
  const query = useWorkspaceDetailQuery(workspaceId ?? '');
  const media = useWorkspaceMediaQuery(workspaceId);
  const amenities = useQuery(amenityQueries.workspaceAmenities(workspaceId));
  const site = useQuery({
    ...workspaceSiteOptions(actorId, Number(workspaceId)),
    enabled: actorId > 0 && !!workspaceId
  });
  const mutation = useWorkspaceLifecycleMutation();
  if (query.isPending)
    return (
      <p role='status' className='p-6 text-sm text-muted-foreground'>
        <UiText value={'Đang tải không gian…'} />
      </p>
    );
  if (query.isError || !query.data)
    return (
      <div className='p-6'>
        <p role='alert'>
          <UiText value={'Không tải được thông tin không gian.'} />
        </p>
        <Button variant='outline' onClick={() => void query.refetch()}>
          <UiText value={'Thử lại'} />
        </Button>
      </div>
    );
  const data = query.data,
    workspace = mapCanonicalToOrganizerWorkspace(data);
  const restricted = workspace.status === 'ARCHIVED';
  const value = snapshotFromServer(data, site.data ?? null, amenities.data ?? [], media.data ?? []);
  const cover = value.media.find((photo) => photo.cover) ?? value.media[0];
  const totalArea = value.floors.reduce(
    (sum, f) =>
      sum +
      f.widthM * f.lengthM -
      (f.outline === 'ROUNDED' ? (4 - Math.PI) * f.cornerRadiusM ** 2 : 0),
    0
  );
  function transition(action: 'ACTIVATE' | 'DRAFT') {
    if (mutation.isPending) return;
    mutation.mutate({
      id: String(data.id),
      dto: { action, expectedVersion: data.version },
      workspaceName: data.name
    });
  }
  return (
    <div className='wizard-shell space-y-5'>
      <div className='flex flex-wrap items-center justify-between gap-3'>
        <Link
          to='/dashboard/organizer/workspaces'
          className='inline-flex items-center gap-1.5 text-xs text-muted-foreground hover:text-foreground'
        >
          <ArrowLeft className='size-3.5' />
          <UiText value={'Không gian của tôi'} />
        </Link>
        <span className='text-[11px] text-muted-foreground'>
          <UiText value={'Chi tiết không gian'} />
        </span>
      </div>
      <section className='overview-hero-shell'>
        <WorkspaceOverviewHero
          name={data.name}
          address={value.address}
          coverUrl={cover?.url}
          photoCount={media.data ? value.media.length : undefined}
          badge={<WorkspaceStatusBadge status={workspace.status} />}
          metrics={
            <dl className='overview-metrics'>
              {site.data && (
                <>
                  <div>
                    <dt>
                      <UiText value={'Tầng'} />
                    </dt>
                    <dd>{value.floors.length}</dd>
                  </div>
                  <div>
                    <dt>
                      <UiText value={'Diện tích cấu hình'} />
                    </dt>
                    <dd>{formatOverviewNumber(totalArea)} m²</dd>
                  </div>
                </>
              )}
              {amenities.data && (
                <div>
                  <dt>
                    <UiText value={'Tiện ích'} />
                  </dt>
                  <dd>{value.amenities.length}</dd>
                </div>
              )}
              {media.data && (
                <div>
                  <dt>
                    <UiText value={'Hình ảnh'} />
                  </dt>
                  <dd>{value.media.length}</dd>
                </div>
              )}
              {workspace.desksCount != null && (
                <div>
                  <dt>
                    <UiText value={'Ghế'} />
                  </dt>
                  <dd>{workspace.desksCount}</dd>
                </div>
              )}
              {workspace.meetingRoomsCount != null && (
                <div>
                  <dt>
                    <UiText value={'Phòng họp'} />
                  </dt>
                  <dd>{workspace.meetingRoomsCount}</dd>
                </div>
              )}
            </dl>
          }
        >
          {!restricted && (
            <>
              <Button asChild size='sm' onClick={() => useWizardStore.getState().resetDraft()}>
                <Link
                  to='/dashboard/organizer/workspaces/create'
                  search={{ id: String(data.id), mode: 'edit' }}
                >
                  <Pencil className='size-3.5' />
                  <UiText value={'Chỉnh sửa hồ sơ'} />
                </Link>
              </Button>
              {(workspace.status === 'ACTIVE' || workspace.status === 'HOLIDAY') && (
                <Button asChild variant='outline' size='sm'>
                  <Link to='/workspaces/$workspaceId' params={{ workspaceId: String(data.id) }}>
                    <ExternalLink className='size-3.5' />
                    <UiText value={'Trang công khai'} />
                  </Link>
                </Button>
              )}
            </>
          )}
        </WorkspaceOverviewHero>
        <div className='overview-management-bar'>
          <Button asChild size='sm' variant='ghost'>
            <Link to='/dashboard/organizer/floorplan' search={{ workspaceId: Number(data.id) }}>
              <Layers3 className='size-4' />
              <UiText value={'Sơ đồ tầng'} />
            </Link>
          </Button>
          <Button asChild size='sm' variant='ghost'>
            <Link to='/dashboard/organizer/blockout' search={{ workspaceId: Number(data.id) }}>
              <Wrench className='size-4' />
              <UiText value={'Lịch bảo trì'} />
            </Link>
          </Button>
          {!restricted && (
            <div className='ml-auto flex flex-wrap gap-2'>
              {workspace.status === 'ACTIVE' || workspace.status === 'HOLIDAY' ? (
                <Button
                  size='sm'
                  variant='outline'
                  disabled={mutation.isPending}
                  onClick={() => transition('DRAFT')}
                >
                  <PauseCircle className='size-3.5' />
                  <UiText value={'Ngưng hoạt động'} />
                </Button>
              ) : (
                workspace.status !== 'MAINTENANCE' && (
                  <Button
                    size='sm'
                    variant='outline'
                    disabled={mutation.isPending}
                    onClick={() => transition('ACTIVATE')}
                  >
                    <PlayCircle className='size-3.5' />
                    <UiText value={'Bật hoạt động'} />
                  </Button>
                )
              )}
              {workspace.status !== 'MAINTENANCE' && (
                <Button
                  size='sm'
                  variant='outline'
                  onClick={() =>
                    void navigate({
                      to: '/dashboard/organizer/blockout',
                      search: { workspaceId: Number(data.id), scope: 'workspace' }
                    })
                  }
                >
                  <Wrench className='size-3.5' />
                  <UiText value={'Bảo trì toàn không gian'} />
                </Button>
              )}
            </div>
          )}
        </div>
      </section>
      <WorkspaceHolidayNotice workspace={data} />
      {mutation.isError && (
        <p role='alert' className='text-xs text-destructive'>
          {mutation.error.message}
        </p>
      )}
      {site.isError || amenities.isError || media.isError ? (
        <div className='wizard-hint' role='alert'>
          <UiText value={'Một số thông tin chưa tải được.'} />
          <Button
            variant='link'
            onClick={() => {
              void site.refetch();
              void amenities.refetch();
              void media.refetch();
            }}
          >
            <UiText value={'Tải lại'} />
          </Button>
        </div>
      ) : site.isPending || amenities.isPending || media.isPending ? (
        <p role='status' className='text-xs text-muted-foreground'>
          <UiText value={'Đang tải tầng, tiện ích và hình ảnh…'} />
        </p>
      ) : null}
      <WorkspaceOverviewNavigation />
      <WorkspaceOverviewCards
        value={value}
        workspaceId={String(data.id)}
        amenityCatalog={amenities.data?.map((a) => ({
          id: a.amenityId,
          name: a.name,
          icon: a.icon
        }))}
        editable={false}
      />
    </div>
  );
}
