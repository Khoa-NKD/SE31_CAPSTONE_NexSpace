
import { UiText, useUiString } from '@/components/ui/ui-text';
import { formatDateLabel } from '@/lib/format';
import React, { useState, useMemo } from 'react';
import { Building2, CheckCircle2, ChevronRight, Star } from '@/components/ui/hugeicons';
import { Button } from '@/components/ui/button';
import { WorkspaceDirectoryItem } from '../data/mock-workspaces-directory';

interface WorkspaceDirectoryTableProps {
  items: WorkspaceDirectoryItem[];
  selectedWorkspaceId?: string;
  onSelectWorkspace: (item: WorkspaceDirectoryItem) => void;
  page?: number;
  pageSize?: number;
  onPageChange?: (page: number) => void;
  onPageSizeChange?: (pageSize: number) => void;
}

function getStatusBadge(status: WorkspaceDirectoryItem['status']) {
  switch (status) {
    case 'active':
      return (
        <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-emerald-50 dark:bg-emerald-950/50 text-emerald-800 dark:text-emerald-300 border border-emerald-300 dark:border-emerald-800'>
          <span className='w-1.5 h-1.5 rounded-full bg-emerald-500' aria-hidden='true'></span><UiText value={"Active & Bookable"} /></span>
      );
    case 'pending':
      return (
        <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-amber-50 dark:bg-amber-950/50 text-amber-800 dark:text-amber-300 border border-amber-300 dark:border-amber-800'>
          <span className='w-1.5 h-1.5 rounded-full bg-amber-500' aria-hidden='true'></span><UiText value={"Pending (Đang xử lý)"} /></span>
      );
    case 'maintenance':
      return (
        <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-indigo-50 dark:bg-indigo-950/50 text-indigo-800 dark:text-indigo-300 border border-indigo-300 dark:border-indigo-800'>
          <span className='w-1.5 h-1.5 rounded-full bg-indigo-500' aria-hidden='true'></span><UiText value={"Maintenance (Bảo trì)"} /></span>
      );
    case 'draft':
      return (
        <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300 border border-slate-300 dark:border-slate-700'>
          <span className='w-1.5 h-1.5 rounded-full bg-slate-400' aria-hidden='true'></span><UiText value={"Draft (Nháp)"} /></span>
      );
    case 'suspended':
      return (
        <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-rose-50 dark:bg-rose-950/50 text-rose-800 dark:text-rose-300 border border-rose-300 dark:border-rose-800'>
          <span className='w-1.5 h-1.5 rounded-full bg-rose-500' aria-hidden='true'></span><UiText value={"Suspended"} /></span>
      );
    case 'archived':
      return (
        <span className='inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300 border border-slate-300 dark:border-slate-700'>
          <span className='w-1.5 h-1.5 rounded-full bg-slate-500' aria-hidden='true'></span><UiText value={"Archived"} /></span>
      );
  }
}

export function WorkspaceDirectoryTable({
  items,
  selectedWorkspaceId,
  onSelectWorkspace,
  page,
  pageSize,
  onPageChange,
  onPageSizeChange
}: WorkspaceDirectoryTableProps) {
  const uiCopy = useUiString();
  const [internalPage, setInternalPage] = useState(1);
  const [internalPageSize, setInternalPageSize] = useState(10);

  const currentPage = page ?? internalPage;
  const currentPageSize = pageSize ?? internalPageSize;

  const handlePageChange = (p: number) => {
    if (onPageChange) {
      onPageChange(p);
    } else {
      setInternalPage(p);
    }
  };

  const handlePageSizeChange = (s: number) => {
    if (onPageSizeChange) {
      onPageSizeChange(s);
    } else {
      setInternalPageSize(s);
      setInternalPage(1);
    }
  };

  const totalItems = items.length;
  const totalPages = Math.max(1, Math.ceil(totalItems / currentPageSize));
  const safePage = Math.min(Math.max(1, currentPage), totalPages);
  const startItem = totalItems === 0 ? 0 : (safePage - 1) * currentPageSize + 1;
  const endItem = Math.min(totalItems, safePage * currentPageSize);

  const paginatedItems = useMemo(() => {
    const startIndex = (safePage - 1) * currentPageSize;
    return items.slice(startIndex, startIndex + currentPageSize);
  }, [items, safePage, currentPageSize]);

  const getPageNumbers = () => {
    const pages: (number | string)[] = [];
    if (totalPages <= 5) {
      for (let i = 1; i <= totalPages; i++) {
        pages.push(i);
      }
    } else {
      if (safePage <= 3) {
        pages.push(1, 2, 3, '...', totalPages);
      } else if (safePage >= totalPages - 2) {
        pages.push(1, '...', totalPages - 2, totalPages - 1, totalPages);
      } else {
        pages.push(1, '...', safePage, '...', totalPages);
      }
    }
    return pages;
  };

  if (items.length === 0) {
    return (
      <div className='p-12 text-center bg-card rounded-xl border border-border shadow-2xs'>
        <Building2 className='size-10 text-muted-foreground mx-auto mb-3 opacity-60' aria-hidden='true' />
        <h3 className='text-sm font-semibold text-foreground'><UiText value={"No workspaces found"} /></h3>
        <p className='text-xs text-muted-foreground mt-1'><UiText value={"Try adjusting your search criteria or changing the selected status filter."} /></p>
      </div>
    );
  }

  return (
    <div className='bg-card rounded-xl border border-border shadow-2xs overflow-hidden'>
      <div className='overflow-x-auto'>
        <table className='w-full min-w-[1020px] text-left border-collapse text-xs' aria-label={uiCopy("Workspaces directory inventory table")}>
          <thead>
            <tr className='border-b border-border bg-muted/40 text-[11px] font-semibold uppercase tracking-wider text-muted-foreground'>
              <th scope='col' className='px-4 py-3.5'><UiText value={"Hub ID"} /></th>
              <th scope='col' className='px-4 py-3.5'><UiText value={"Workspace & Facility"} /></th>
              <th scope='col' className='px-4 py-3.5'><UiText value={"Organizer Legal Entity"} /></th>
              <th scope='col' className='px-4 py-3.5'><UiText value={"Location"} /></th>
              <th scope='col' className='px-4 py-3.5'><UiText value={"Capacity"} /></th>
              <th scope='col' className='px-4 py-3.5 text-right'><UiText value={"Bookings"} /></th>
              <th scope='col' className='px-4 py-3.5'><UiText value={"Status"} /></th>
              <th scope='col' className='px-4 py-3.5'><UiText value={"Updated"} /></th>
              <th scope='col' className='px-4 py-3.5 text-right sticky right-0 z-20 bg-muted/95 backdrop-blur-xs border-l border-border after:pointer-events-none after:absolute after:inset-y-0 after:left-0 after:w-px after:bg-border shadow-[-6px_0_12px_-2px_rgba(0,0,0,0.08)] dark:shadow-[-8px_0_16px_-2px_rgba(0,0,0,0.45)]'><UiText value={"Action"} /></th>
            </tr>
          </thead>
          <tbody className='divide-y divide-border'>
            {paginatedItems.map((workspace) => {
              const isSelected = selectedWorkspaceId === workspace.id;

              return (
                <tr
                  key={workspace.id}
                  onClick={() => onSelectWorkspace(workspace)}
                  className={`group cursor-pointer transition-colors hover:bg-muted/50 ${
                    isSelected ? 'bg-primary/5 dark:bg-primary/10 border-l-4 border-l-primary' : ''
                  }`}
                >
                  {/* Hub ID */}
                  <td className='px-4 py-4 font-mono font-semibold text-primary'>
                    #{workspace.id}
                  </td>

                  {/* Workspace & Facility */}
                  <td className='px-4 py-4' aria-label={workspace.name}>
                    <div className='flex flex-wrap items-center justify-center sm:justify-end gap-2 sm:gap-3'>
                      <div className='w-9 h-9 rounded-lg bg-primary/10 flex items-center justify-center text-primary shrink-0'>
                        <Building2 className='size-5' aria-hidden='true' />
                      </div>
                      <div>
                        <div className='font-bold text-foreground text-xs sm:text-sm group-hover:text-primary transition-colors'>
                          {workspace.name}
                        </div>
                        <div className='text-[11px] text-muted-foreground mt-0.5 flex items-center gap-2'>
                          <span>{workspace.facilitySubtitle}</span>
                          <span className='inline-flex items-center gap-0.5 font-semibold text-amber-700 dark:text-amber-400'>
                            <Star className='size-3 fill-amber-500 text-amber-500' aria-hidden='true' />
                            {workspace.rating}
                          </span>
                        </div>
                      </div>
                    </div>
                  </td>

                  {/* Organizer */}
                  <td className='px-4 py-4'>
                    <div className='flex items-center gap-1.5'>
                      <span className='font-medium text-foreground'>{workspace.organizerLegalName}</span>
                      {workspace.organizerVerified && (
                        <CheckCircle2 className='size-3.5 text-primary shrink-0' aria-hidden='true' />
                      )}
                    </div>
                    <div className='text-[10px] font-mono text-muted-foreground mt-0.5'><UiText value={"Tax ID: "} />{workspace.organizerTaxId}
                    </div>
                  </td>

                  {/* Location */}
                  <td className='px-4 py-4 text-foreground'>
                    <span>{workspace.metroZone}</span>
                  </td>

                  {/* Capacity */}
                  <td className='px-4 py-4 font-medium text-foreground'>
                    <span>{workspace.capacityLabel}</span>
                  </td>

                  {/* Bookings */}
                  <td className='px-4 py-4 text-right font-mono font-bold text-foreground'>
                    {(workspace.bookingCount ?? 0).toLocaleString('en-US')}
                  </td>

                  {/* Status */}
                  <td className='px-4 py-4'>
                    {getStatusBadge(workspace.status)}
                  </td>

                  {/* Submitted */}
                  <td className='px-4 py-4 text-muted-foreground text-[11px]'>
                    <div>{formatDateLabel(workspace.submittedAt)}</div>
                    <div className='text-[10px] text-muted-foreground/80 font-mono'>{workspace.submittedTime}</div>
                  </td>

                  {/* Action */}
                  <td className='px-4 py-4 text-right sticky right-0 z-10 bg-card group-hover:bg-muted/50 transition-colors border-l border-border after:pointer-events-none after:absolute after:inset-y-0 after:left-0 after:w-px after:bg-border shadow-[-6px_0_12px_-2px_rgba(0,0,0,0.08)] dark:shadow-[-8px_0_16px_-2px_rgba(0,0,0,0.45)]'>
                    <Button
                      type='button'
                      variant='outline'
                      size='sm'
                      onClick={(e) => {
                        e.stopPropagation();
                        onSelectWorkspace(workspace);
                      }}
                      className='h-8 px-3 text-xs gap-1 hover:border-primary hover:text-primary'
                      aria-label={`Inspect ${workspace.name}`}
                    >
                      <span><UiText value={"Review Details"} /></span>
                      <ChevronRight className='size-3.5' aria-hidden='true' />
                    </Button>
                  </td>
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>

      {/* Pagination Footer */}
      <div className='p-4 border-t border-border bg-muted/20 flex flex-col sm:flex-row items-center justify-between gap-3 text-xs text-muted-foreground select-none'>
        <div><UiText value={"Showing"} />{' '}
          <strong className='text-foreground font-semibold'>
            {totalItems === 0 ? 0 : `${startItem}–${endItem}`}
          </strong>{' '}
          of <strong className='text-foreground font-semibold'>{totalItems}</strong><UiText value={" workspaces"} /></div>

        <div className='flex flex-wrap items-center justify-center sm:justify-end gap-2 sm:gap-3'>
          {/* Rows per page selector */}
          <div className='flex items-center gap-1.5'>
            <span className='text-[11px] text-muted-foreground whitespace-nowrap'><UiText value={"Rows per page"} /></span>
            <select
              aria-label={uiCopy("Rows per page")}
              value={currentPageSize}
              onChange={(e) => handlePageSizeChange(Number(e.target.value))}
              className='h-7 rounded border border-border bg-card px-2 text-xs text-foreground focus:outline-hidden focus:ring-1 focus:ring-primary cursor-pointer'
            >
              <option value={5}>5</option>
              <option value={10}>10</option>
              <option value={20}>20</option>
              <option value={50}>50</option>
            </select>
          </div>

          {/* Navigation buttons */}
          <div className='inline-flex items-center gap-1'>
            <button
              type='button'
              onClick={() => handlePageChange(safePage - 1)}
              disabled={safePage <= 1}
              className='px-2.5 py-1 rounded border border-border bg-card text-foreground hover:bg-muted disabled:opacity-40 disabled:cursor-not-allowed transition-colors'
              aria-label={uiCopy("Previous page")}
            ><UiText value={"Previous"} /></button>

            {getPageNumbers().map((p, idx) => {
              if (p === '...') {
                return (
                  <span key={`ellipsis-${idx}`} className='px-1 text-muted-foreground'>
                    ...
                  </span>
                );
              }
              const isCurrent = p === safePage;
              return (
                <button
                  key={`page-${p}`}
                  type='button'
                  onClick={() => handlePageChange(Number(p))}
                  aria-current={isCurrent ? 'page' : undefined}
                  className={`min-w-[28px] px-2 py-1 rounded text-center font-medium transition-colors ${
                    isCurrent
                      ? 'bg-primary text-white font-semibold shadow-2xs'
                      : 'border border-border bg-card text-foreground hover:bg-muted'
                  }`}
                >
                  {p}
                </button>
              );
            })}

            <button
              type='button'
              onClick={() => handlePageChange(safePage + 1)}
              disabled={safePage >= totalPages}
              className='px-2.5 py-1 rounded border border-border bg-card text-foreground hover:bg-muted disabled:opacity-40 disabled:cursor-not-allowed transition-colors'
              aria-label={uiCopy("Next page")}
            ><UiText value={"Next"} /></button>
          </div>
        </div>
      </div>
    </div>
  );
}
