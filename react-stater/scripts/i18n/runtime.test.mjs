import fs from 'node:fs';
import path from 'node:path';
import { createRequire } from 'node:module';
import { test } from 'node:test';
import assert from 'node:assert/strict';
import ts from 'typescript';

const packageRequire = createRequire(path.resolve('package.json'));
const React = packageRequire('react');
const { renderToStaticMarkup } = packageRequire('react-dom/server');
const modules = new Map();
function load(filename) {
  let file = path.resolve(filename);
  if (!path.extname(file)) file = ['.ts', '.tsx', '.json'].map((extension) => file + extension).find(fs.existsSync);
  if (!file || !file.startsWith(path.resolve('src') + path.sep)) throw new Error('Only repository UI modules may be loaded.');
  if (file.endsWith('.json')) return JSON.parse(fs.readFileSync(file, 'utf8'));
  if (modules.has(file)) return modules.get(file).exports;
  const module = { exports: {} };
  modules.set(file, module);
  const compiled = ts.transpileModule(fs.readFileSync(file, 'utf8'), { compilerOptions: { module: ts.ModuleKind.CommonJS, target: ts.ScriptTarget.ES2022, jsx: ts.JsxEmit.ReactJSX, esModuleInterop: true } }).outputText;
  const scoped = (specifier) => specifier.startsWith('@/') ? load(path.join('src', specifier.slice(2))) : specifier.startsWith('.') ? load(path.resolve(path.dirname(file), specifier)) : packageRequire(specifier);
  new Function('require', 'module', 'exports', compiled)(scoped, module, module.exports);
  return module.exports;
}
const { translateUiText } = load('src/lib/ui-translation.ts');
const { UiText } = load('src/components/ui/ui-text.tsx');
const { LanguageProvider } = load('src/features/landing/context/language-context.tsx');
function render(value, language) {
  const previous = Object.getOwnPropertyDescriptor(globalThis, 'window');
  const previousStorage = Object.getOwnPropertyDescriptor(globalThis, 'localStorage');
  Object.defineProperty(globalThis, 'window', { configurable: true, value: { localStorage: { getItem: () => language } } });
  Object.defineProperty(globalThis, 'localStorage', { configurable: true, value: globalThis.window.localStorage });
  try { return renderToStaticMarkup(React.createElement(LanguageProvider, null, value)); }
  finally {
    if (previous) Object.defineProperty(globalThis, 'window', previous); else delete globalThis.window;
    if (previousStorage) Object.defineProperty(globalThis, 'localStorage', previousStorage); else delete globalThis.localStorage;
  }
}

test('copy changes both ways, preserves spacing and leaves unrecognized names/data unchanged', () => {
  assert.equal(translateUiText(' Save ', 'vi'), ' Lưu ');
  assert.equal(translateUiText('Lưu', 'en'), 'Save');
  assert.equal(translateUiText('FPT305', 'vi'), 'FPT305');
  assert.equal(translateUiText('01/12/2026 08:30', 'en'), '01/12/2026 08:30');
  assert.equal(render(React.createElement('span', null, React.createElement(UiText, { value: 'Save' })), 'vi'), '<span>Lưu</span>');
  assert.equal(render(React.createElement('span', null, React.createElement(UiText, { value: 'Lưu' })), 'en'), '<span>Save</span>');
});

test('toast localization preserves IDs, callbacks and Sonner state while following the active language', () => {
  const { toast } = load('src/lib/toast.ts');
  const onClick = () => {};
  const id = toast.success('Save', { id: 'bilingual-verification', description: 'Cancel', duration: 1234, action: { label: 'Save', onClick } });
  assert.equal(id, 'bilingual-verification');
  const item = toast.getHistory().findLast((entry) => entry.id === id);
  assert.equal(item.duration, 1234);
  assert.equal(item.action.onClick, onClick);
  assert.equal(render(item.title, 'vi'), 'Lưu');
  assert.equal(render(item.title, 'en'), 'Save');
  assert.equal(render(item.description, 'vi'), 'Hủy');
  toast.dismiss(id);
});
