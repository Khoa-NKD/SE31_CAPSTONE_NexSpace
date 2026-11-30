
import { UiText, useUiString } from '@/components/ui/ui-text';
import * as React from 'react';
import { Icons } from '@/components/icons';
import { Button } from '@/components/ui/button';
import { useInfobar, type InfobarContent } from '@/components/ui/infobar';
import { cn } from '@/lib/utils';

interface InfoButtonProps extends Omit<React.ComponentProps<typeof Button>, 'content'> {
  content: InfobarContent;
  variant?: 'default' | 'ghost' | 'outline' | 'secondary' | 'destructive' | 'link';
  size?: 'default' | 'sm' | 'lg' | 'icon';
}

export function InfoButton({
  content,
  className,
  variant = 'ghost',
  size = 'icon',
  ...props
}: InfoButtonProps) {
  const uiCopy = useUiString();
  const { setContent, setOpen } = useInfobar();

  // Set content on mount so the infobar has it ready, but don't force it open
  const initializedRef = React.useRef(false);

  React.useEffect(() => {
    if (!initializedRef.current) {
      initializedRef.current = true;
      setContent(content);
    }
  }, [content, setContent]);

  const handleClick: React.ComponentProps<typeof Button>['onClick'] = (e) => {
    setContent(content);
    setOpen(true);
    props.onClick?.(e);
  };

  return (
    <Button
      variant={variant}
      size={size}
      className={cn('shrink-0', className)}
      onClick={handleClick}
      aria-label={uiCopy("Show information")}
      {...props}
    >
      <Icons.info className='h-4 w-4' />
      <span className='sr-only'><UiText value={"Show information"} /></span>
    </Button>
  );
}
