
import { UiText, useUiString } from '@/components/ui/ui-text';
import React from 'react';
import { Search, RotateCcw } from '@/components/ui/hugeicons';
import { Input } from '@/components/ui/input';
import { Button } from '@/components/ui/button';
import { WorkspaceStatus, WorkspaceDirectorySummaryKpis } from '../data/mock-workspaces-directory';

interface WorkspaceDirectoryFiltersProps {
  searchQuery: string;
  onSearchChange: (value: string) => void;
  statusFilter: WorkspaceStatus | 'all';
  onStatusChange: (status: WorkspaceStatus | 'all') => void;
  selectedCity: string;
  onCityChange: (city: string) => void;
  kpis: WorkspaceDirectorySummaryKpis;
  onReset: () => void;
}

export function WorkspaceDirectoryFilters({
  searchQuery,
  onSearchChange,
  statusFilter,
  onStatusChange,
  selectedCity,
  onCityChange,
  kpis,
  onReset
}: WorkspaceDirectoryFiltersProps) {
  const uiCopy = useUiString();
  const isFiltered = searchQuery !== '' || statusFilter !== 'all' || selectedCity !== 'all';

  return (
    <div className='flex flex-col lg:flex-row lg:items-center justify-between gap-4 p-4 bg-card rounded-xl border border-border shadow-2xs mb-6'>
      {/* Left: Search Bar */}
      <div className='relative flex-1 min-w-0 w-full sm:min-w-[260px] max-w-lg'>
        <Search
          className='absolute left-3 top-1/2 -translate-y-1/2 size-4 text-muted-foreground pointer-events-none'
          aria-hidden='true'
        />
        <Input
          type='text'
          value={searchQuery}
          onChange={(e) => onSearchChange(e.target.value)}
          placeholder={uiCopy("Search by Workspace Name, Hub ID (WS-...), Organizer...")}
          className='pl-9 h-10 text-xs sm:text-sm bg-background border-border shadow-none'
          aria-label={uiCopy("Filter workspaces by name, Hub ID, or organizer")}
        />
      </div>

      {/* Right: Status Tabs and City Dropdown */}
      <div className='flex max-w-full flex-wrap items-center gap-3'>
        {/* Status Filter Buttons */}
        <div
          role='tablist'
          aria-label={uiCopy("Filter workspaces by status")}
          className='inline-flex max-w-full overflow-x-auto [scrollbar-width:none] [&::-webkit-scrollbar]:hidden p-1 bg-muted/60 rounded-lg border border-border [&>button]:shrink-0 [&>button]:whitespace-nowrap'
        >
          <button
            type='button'
            role='tab'
            aria-selected={statusFilter === 'all'}
            onClick={() => onStatusChange('all')}
            className={`px-3 py-1.5 rounded-md text-xs font-semibold transition-all ${
              statusFilter === 'all'
                ? 'bg-card text-foreground shadow-2xs'
                : 'text-muted-foreground hover:text-foreground'
            }`}
          ><UiText value={"All ("} />{kpis.totalCount})
          </button>
          <button
            type='button'
            role='tab'
            aria-selected={statusFilter === 'active'}
            onClick={() => onStatusChange('active')}
            className={`px-3 py-1.5 rounded-md text-xs font-semibold transition-all ${
              statusFilter === 'active'
                ? 'bg-card text-foreground shadow-2xs'
                : 'text-muted-foreground hover:text-foreground'
            }`}
          ><UiText value={"Active ("} />{kpis.activeCount})
          </button>
          <button
            type='button'
            role='tab'
            aria-selected={statusFilter === 'pending'}
            onClick={() => onStatusChange('pending')}
            className={`px-3 py-1.5 rounded-md text-xs font-semibold transition-all ${
              statusFilter === 'pending'
                ? 'bg-card text-foreground shadow-2xs'
                : 'text-muted-foreground hover:text-foreground'
            }`}
          ><UiText value={"Pending ("} />{kpis.pendingCount})
          </button>
          <button
            type='button'
            role='tab'
            aria-selected={statusFilter === 'maintenance'}
            onClick={() => onStatusChange('maintenance')}
            className={`px-3 py-1.5 rounded-md text-xs font-semibold transition-all ${
              statusFilter === 'maintenance'
                ? 'bg-card text-foreground shadow-2xs'
                : 'text-muted-foreground hover:text-foreground'
            }`}
          ><UiText value={"Maintenance ("} />{kpis.maintenanceCount})
          </button>
          <button
            type='button'
            role='tab'
            aria-selected={statusFilter === 'draft'}
            onClick={() => onStatusChange('draft')}
            className={`px-3 py-1.5 rounded-md text-xs font-semibold transition-all ${
              statusFilter === 'draft'
                ? 'bg-card text-foreground shadow-2xs'
                : 'text-muted-foreground hover:text-foreground'
            }`}
          ><UiText value={"Draft ("} />{kpis.draftCount})
          </button>
          <button
            type='button'
            role='tab'
            aria-selected={statusFilter === 'suspended'}
            onClick={() => onStatusChange('suspended')}
            className={`px-3 py-1.5 rounded-md text-xs font-semibold transition-all ${
              statusFilter === 'suspended'
                ? 'bg-card text-foreground shadow-2xs'
                : 'text-muted-foreground hover:text-foreground'
            }`}
          ><UiText value={"Suspended ("} />{kpis.suspendedCount})
          </button>
          {typeof kpis.archivedCount === 'number' && kpis.archivedCount > 0 && (
            <button
              type='button'
              role='tab'
              aria-selected={statusFilter === 'archived'}
              onClick={() => onStatusChange('archived')}
              className={`px-3 py-1.5 rounded-md text-xs font-semibold transition-all ${
                statusFilter === 'archived'
                  ? 'bg-card text-foreground shadow-2xs'
                  : 'text-muted-foreground hover:text-foreground'
              }`}
            ><UiText value={"Archived ("} />{kpis.archivedCount})
            </button>
          )}
        </div>

        {/* City Filter */}
        <select
          value={selectedCity}
          onChange={(e) => onCityChange(e.target.value)}
          aria-label={uiCopy("Filter by Metro Hub City")}
          className='h-9 px-3 rounded-lg border border-border bg-background text-xs font-medium text-foreground focus:outline-hidden focus:ring-2 focus:ring-ring'
        >
          <option value='all'><UiText value={"All Metro Hubs"} /></option>
          <option value='Ho Chi Minh City'><UiText value={"Ho Chi Minh City"} /></option>
          <option value='Hanoi'><UiText value={"Hanoi"} /></option>
          <option value='Da Nang'><UiText value={"Da Nang"} /></option>
        </select>

        {/* Reset button */}
        {isFiltered && (
          <Button
            type='button'
            variant='ghost'
            size='sm'
            onClick={onReset}
            className='h-9 px-2.5 text-xs text-muted-foreground hover:text-foreground'
          >
            <RotateCcw className='size-3.5 mr-1.5' aria-hidden='true' />
            <span><UiText value={"Reset"} /></span>
          </Button>
        )}
      </div>
    </div>
  );
}
