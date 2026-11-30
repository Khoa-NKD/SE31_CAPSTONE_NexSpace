import { useCallback, type ReactNode } from 'react';
import { useUiLanguage } from '@/features/landing/context/language-context';
import { translateUiText } from '@/lib/ui-translation';

/** A string-only renderer: no additional DOM, changes to input values, or translation of application data. */
export function UiText({ value }: { value: ReactNode }) {
  const language = useUiLanguage();
  return typeof value === 'string' ? translateUiText(value, language) : value;
}

interface UiString {
  (value: string): string;
  (value: undefined): undefined;
  (value: string | undefined): string | undefined;
}

/** Preserve string prop types while subscribing the owning component to language changes. */
export function useUiString(): UiString {
  const language = useUiLanguage();
  return useCallback(
    (value: string | undefined) =>
      value === undefined ? undefined : translateUiText(value, language),
    [language]
  ) as UiString;
}
