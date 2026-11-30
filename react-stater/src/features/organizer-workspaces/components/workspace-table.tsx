import { flexRender, type Table as TableInstance } from '@tanstack/react-table';
import { DataTablePagination } from '@/components/ui/table/data-table-pagination';
import { DataTableColumnHeader } from '@/components/ui/table/data-table-column-header';
import { Building2, Clock } from '@/components/ui/hugeicons';
import { formatDateTime } from '@/lib/format';
import { useOrganizerCopy } from '@/hooks/use-organizer-copy';
import { WorkspaceFacts } from './workspace-facts';
import type { OrganizerWorkspace } from '../types';

export function WorkspaceTable({ table }: { table: TableInstance<OrganizerWorkspace> }) {
  const c = useOrganizerCopy();
  const nameColumn = table.getColumn('workspace');
  const statusColumn = table.getColumn('status');
  return (
    <div className='@container/workspace-directory min-w-0 space-y-3'>
      <div className='flex flex-wrap items-center justify-between gap-2 px-1'>
        <p className='text-sm font-semibold'>{c('Workspace directory', 'Danh sách không gian')}</p>
        <div className='flex items-center gap-2 text-xs text-muted-foreground'>
          <span className='hidden sm:inline'>{c('Sort by', 'Sắp xếp')}</span>
          {nameColumn && <DataTableColumnHeader column={nameColumn} title={c('Name', 'Tên')} />}
          {statusColumn && (
            <DataTableColumnHeader column={statusColumn} title={c('Status', 'Trạng thái')} />
          )}
        </div>
      </div>
      <div role='list' className='space-y-2.5'>
        {table.getRowModel().rows.map((row) => {
          const workspace = row.original;
          const cells = row.getVisibleCells();
          const identity = cells.find((cell) => cell.column.id === 'workspace');
          const status = cells.find((cell) => cell.column.id === 'status');
          const actions = cells.find((cell) => cell.column.id === 'actions');
          return (
            <article
              key={row.id}
              role='listitem'
              className='group relative min-w-0 overflow-hidden rounded-2xl border border-border/75 bg-gradient-to-r from-card via-card to-primary/[0.025] shadow-sm transition-[border-color,box-shadow] duration-200 hover:border-primary/35 hover:shadow-md focus-within:border-primary/50 motion-reduce:transition-none'
            >
              <div
                className='pointer-events-none absolute inset-y-3 left-0 w-0.5 rounded-r-full bg-primary/0 transition-colors group-hover:bg-primary/60 group-focus-within:bg-primary/60'
                aria-hidden='true'
              />
              <div className='grid min-h-24 min-w-0 grid-cols-1 items-center gap-x-4 gap-y-2 px-3 py-3 @lg/workspace-directory:grid-cols-[minmax(0,1fr)_320px] @4xl/workspace-directory:grid-cols-[minmax(0,1fr)_280px_320px] @4xl/workspace-directory:px-4'>
                <div className='min-w-0'>
                  {identity && flexRender(identity.column.columnDef.cell, identity.getContext())}
                </div>
                <div className='col-span-1 row-start-3 min-w-0 border-t border-border/60 pt-2 @lg/workspace-directory:col-span-2 @lg/workspace-directory:row-start-2 @4xl/workspace-directory:col-span-1 @4xl/workspace-directory:col-start-2 @4xl/workspace-directory:row-start-1 @4xl/workspace-directory:border-0 @4xl/workspace-directory:pt-0'>
                  <WorkspaceFacts workspace={workspace} compact />
                  {workspace.lastStatusChange && (
                    <p className='mt-1.5 inline-flex items-center gap-1 text-[10px] text-muted-foreground/80'>
                      <Clock className='size-2.5' />
                      {c('Updated', 'Cập nhật')} {formatDateTime(workspace.lastStatusChange)}
                    </p>
                  )}
                </div>
                <div className='col-start-1 row-start-2 flex flex-wrap items-center justify-between gap-3 @lg/workspace-directory:col-start-2 @lg/workspace-directory:row-start-1 @lg/workspace-directory:grid @lg/workspace-directory:w-80 @lg/workspace-directory:grid-cols-[128px_180px] @4xl/workspace-directory:col-start-3'>
                  <div className='w-32 [&>span]:w-full [&>span]:justify-center'>
                    {status && flexRender(status.column.columnDef.cell, status.getContext())}
                  </div>
                  {actions && flexRender(actions.column.columnDef.cell, actions.getContext())}
                </div>
              </div>
            </article>
          );
        })}
        {!table.getRowModel().rows.length && (
          <div className='rounded-2xl border bg-card px-5 py-14 text-center'>
            <Building2 className='mx-auto mb-3 size-7 text-muted-foreground/50' />
            <p className='text-sm text-muted-foreground'>
              {c('No workspaces match your filters.', 'Không có không gian phù hợp với bộ lọc.')}
            </p>
          </div>
        )}
      </div>
      <DataTablePagination table={table} />
    </div>
  );
}
