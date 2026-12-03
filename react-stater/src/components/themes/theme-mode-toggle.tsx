import { useUiString } from '@/components/ui/ui-text';
import { useUiLanguage } from '@/features/landing/context/language-context';
import { useTheme } from '@/components/themes/theme-provider';
import * as React from 'react';

import { Tooltip, TooltipContent, TooltipTrigger } from '@/components/ui/tooltip';
import { cn } from '@/lib/utils';
import './theme-mode-toggle.css';

export interface ThemeModeToggleProps {
  className?: string;
  compact?: boolean;
}

const subscribeToMount = () => () => {};

export function ThemeModeToggle({ className, compact = false }: ThemeModeToggleProps = {}) {
  const uiCopy = useUiString();
  const language = useUiLanguage();
  const textureId = React.useId().replace(/:/g, '');
  const { setTheme, resolvedTheme } = useTheme();
  const mounted = React.useSyncExternalStore(
    subscribeToMount,
    () => true,
    () => false
  );

  const handleThemeToggle = React.useCallback(
    (e?: React.MouseEvent) => {
      const newMode = resolvedTheme === 'dark' ? 'light' : 'dark';
      const root = document.documentElement;

      if (
        !document.startViewTransition ||
        window.matchMedia('(prefers-reduced-motion: reduce)').matches
      ) {
        setTheme(newMode);
        return;
      }

      // Set coordinates from the click event for ripple transition
      if (e) {
        root.style.setProperty('--x', `${e.clientX}px`);
        root.style.setProperty('--y', `${e.clientY}px`);
      }

      document.startViewTransition(() => {
        setTheme(newMode);
      });
    },
    [resolvedTheme, setTheme]
  );

  const isDark = mounted && resolvedTheme === 'dark';

  return (
    <Tooltip>
      <TooltipTrigger asChild>
        <button
          type='button'
          role='switch'
          aria-checked={isDark}
          aria-label={uiCopy('Toggle theme mode')}
          data-mode={isDark ? 'dark' : 'light'}
          data-mounted={mounted}
          className={cn('ns-theme-switch', compact && 'ns-theme-switch--compact', className)}
          onClick={handleThemeToggle}
        >
          <span className='ns-theme-switch__scene' aria-hidden='true'>
            <span className='ns-theme-switch__halo' />
            <svg
              className='ns-theme-switch__clouds'
              viewBox='0 0 100 50'
              preserveAspectRatio='none'
            >
              <path
                d='M30 50a11 11 0 0 1 19-8 10 10 0 0 1 18-6 13 13 0 0 1 22-9 15 15 0 0 1 20-7v30Z'
                fill='#c2d6e7'
              />
              <path
                d='M25 52a10 10 0 0 1 18-6 12 12 0 0 1 22-6 10 10 0 0 1 16-5 13 13 0 0 1 22-8v25Z'
                fill='#eef3f8'
              />
            </svg>
            <svg className='ns-theme-switch__stars' viewBox='0 0 100 50' preserveAspectRatio='none'>
              <path
                d='m24 10 1 3 3 1-3 1-1 3-1-3-3-1 3-1Zm19 12 .8 2.5 2.5.8-2.5.8-.8 2.5-.8-2.5-2.5-.8Z'
                fill='currentColor'
              />
              <g fill='currentColor'>
                <circle cx='13' cy='29' r='0.9' />
                <circle cx='36' cy='8' r='0.7' />
                <circle cx='32' cy='36' r='0.8' />
                <circle cx='51' cy='12' r='0.6' />
                <circle cx='15' cy='16' r='0.6' />
                <circle cx='47' cy='39' r='0.6' />
              </g>
            </svg>
            <span className='ns-theme-switch__orb'>
              <svg className='ns-theme-switch__sun' viewBox='0 0 32 32'>
                <defs>
                  <radialGradient id={`${textureId}-sun`} cx='36%' cy='30%' r='72%'>
                    <stop offset='0' stopColor='#fff3c1' />
                    <stop offset='0.55' stopColor='#f7cd69' />
                    <stop offset='1' stopColor='#d49c40' />
                  </radialGradient>
                  <filter id={`${textureId}-sun-grain`} x='0' y='0' width='100%' height='100%'>
                    <feTurbulence
                      type='fractalNoise'
                      baseFrequency='0.55'
                      numOctaves='2'
                      seed='11'
                      result='grain'
                    />
                    <feBlend in='SourceGraphic' in2='grain' mode='soft-light' />
                  </filter>
                </defs>
                <circle cx='16' cy='16' r='16' fill={`url(#${textureId}-sun)`} />
                <circle
                  cx='16'
                  cy='16'
                  r='16'
                  fill={`url(#${textureId}-sun)`}
                  filter={`url(#${textureId}-sun-grain)`}
                  opacity='0.2'
                />
              </svg>
              <svg className='ns-theme-switch__craters' viewBox='0 0 32 32'>
                <defs>
                  <radialGradient id={`${textureId}-moon`} cx='32%' cy='28%' r='78%'>
                    <stop offset='0' stopColor='#f1f1e8' />
                    <stop offset='0.55' stopColor='#c5cad0' />
                    <stop offset='0.85' stopColor='#8d97a6' />
                    <stop offset='1' stopColor='#677489' />
                  </radialGradient>
                  <filter id={`${textureId}-moon-grain`} x='0' y='0' width='100%' height='100%'>
                    <feTurbulence
                      type='fractalNoise'
                      baseFrequency='0.18'
                      numOctaves='3'
                      seed='7'
                      result='grain'
                    />
                    <feColorMatrix in='grain' type='saturate' values='0' result='terrain' />
                    <feBlend in='SourceGraphic' in2='terrain' mode='multiply' />
                  </filter>
                </defs>
                <circle cx='16' cy='16' r='16' fill={`url(#${textureId}-moon)`} />
                <circle
                  cx='16'
                  cy='16'
                  r='16'
                  fill={`url(#${textureId}-moon)`}
                  filter={`url(#${textureId}-moon-grain)`}
                  opacity='0.32'
                />
                <path
                  d='M7 7 12 5 17 7 18 11 14 14 9 13 6 10Zm11 7 6-2 4 4-2 6-5 3-5-4Z'
                  fill='#596a80'
                  opacity='0.22'
                />
                <g
                  fill='#718097'
                  fillOpacity='0.32'
                  stroke='#e6e8e8'
                  strokeOpacity='0.4'
                  strokeWidth='0.45'
                >
                  <circle cx='9' cy='20' r='2.3' />
                  <circle cx='17' cy='26' r='1.5' />
                  <circle cx='24' cy='9' r='1.5' />
                  <circle cx='13' cy='11' r='1.2' />
                  <circle cx='5' cy='13' r='0.9' />
                  <circle cx='23' cy='23' r='0.8' />
                </g>
              </svg>
            </span>
          </span>
        </button>
      </TooltipTrigger>
      <TooltipContent side='bottom' className='text-xs font-medium'>
        {language === 'vi'
          ? isDark
            ? 'Chuyển sang chế độ sáng'
            : 'Chuyển sang chế độ tối'
          : isDark
            ? 'Switch to light mode'
            : 'Switch to dark mode'}
      </TooltipContent>
    </Tooltip>
  );
}
