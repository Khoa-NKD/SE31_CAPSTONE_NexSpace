import React from 'react';
import { Heart } from '@/components/ui/hugeicons';
import { Button } from '@/components/ui/button';
import { cn } from '@/lib/utils';
import { useLanguage } from '@/features/landing/context/language-context';
import { useWorkspaceFavoriteControl } from '../api/mutations';

export interface FavoriteHeartButtonProps {
  workspaceId: string | number;
  variant?: 'icon' | 'pill';
  size?: 'sm' | 'md';
  className?: string;
  onRemoved?: () => void;
}

export function FavoriteHeartButton({
  workspaceId,
  variant = 'icon',
  size = 'sm',
  className,
  onRemoved
}: FavoriteHeartButtonProps) {
  const { language } = useLanguage();
  const isVi = language === 'vi';
  const { isFavorited, isPending, isDisabled, lifecycleState, toggleFavorite } =
    useWorkspaceFavoriteControl(workspaceId, { onRemoved });

  const label = isFavorited
    ? isVi
      ? 'Bỏ lưu khỏi danh sách yêu thích'
      : 'Remove from favorite workspaces'
    : isVi
      ? 'Lưu vào danh sách yêu thích'
      : 'Save workspace to favorites';

  const handleClick = (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    e.stopPropagation();
    void toggleFavorite();
  };

  if (variant === 'pill') {
    return (
      <Button
        type='button'
        variant='outline'
        size='sm'
        onClick={handleClick}
        disabled={isDisabled}
        aria-pressed={isFavorited}
        aria-busy={isPending}
        aria-label={label}
        data-favorite-state={lifecycleState}
        className={cn(
          'h-9 gap-1.5 rounded-xl px-3 text-xs font-semibold shadow-2xs cursor-pointer transition-colors',
          isFavorited
            ? 'border-rose-500/40 bg-rose-500/10 text-rose-600 dark:text-rose-400 hover:bg-rose-500/15'
            : '',
          className
        )}
      >
        <Heart
          className={cn(
            'size-3.5 transition-transform',
            isFavorited ? 'text-rose-500 fill-rose-500 scale-110' : 'text-muted-foreground',
            isPending && 'animate-pulse'
          )}
        />
        <span>{isFavorited ? (isVi ? 'Đã lưu' : 'Saved') : isVi ? 'Lưu' : 'Save'}</span>
      </Button>
    );
  }

  return (
    <button
      type='button'
      onClick={handleClick}
      disabled={isDisabled}
      aria-pressed={isFavorited}
      aria-busy={isPending}
      aria-label={label}
      title={label}
      data-favorite-state={lifecycleState}
      className={cn(
        'flex items-center justify-center rounded-full shadow-xs backdrop-blur-md transition-all duration-200 cursor-pointer disabled:opacity-60 disabled:cursor-not-allowed focus-visible:ring-2 focus-visible:ring-primary focus-visible:outline-none',
        size === 'md' ? 'h-8 w-8' : 'h-7 w-7',
        isFavorited
          ? 'bg-rose-500 text-white hover:bg-rose-600'
          : 'bg-background/80 text-foreground hover:bg-background hover:text-rose-500 hover:scale-110 active:scale-95',
        className
      )}
    >
      <Heart
        className={cn(
          size === 'md' ? 'h-4 w-4' : 'h-3.5 w-3.5',
          isFavorited && 'fill-current',
          isPending && 'animate-pulse'
        )}
      />
    </button>
  );
}
