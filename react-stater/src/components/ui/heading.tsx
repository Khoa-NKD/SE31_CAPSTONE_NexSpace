import { InfoButton } from '@/components/ui/info-button';
import type { InfobarContent } from '@/components/ui/infobar';

interface HeadingProps {
  title: string;
  description: string;
  infoContent?: InfobarContent;
}

export function Heading({ title, description, infoContent }: HeadingProps) {
  return (
    <div className='min-w-0'>
      <div className='flex flex-wrap items-center gap-2'>
        <h1 className='text-2xl sm:text-3xl font-bold tracking-tight break-words'>{title}</h1>
        {infoContent && (
          <div className='pt-0.5 shrink-0'>
            <InfoButton content={infoContent} />
          </div>
        )}
      </div>
      <p className='text-muted-foreground text-sm break-words'>{description}</p>
    </div>
  );
}
