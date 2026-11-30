
import { UiText, useUiString } from '@/components/ui/ui-text';
import React from 'react';
import { Users, Building2, CheckCircle2, CalendarCheck2 } from '@/components/ui/hugeicons';
import { WorkspaceKpis } from '../data/mock-workspaces';

interface WorkspaceStatusKpiGridProps {
  kpis: WorkspaceKpis;
}

export function WorkspaceStatusKpiGrid({ kpis }: WorkspaceStatusKpiGridProps) {
  const uiCopy = useUiString();
  const totalUsers = kpis.totalPlatformUsers ?? 0;
  const activeOrganizers = kpis.activeOrganizers ?? 0;
  const activeWorkspaces = kpis.activeWorkspaces ?? kpis.activeCount ?? kpis.totalPublishedSpaces ?? 0;
  const totalBookings = kpis.totalBookings ?? 0;

  return (
    <section aria-label={uiCopy("Platform & Workspace System Metrics")} className='grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 mb-6'>
      {/* KPI 1: Total Platform Users */}
      <div className='bg-card p-5 rounded-xl border border-border shadow-2xs hover:border-primary/40 transition-all'>
        <div className='flex items-center justify-between mb-3'>
          <span className='text-xs font-medium text-muted-foreground'><UiText value={"Total Platform Users"} /></span>
          <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-xs font-semibold bg-indigo-50 dark:bg-indigo-950/50 text-indigo-800 dark:text-indigo-300 border border-indigo-200 dark:border-indigo-800'>
            <Users className='size-3' aria-hidden='true' /><UiText value={"System-Wide"} /></span>
        </div>
        <div className='flex items-baseline gap-3 mb-2'>
          <span className='text-2xl lg:text-3xl font-bold font-heading text-foreground'>
            {totalUsers.toLocaleString('en-US')}
          </span>
          <span className='text-xs text-muted-foreground font-mono'><UiText value={"Registered accounts"} /></span>
        </div>
        <p className='text-xs text-muted-foreground'><UiText value={"Total customers, organizers, and administrators on NexSpace"} /></p>
      </div>

      {/* KPI 2: Active Organizers */}
      <div className='bg-card p-5 rounded-xl border border-border shadow-2xs hover:border-primary/40 transition-all'>
        <div className='flex items-center justify-between mb-3'>
          <span className='text-xs font-medium text-muted-foreground'><UiText value={"Active Organizers"} /></span>
          <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-xs font-semibold bg-emerald-50 dark:bg-emerald-950/50 text-emerald-800 dark:text-emerald-300 border border-emerald-200 dark:border-emerald-800'>
            <Building2 className='size-3' aria-hidden='true' /><UiText value={"Verified Partners"} /></span>
        </div>
        <div className='flex items-baseline gap-3 mb-2'>
          <span className='text-2xl lg:text-3xl font-bold font-heading text-foreground'>
            {activeOrganizers.toLocaleString('en-US')}
          </span>
          <span className='text-xs text-muted-foreground font-mono'><UiText value={"Active operators"} /></span>
        </div>
        <p className='text-xs text-muted-foreground'><UiText value={"Workspace operators with active accounts managing spaces"} /></p>
      </div>

      {/* KPI 3: Active Workspaces */}
      <div className='bg-card p-5 rounded-xl border border-border shadow-2xs hover:border-primary/40 transition-all'>
        <div className='flex items-center justify-between mb-3'>
          <span className='text-xs font-medium text-muted-foreground'><UiText value={"Active Workspaces"} /></span>
          <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-xs font-semibold bg-emerald-50 dark:bg-emerald-950/50 text-emerald-800 dark:text-emerald-300 border border-emerald-200 dark:border-emerald-800'>
            <CheckCircle2 className='size-3' aria-hidden='true' /><UiText value={"Auto-Approved & Live"} /></span>
        </div>
        <div className='flex items-baseline gap-3 mb-2'>
          <span className='text-2xl lg:text-3xl font-bold font-heading text-foreground'>
            {activeWorkspaces.toLocaleString('en-US')}
          </span>
          <span className='text-xs text-muted-foreground font-mono'>
            {kpis.totalWorkspaces != null ? <><UiText value='of' /> {kpis.totalWorkspaces} <UiText value='total' /></> : <UiText value='Live on marketplace' /> }
          </span>
        </div>
        <p className='text-xs text-muted-foreground'>
          {kpis.pendingCount ? <>{kpis.pendingCount} <UiText value='pending' /> · </> : ''}
          {kpis.maintenanceCount ? <>{kpis.maintenanceCount} <UiText value='maintenance' /> · </> : ''}
          {kpis.draftCount ? <>{kpis.draftCount} <UiText value='draft' /></> : <UiText value='Publicly bookable workspaces' />}
        </p>
      </div>

      {/* KPI 4: Total Bookings */}
      <div className='bg-card p-5 rounded-xl border border-border shadow-2xs hover:border-primary/40 transition-all'>
        <div className='flex items-center justify-between mb-3'>
          <span className='text-xs font-medium text-muted-foreground'><UiText value={"Total Bookings"} /></span>
          <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-xs font-semibold bg-sky-50 dark:bg-sky-950/50 text-sky-800 dark:text-sky-300 border border-sky-200 dark:border-sky-800'>
            <CalendarCheck2 className='size-3' aria-hidden='true' /><UiText value={"Platform Volume"} /></span>
        </div>
        <div className='flex items-baseline gap-3 mb-2'>
          <span className='text-2xl lg:text-3xl font-bold font-heading text-foreground'>
            {totalBookings.toLocaleString('en-US')}
          </span>
          <span className='text-xs text-muted-foreground font-mono'><UiText value={"All workspaces"} /></span>
        </div>
        <p className='text-xs text-muted-foreground'><UiText value={"Cumulative bookings recorded across all workspaces in the system"} /></p>
      </div>
    </section>
  );
}
