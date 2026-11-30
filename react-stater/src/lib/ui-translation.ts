import copy from './i18n/ui-copy.json';
import aliases from './i18n/ui-aliases.json';

type UiLanguage = 'vi' | 'en';
const pairs = copy as Record<string, string>;
const reverse = new Map<string, string>();
for (const [english, vietnamese] of Object.entries(pairs)) {
  if (!reverse.has(vietnamese)) reverse.set(vietnamese, english);
}

/** Exact UI-copy lookup only. Unknown text, identifiers and user-authored content remain untouched. */
export function translateUiText(value: string, language: UiLanguage): string {
  const key = value.trim().replace(/\s+/g, ' ');
  const english =
    (aliases as Record<string, string>)[key] ??
    (Object.hasOwn(pairs, key) ? key : reverse.get(key));
  if (!english) return value;
  const translated = language === 'en' ? english : pairs[english];
  return value.replace(value.trim(), translated);
}
