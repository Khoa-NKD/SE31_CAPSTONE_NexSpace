
import { UiText } from '@/components/ui/ui-text';
import { LoadingPlaceholder } from '@/components/ui/loading-placeholder';
import React from 'react';
import { Heading } from '../ui/heading';
import type { InfobarContent } from '@/components/ui/infobar';

function PageSkeleton() {
  return (
    <LoadingPlaceholder className='flex flex-1 flex-col min-w-0 w-full gap-4 p-4 md:px-6'>
      <div className='flex items-center justify-between'>
        <div className='min-w-0 flex-1'>
          <div className='bg-muted mb-2 h-8 w-48 max-w-full rounded' />
          <div className='bg-muted h-4 w-full max-w-96 rounded' />
        </div>
      </div>
      <div className='bg-muted mt-6 h-40 w-full rounded-lg' />
      <div className='bg-muted h-40 w-full rounded-lg' />
    </LoadingPlaceholder>
  );
}

export default function PageContainer({
  children,
  isLoading = false,
  access = true,
  accessFallback,
  pageTitle,
  pageDescription,
  infoContent,
  pageHeaderAction
}: {
  children: React.ReactNode;
  isLoading?: boolean;
  access?: boolean;
  accessFallback?: React.ReactNode;
  pageTitle?: string;
  pageDescription?: string;
  infoContent?: InfobarContent;
  pageHeaderAction?: React.ReactNode;
}) {
  if (!access) {
    return (
      <div className='flex flex-1 items-center justify-center min-w-0 w-full p-4 md:px-6'>
        {accessFallback ?? (
          <div className='text-muted-foreground text-center text-lg'><UiText value={"You do not have access to this page."} /></div>
        )}
      </div>
    );
  }

  const content = isLoading ? <PageSkeleton /> : children;

  const hasHeader = pageTitle || pageHeaderAction;

  return (
    <div className='flex flex-1 flex-col min-w-0 w-full p-4 md:px-6'>
      {hasHeader && (
        <div className='mb-4 flex flex-col gap-3 sm:flex-row sm:items-start sm:justify-between sm:gap-4'>
          <Heading
            title={pageTitle ?? ''}
            description={pageDescription ?? ''}
            infoContent={infoContent}
          />
          {pageHeaderAction && <div className='flex flex-wrap items-center gap-2 sm:shrink-0'>{pageHeaderAction}</div>}
        </div>
      )}
      {content}
    </div>
  );
}
