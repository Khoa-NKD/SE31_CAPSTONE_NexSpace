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
                    <feComposite in='grain' in2='SourceAlpha' operator='in' result='surfaceGrain' />
                    <feBlend in='SourceGraphic' in2='surfaceGrain' mode='soft-light' />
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
                  <radialGradient id={`${textureId}-crater`} cx='65%' cy='75%' r='80%'>
                    <stop offset='0' stopColor='#abb4be' />
                    <stop offset='0.6' stopColor='#7e8b9c' />
                    <stop offset='1' stopColor='#5e6c80' />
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
                    <feComposite
                      in='terrain'
                      in2='SourceAlpha'
                      operator='in'
                      result='surfaceTerrain'
                    />
                    <feBlend in='SourceGraphic' in2='surfaceTerrain' mode='multiply' />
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
                  d='M6.5 8.5C7.5 5.8 10.4 5 13.1 5.8S18 8 17.1 10.8 13.4 14 10.8 13.1 5.7 11.1 6.5 8.5ZM18 15C20 12.8 24 13.1 25.5 16S25.5 22.8 22.2 23.5 17.4 22.5 16.6 19.7 16.3 16.9 18 15Z'
                  fill='#596a80'
                  opacity='0.16'
                />
                <g
                  fill={`url(#${textureId}-crater)`}
                  fillOpacity='0.55'
                  stroke='#e6e8e8'
                  strokeOpacity='0.3'
                  strokeWidth='0.3'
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
