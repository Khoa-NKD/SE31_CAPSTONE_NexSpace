
import { UiText, useUiString } from '@/components/ui/ui-text';
import React from 'react';
import { ArrowUpDown, Inbox, RefreshCw, Plus } from '@/components/ui/hugeicons';
import { Checkbox } from '@/components/ui/checkbox';
import { Button } from '@/components/ui/button';
import { ResourceItem } from '../types';
import { ResourceTableRow } from './resource-table-row';

interface ResourceTableProps {
  resources: ResourceItem[];
  selectedIds: string[];
  onToggleSelectAll: (checked: boolean) => void;
  onToggleSelectRow: (id: string, checked: boolean) => void;
  onToggleStatus: (id: string) => void;
  onQuickEdit: (resource: ResourceItem) => void;
  onOpenPricing: (resource: ResourceItem) => void;
  onDelete: (id: string) => void;
  onResetFilters: () => void;
  onOpenAddResource: () => void;
  sortDirection: 'asc' | 'desc';
  onToggleSort: () => void;
}

export function ResourceTable({
  resources,
  selectedIds,
  onToggleSelectAll,
  onToggleSelectRow,
  onToggleStatus,
  onQuickEdit,
  onOpenPricing,
  onDelete,
  onResetFilters,
  onOpenAddResource,
  sortDirection,
  onToggleSort
}: ResourceTableProps) {
  const uiCopy = useUiString();
  const isAllSelected =
    resources.length > 0 && resources.every((r) => selectedIds.includes(r.id));
  const isSomeSelected =
    resources.some((r) => selectedIds.includes(r.id)) && !isAllSelected;

  return (
    <section
      aria-label={uiCopy("Resource Table Grid")}
      className='bg-card rounded-xl border border-border shadow-2xs overflow-hidden flex flex-col'
    >
      <div className='overflow-x-auto'>
        <table className='w-full text-left border-collapse min-w-[1100px]'>
          {/* Table Header */}
          <thead>
            <tr className='bg-muted/50 border-b border-border text-muted-foreground font-semibold text-[11px] sm:text-xs uppercase tracking-wider h-11 select-none'>
              <th className='w-12 px-4 sm:px-5 py-3 text-center' scope='col' aria-label={uiCopy("Select all items")}>
                <span className='sr-only'><UiText value={"Select all resources"} /></span>
                <Checkbox
                  checked={isAllSelected ? true : isSomeSelected ? 'indeterminate' : false}
                  onCheckedChange={(checked) => onToggleSelectAll(!!checked)}
                  aria-label={uiCopy("Select all resources on this page")}
                />
              </th>
              <th className='px-4 py-3' scope='col'>
                <button
                  type='button'
                  onClick={onToggleSort}
                  className='flex items-center gap-1.5 hover:text-foreground transition-colors font-semibold'
                  aria-label={uiCopy("Sort by Resource Code, currently ") + (sortDirection) + ""}
                >
                  <span><UiText value={"Resource Code"} /></span>
                  <ArrowUpDown className='size-3.5' aria-hidden='true' />
                </button>
              </th>
              <th className='px-4 py-3' scope='col'><UiText value={"Type & Specs"} /></th>
              <th className='px-4 py-3' scope='col'><UiText value={"Zone & Location"} /></th>
              <th className='px-4 py-3' scope='col'><UiText value={"Capacity"} /></th>
              <th className='px-4 py-3' scope='col'><UiText value={"Hourly / Daily Rate"} /></th>
              <th className='px-4 py-3' scope='col'><UiText value={"Amenities & Hardware"} /></th>
              <th className='px-4 py-3' scope='col'><UiText value={"Status (Bookable)"} /></th>
              <th className='w-28 px-4 sm:px-5 py-3 text-right sticky right-0 z-20 bg-muted/95 backdrop-blur-xs border-l border-border after:pointer-events-none after:absolute after:inset-y-0 after:left-0 after:w-px after:bg-border shadow-[-6px_0_12px_-2px_rgba(0,0,0,0.08)] dark:shadow-[-8px_0_16px_-2px_rgba(0,0,0,0.45)]' scope='col'><UiText value={"Actions"} /></th>
            </tr>
          </thead>

          {/* Table Body */}
          <tbody className='divide-y divide-border'>
            {resources.length > 0 ? (
              resources.map((resource) => (
                <ResourceTableRow
                  key={resource.id}
                  resource={resource}
                  isSelected={selectedIds.includes(resource.id)}
                  onSelect={(checked) => onToggleSelectRow(resource.id, checked)}
                  onToggleStatus={onToggleStatus}
                  onQuickEdit={onQuickEdit}
                  onOpenPricing={onOpenPricing}
                  onDelete={onDelete}
                />
              ))
            ) : (
              <tr>
                <td colSpan={9} className='py-16 text-center' aria-label={uiCopy("No resources found")}>
                  <div className='flex flex-col items-center justify-center gap-3 max-w-sm mx-auto'>
                    <div className='size-12 rounded-full bg-muted flex items-center justify-center text-muted-foreground'>
                      <Inbox className='size-6' />
                    </div>
                    <div className='flex flex-col gap-1'>
                      <h3 className='text-base font-semibold text-foreground'><UiText value={"No resources found"} /></h3>
                      <p className='text-xs text-muted-foreground'><UiText value={"No inventory matching your selected filters or search keyword."} /></p>
                    </div>
                    <div className='flex items-center gap-2 mt-2'>
                      <Button
                        type='button'
                        variant='outline'
                        size='sm'
                        onClick={onResetFilters}
                        className='gap-1.5 text-xs'
                      >
                        <RefreshCw className='size-3.5' />
                        <span><UiText value={"Reset Filters"} /></span>
                      </Button>
                      <Button
                        type='button'
                        size='sm'
                        onClick={onOpenAddResource}
                        className='gap-1.5 text-xs'
                      >
                        <Plus className='size-3.5' />
                        <span><UiText value={"Add Resource"} /></span>
                      </Button>
                    </div>
                  </div>
                </td>
              </tr>
            )}
          </tbody>
        </table>
      </div>
    </section>
  );
}

