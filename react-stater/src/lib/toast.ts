import { createElement, isValidElement, type ReactNode } from 'react';
import { toast as sonnerToast } from 'sonner';
import { UiText } from '@/components/ui/ui-text';

function localized(value: unknown): unknown {
  if (typeof value === 'string') return createElement(UiText, { value });
  if (typeof value === 'function')
    return function (this: unknown, ...args: unknown[]) {
      const result = Reflect.apply(value, this, args);
      return result instanceof Promise ? result.then(localized) : localized(result);
    };
  if (
    value &&
    typeof value === 'object' &&
    !isValidElement(value) &&
    Object.hasOwn(value, 'message')
  ) {
    const item = value as Record<string, unknown>;
    return { ...item, message: localized(item.message), description: localized(item.description) };
  }
  return value;
}

function options(value: unknown) {
  if (!value || typeof value !== 'object') return value;
  const result = { ...value } as Record<string, unknown>;
  for (const key of ['description', 'loading', 'success', 'error']) {
    if (key in result) result[key] = localized(result[key]);
  }
  for (const key of ['action', 'cancel']) {
    const button = result[key];
    if (
      button &&
      typeof button === 'object' &&
      !isValidElement(button) &&
      Object.hasOwn(button, 'label')
    ) {
      result[key] = { ...button, label: localized((button as { label: ReactNode }).label) };
    }
  }
  return result;
}

const translatedMethods = new Set(['success', 'error', 'info', 'warning', 'loading', 'message']);
const methods = new Map<PropertyKey, unknown>();

/** Only presentation nodes change; Sonner retains IDs, queue, promise return values, callbacks and timers. */
export const toast: typeof sonnerToast = new Proxy(sonnerToast, {
  apply(target, receiver, args) {
    return Reflect.apply(target, receiver, [localized(args[0]), options(args[1])]);
  },
  get(target, property, receiver) {
    if (methods.has(property)) return methods.get(property);
    const method = Reflect.get(target, property, receiver);
    if (
      typeof property !== 'string' ||
      typeof method !== 'function' ||
      (!translatedMethods.has(property) && property !== 'promise')
    )
      return method;
    const wrapped = (...args: unknown[]) =>
      Reflect.apply(
        method,
        target,
        property === 'promise'
          ? [args[0], options(args[1])]
          : [localized(args[0]), options(args[1])]
      );
    methods.set(property, wrapped);
    return wrapped;
  }
});
