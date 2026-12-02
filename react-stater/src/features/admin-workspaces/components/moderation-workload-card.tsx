
import { UiText } from '@/components/ui/ui-text';
import React from 'react';
import { Link } from '@tanstack/react-router';
import { ClipboardCheck, Building2, DraftingCompass, CheckCircle2, ArrowRight } from '@/components/ui/hugeicons';
import { ModerationWorkloadItem } from '../data/mock-workspaces';

interface ModerationWorkloadCardProps {
  items: ModerationWorkloadItem[];
  awaitingCount: number;
  averageTurnaroundHours?: number;
}

export function ModerationWorkloadCard({
  items,
  awaitingCount,
  averageTurnaroundHours: _averageTurnaroundHours
}: ModerationWorkloadCardProps) {
  return (
    <div className='bg-card p-4 sm:p-6 rounded-xl border border-border shadow-2xs flex flex-col justify-between'>
      <div>
        {/* Header */}
        <div className='flex flex-wrap items-center justify-between gap-2 mb-4'>
          <div className='flex items-center gap-2'>
            <div className='p-2 rounded-lg bg-primary/10 text-primary shrink-0'>
              <ClipboardCheck className='size-5' aria-hidden='true' />
            </div>
            <h2 className='text-base font-bold font-heading text-foreground'><UiText value={"Workspace Lifecycle & Operations"} /></h2>
          </div>
          <span className='px-2.5 py-1 text-xs font-semibold rounded-full bg-emerald-50 dark:bg-emerald-950/50 text-emerald-800 dark:text-emerald-300 border border-emerald-200 dark:border-emerald-800 shrink-0'><UiText value={"Auto-Approval Enabled"} /></span>
        </div>

        <p className='text-xs text-muted-foreground mb-5'><UiText value={"Published workspaces are automatically approved to Active. Below are workspaces currently in Pending or Maintenance state."} /></p>

        {/* Categorized Inspection Items */}
        <div className='space-y-3 mb-5'>
          {items.length === 0 ? (
            <div className='p-6 rounded-lg bg-muted/40 border border-border text-center text-xs text-muted-foreground'>
              <CheckCircle2 className='size-6 text-emerald-600 dark:text-emerald-400 mx-auto mb-2 opacity-80' />
              <p className='font-semibold text-foreground'><UiText value={"All published workspaces are active"} /></p>
              <p className='mt-1 text-[11px] text-muted-foreground'><UiText value={"No workspaces are currently in pending processing or maintenance mode."} /></p>
            </div>
          ) : (
            items.map((item) => (
              <div
                key={item.id}
                className='p-3.5 rounded-lg bg-muted/50 border border-border flex flex-col sm:flex-row sm:items-start justify-between gap-3 hover:border-primary/40 transition-colors'
              >
                <div className='flex items-start gap-3 min-w-0'>
                  <div className={`w-8 h-8 rounded-lg flex items-center justify-center mt-0.5 shrink-0 ${item.iconBgClass} ${item.iconColorClass}`}>
                    {item.icon === 'add_business' ? (
                      <Building2 className='size-4' aria-hidden='true' />
                    ) : (
                      <DraftingCompass className='size-4' aria-hidden='true' />
                    )}
                  </div>
                  <div className='min-w-0'>
                    <h3 className='text-xs font-bold text-foreground'><UiText value={item.title} /></h3>
                    <p className='text-xs text-muted-foreground mt-0.5'><UiText value={item.description} /></p>
                  </div>
                </div>
                <div className='flex flex-wrap items-center gap-2 shrink-0'>
                  <span className='font-mono text-[11px] font-semibold text-foreground bg-card px-2 py-0.5 rounded border border-border'>
                    <UiText value={item.priorityLabel} />
                  </span>
                  <Link
                    to='/dashboard/admin/workspaces/directory'
                    search={item.workspaceId ? { hubId: item.workspaceId } : { status: 'pending' }}
                    className='inline-flex items-center gap-1 text-[11px] font-semibold text-primary hover:underline px-2 py-0.5 rounded bg-primary/10'
                  ><UiText value={"View Directory"} /><ArrowRight className='size-3' />
                  </Link>
                </div>
              </div>
            ))
          )}
        </div>
      </div>

      {/* Footer Action & SLA Telemetry */}
      <div className='pt-4 border-t border-border flex flex-wrap items-center justify-between gap-2'>
        <div className='flex items-center gap-2'>
          <CheckCircle2 className='size-4 text-emerald-600 dark:text-emerald-400' aria-hidden='true' />
          <span className='font-mono text-xs text-muted-foreground'><UiText value={"Lifecycle Status: "} /><strong className='text-foreground font-semibold'>{awaitingCount > 0 ? <>{awaitingCount} <UiText value='in transition/maintenance' /></> : <UiText value='All normal' />}</strong>
          </span>
        </div>
        <Link
          to='/dashboard/admin/workspaces/directory'
          className='inline-flex items-center gap-1.5 text-xs text-primary hover:text-indigo-700 transition-colors font-semibold'
        >
          <span><UiText value={"Open Workspace Directory"} /></span>
          <ArrowRight className='size-3.5' aria-hidden='true' />
        </Link>
      </div>
    </div>
  );
}
