import React, { useCallback, useEffect, useImperativeHandle, useRef, useState } from 'react';
import { RefreshCw, ShieldAlert, ShieldCheck } from '@/components/ui/hugeicons';
import { Spinner } from '@/components/ui/spinner';
import { useTheme } from '@/components/themes/theme-provider';
import { useLanguage } from '@/features/landing/context/language-context';
import {
  getTurnstileSiteKey,
  loadTurnstileScript,
  resetTurnstileScriptLoader,
  type TurnstileAction,
  type TurnstileStatus
} from '@/lib/turnstile';
import { cn } from '@/lib/utils';

export interface TurnstileWidgetHandle {
  reset: () => void;
}

export interface TurnstileWidgetProps {
  action: TurnstileAction;
  onTokenChange: (token: string | null) => void;
  onVerify?: (token: string) => void;
  onExpire?: () => void;
  onError?: (errorCode?: string) => void;
  onTimeout?: () => void;
  onStatusChange?: (status: TurnstileStatus) => void;
  disabled?: boolean;
  className?: string;
  size?: 'normal' | 'compact' | 'flexible';
  siteKey?: string;
  showHint?: boolean;
}

export const TurnstileWidget = React.forwardRef<TurnstileWidgetHandle, TurnstileWidgetProps>(
  function TurnstileWidget(
    {
      action,
      onTokenChange,
      onVerify,
      onExpire,
      onError,
      onTimeout,
      onStatusChange,
      disabled = false,
      className,
      size = 'flexible',
      siteKey: propSiteKey,
      showHint = false
    },
    ref
  ) {
    const { resolvedTheme } = useTheme();
    const { language, t } = useLanguage();
    const resolvedSiteKey = (propSiteKey ?? getTurnstileSiteKey()).trim();
    const widgetTheme: 'light' | 'dark' = resolvedTheme === 'dark' ? 'dark' : 'light';

    const wrapperRef = useRef<HTMLDivElement | null>(null);
    const containerRef = useRef<HTMLDivElement | null>(null);
    const widgetIdRef = useRef<string | null>(null);
    const [status, setStatus] = useState<TurnstileStatus>(
      resolvedSiteKey ? 'loading' : 'error'
    );
    const [retryEpoch, setRetryEpoch] = useState(0);
    const [isNarrowContainer, setIsNarrowContainer] = useState(false);

    useEffect(() => {
      if (size === 'compact' || typeof window === 'undefined') {
        setIsNarrowContainer(false);
        return;
      }
      const el = wrapperRef.current;
      if (!el) return;
      const updateWidth = () => {
        const width = el.getBoundingClientRect().width;
        if (width > 0) {
          setIsNarrowContainer(width < 304);
        }
      };
      updateWidth();
      if (typeof ResizeObserver === 'undefined') return;
      const observer = new ResizeObserver(updateWidth);
      observer.observe(el);
      return () => observer.disconnect();
    }, [size]);

    const effectiveSize = size === 'compact' || isNarrowContainer ? 'compact' : size;

    const callbacksRef = useRef({
      onTokenChange,
      onVerify,
      onExpire,
      onError,
      onTimeout,
      onStatusChange
    });
    callbacksRef.current = {
      onTokenChange,
      onVerify,
      onExpire,
      onError,
      onTimeout,
      onStatusChange
    };

    const updateStatus = useCallback((nextStatus: TurnstileStatus) => {
      setStatus(nextStatus);
      callbacksRef.current.onStatusChange?.(nextStatus);
    }, []);

    const removeCurrentWidget = useCallback(() => {
      if (widgetIdRef.current && typeof window !== 'undefined' && window.turnstile) {
        try {
          window.turnstile.remove(widgetIdRef.current);
        } catch {
          // Ignore cleanup errors during rapid unmounts
        }
      }
      widgetIdRef.current = null;
    }, []);

    const resetWidget = useCallback(() => {
      callbacksRef.current.onTokenChange(null);
      if (widgetIdRef.current && typeof window !== 'undefined' && window.turnstile) {
        try {
          updateStatus('loading');
          window.turnstile.reset(widgetIdRef.current);
          return;
        } catch {
          // Fall through to full re-render on reset failure
        }
      }
      resetTurnstileScriptLoader();
      setRetryEpoch((prev) => prev + 1);
    }, [updateStatus]);

    useImperativeHandle(
      ref,
      () => ({
        reset: resetWidget
      }),
      [resetWidget]
    );

    useEffect(() => {
      let cancelled = false;
      callbacksRef.current.onTokenChange(null);

      if (!resolvedSiteKey) {
        updateStatus('error');
        return;
      }

      updateStatus('loading');

      void loadTurnstileScript()
        .then((turnstile) => {
          if (cancelled || !containerRef.current) return;
          removeCurrentWidget();
          containerRef.current.innerHTML = '';

          const widgetId = turnstile.render(containerRef.current, {
            sitekey: resolvedSiteKey,
            action,
            theme: widgetTheme,
            language,
            size: effectiveSize,
            appearance: 'always',
            retry: 'auto',
            'refresh-expired': 'auto',
            callback: (token: string) => {
              if (cancelled) return;
              callbacksRef.current.onTokenChange(token);
              callbacksRef.current.onVerify?.(token);
              updateStatus('verified');
            },
            'expired-callback': () => {
              if (cancelled) return;
              callbacksRef.current.onTokenChange(null);
              callbacksRef.current.onExpire?.();
              updateStatus('expired');
            },
            'error-callback': (code?: string) => {
              if (cancelled) return;
              callbacksRef.current.onTokenChange(null);
              callbacksRef.current.onError?.(code);
              updateStatus('error');
            },
            'timeout-callback': () => {
              if (cancelled) return;
              callbacksRef.current.onTokenChange(null);
              callbacksRef.current.onTimeout?.();
              updateStatus('timeout');
            }
          });
          widgetIdRef.current = widgetId;
          // Managed widget stays interactive until user/automatic verification emits a token.
          setStatus((current) => (current === 'loading' ? 'idle' : current));
        })
        .catch(() => {
          if (cancelled) return;
          callbacksRef.current.onTokenChange(null);
          callbacksRef.current.onError?.('SCRIPT_LOAD_FAILED');
          updateStatus('error');
        });

      return () => {
        cancelled = true;
        removeCurrentWidget();
        callbacksRef.current.onTokenChange(null);
      };
    }, [action, resolvedSiteKey, widgetTheme, language, effectiveSize, retryEpoch, removeCurrentWidget, updateStatus]);

    const handleRetryClick = () => {
      if (disabled) return;
      resetWidget();
    };

    const showIssueBanner = status === 'expired' || status === 'error' || status === 'timeout';
    const issueMessage = !resolvedSiteKey
      ? t('turnstile.missingSiteKey')
      : status === 'expired'
        ? t('turnstile.expired')
        : status === 'timeout'
          ? t('turnstile.timeout')
          : t('turnstile.error');

    return (
      <div
        role='region'
        aria-label={t('turnstile.regionLabel')}
        aria-busy={status === 'loading'}
        className={cn('w-full max-w-full space-y-2 overflow-hidden', className)}
      >
        <div
          ref={wrapperRef}
          className={cn(
            'relative flex min-h-[65px] w-full max-w-full items-center justify-center overflow-hidden rounded-lg border border-border/70 bg-muted/20 px-1 sm:px-2 py-1.5 transition-colors',
            disabled && 'pointer-events-none opacity-60'
          )}
        >
          {status === 'loading' && (
            <div
              className='flex items-center gap-2 text-xs text-muted-foreground py-2'
              aria-live='polite'
            >
              <Spinner className='size-4' />
              <span>{t('turnstile.loading')}</span>
            </div>
          )}

          <div
            ref={containerRef}
            className={cn(
              'flex w-full max-w-full items-center justify-center overflow-hidden [&>div]:max-w-full [&_iframe]:max-w-full',
              status === 'loading' && 'sr-only'
            )}
          />
        </div>

        {status === 'verified' && (
          <div
            className='flex items-center gap-1.5 text-xs font-medium text-emerald-600 dark:text-emerald-400'
            aria-live='polite'
          >
            <ShieldCheck className='size-3.5 shrink-0' />
            <span>{t('turnstile.verified')}</span>
          </div>
        )}

        {showIssueBanner && (
          <div
            role='alert'
            className='flex flex-wrap items-center justify-between gap-2 rounded-lg border border-amber-500/30 bg-amber-500/10 px-3 py-2 text-xs text-amber-800 dark:text-amber-200'
          >
            <div className='flex items-center gap-1.5 min-w-0'>
              <ShieldAlert className='size-3.5 shrink-0 text-amber-600 dark:text-amber-400' />
              <span className='break-words'>{issueMessage}</span>
            </div>
            {resolvedSiteKey && (
              <button
                type='button'
                disabled={disabled}
                onClick={handleRetryClick}
                className='inline-flex items-center gap-1 font-semibold text-indigo-600 hover:underline dark:text-indigo-400 cursor-pointer disabled:opacity-50'
              >
                <RefreshCw className='size-3' />
                <span>{t('turnstile.retry')}</span>
              </button>
            )}
          </div>
        )}

        {showHint && status !== 'verified' && !showIssueBanner && resolvedSiteKey && (
          <p className='text-[11px] text-muted-foreground'>{t('turnstile.requiredHint')}</p>
        )}
      </div>
    );
  }
);

export default TurnstileWidget;
