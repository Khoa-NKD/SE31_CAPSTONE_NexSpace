
import { UiText, useUiString } from '@/components/ui/ui-text';
import { Link } from '@tanstack/react-router';
import { ChevronRight } from '@/components/ui/hugeicons';

interface ReviewHeaderProps {
  workspaceId?: number;
  workspaceName?: string;
  resourceCode?: string;
}

export function ReviewHeader({
  workspaceId,
  workspaceName,
  resourceCode
}: ReviewHeaderProps) {
  const uiCopy = useUiString();
  return (
    <nav
      aria-label={uiCopy("Breadcrumb")}
      className='text-muted-foreground mb-6 flex items-center gap-1.5 overflow-x-auto whitespace-nowrap pb-1 text-xs font-medium'
    >
      <Link
        to='/workspaces'
        className='hover:text-primary transition-colors duration-150'
      ><UiText value={"Workspaces"} /></Link>
      <ChevronRight className='text-muted-foreground/60 h-3.5 w-3.5 shrink-0' />
      {workspaceId ? (
        <Link
          to='/workspaces/$workspaceId'
          params={{ workspaceId: String(workspaceId) }}
          className='hover:text-primary transition-colors duration-150 font-medium'
        >
          {workspaceName || (<><UiText value={"Workspace #"} />{workspaceId}</>)}
        </Link>
      ) : (
        <span><UiText value={"Workspace"} /></span>
      )}
      <ChevronRight className='text-muted-foreground/60 h-3.5 w-3.5 shrink-0' />
      <Link
        to='/workspaces/seats'
        search={{ workspaceId }}
        className='hover:text-primary transition-colors duration-150'
      ><UiText value={"Select Seat "} />{resourceCode ? `(${resourceCode})` : ''}
      </Link>
      <ChevronRight className='text-muted-foreground/60 h-3.5 w-3.5 shrink-0' />
      <span className='text-foreground font-semibold'><UiText value={"Review & Hold"} /></span>
    </nav>
  );
}
