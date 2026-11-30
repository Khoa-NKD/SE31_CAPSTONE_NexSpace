import fs from 'node:fs';
import path from 'node:path';
import ts from 'typescript';

const destination = path.resolve(process.argv[2] ?? '../../../artifacts/i18n');
const vietnamese = (value) => /[À-ỹĐđ]/u.test(value);
const literal = (node) => node && (ts.isStringLiteral(node) || ts.isNoSubstitutionTemplateLiteral(node)) ? node.text : null;
const translations = {};
const entries = new Map();
const clean = (value) => value.replace(/\s+/g, ' ').trim();
const invariant = /^(?:Nex|Space|NexSpace|English|Tiếng Việt|Email|OTP|PDF|VAT|API|CSS|HTML|JSON|CSV|SVG|PNG|JPG|JPEG|GLB|ZIP|UUID|URL|ID|IP|Wi-Fi|WiFi|PayOS|PayOS QR|Cloudinary|Google|GitHub|Facebook|Zalo|VND|USD|VNĐ|₫|km|cm|mm|m²|px|GB|MB|KB|AM|PM|AP-Southeast-1 \(HCM\))$/i;

function addPair(en, vi) {
  if (en && vi && !vietnamese(en) && vietnamese(vi)) translations[clean(en)] = clean(vi);
}
function collect(node, file) {
  if (ts.isObjectLiteralExpression(node)) {
    const properties = Object.fromEntries(node.properties.filter(ts.isPropertyAssignment).map((item) => [literal(item.name) ?? item.name.getText(), item.initializer]));
    if (properties.en && properties.vi) {
      if (ts.isObjectLiteralExpression(properties.en) && ts.isObjectLiteralExpression(properties.vi)) {
        const en = Object.fromEntries(properties.en.properties.filter(ts.isPropertyAssignment).map((item) => [literal(item.name) ?? item.name.getText(), literal(item.initializer)]));
        for (const item of properties.vi.properties.filter(ts.isPropertyAssignment)) addPair(en[literal(item.name) ?? item.name.getText()], literal(item.initializer));
      } else addPair(literal(properties.en), literal(properties.vi));
    }
    for (const item of node.properties.filter(ts.isPropertyAssignment)) addPair(literal(item.name), literal(item.initializer));
  }
  if (ts.isCallExpression(node) && node.arguments.length >= 2) {
    const a = literal(node.arguments[0]), b = literal(node.arguments[1]);
    addPair(a, b); addPair(b, a);
  }
  if (ts.isConditionalExpression(node)) {
    const a = literal(node.whenTrue), b = literal(node.whenFalse);
    addPair(a, b); addPair(b, a);
  }
  let text, kind;
  if (ts.isJsxText(node)) { text = node.getText(); kind = 'text'; }
  if (ts.isJsxExpression(node) && literal(node.expression)) { text = literal(node.expression); kind = 'expression'; }
  if (ts.isJsxAttribute(node) && ['placeholder', 'title', 'aria-label', 'alt'].includes(node.name.getText()) && node.initializer) {
    text = literal(node.initializer); kind = 'attribute';
  }
  if (ts.isPropertyAssignment(node) && /^(?:title|label|description|placeholder|emptyMessage|loadingText|errorMessage|successMessage|heading|subtitle|tooltip|confirmText|cancelText|header)$/.test(literal(node.name) ?? node.name.getText())) {
    text = literal(node.initializer); kind = 'property';
  }
  if (ts.isCallExpression(node) && /^toast\.(?:success|error|info|warning|loading|message)$/.test(node.expression.getText())) {
    text = literal(node.arguments[0]); kind = 'toast';
  }
  if (text) {
    text = clean(text).replaceAll('&amp;', '&').replaceAll('&gt;', '>').replaceAll('&lt;', '<').replaceAll('&quot;', '"').replaceAll('&#39;', "'");
    if (/[a-zA-ZÀ-ỹ]{3}/u.test(text) && !invariant.test(text) && !/^(?:https?:|[\w.+-]+@)|^#[0-9a-f]{3,8}$/i.test(text) && text.length < 6000) {
      const existing = entries.get(text);
      if (!existing) entries.set(text, { text, kind, file });
    }
  }
  ts.forEachChild(node, (child) => collect(child, file));
}
function walk(directory) {
  for (const entry of fs.readdirSync(directory, { withFileTypes: true })) {
    const file = path.join(directory, entry.name);
    if (entry.isDirectory()) walk(file);
    else if (/\.tsx?$/.test(file)) collect(ts.createSourceFile(file, fs.readFileSync(file, 'utf8'), ts.ScriptTarget.Latest, true, file.endsWith('x') ? ts.ScriptKind.TSX : ts.ScriptKind.TS), file);
  }
}
walk('src');
const reverse = new Set(Object.values(translations));
const missing = [...entries.values()].filter(({ text }) => !translations[text] && !reverse.has(text));
fs.mkdirSync(destination, { recursive: true });
fs.writeFileSync(path.join(destination, 'derived.json'), JSON.stringify(translations, null, 2));
fs.writeFileSync(path.join(destination, 'inventory.json'), JSON.stringify([...entries.values()], null, 2));
for (let part = 0; part < 2; part++) fs.writeFileSync(path.join(destination, `missing-${part + 1}.json`), JSON.stringify(missing.filter((_, index) => index % 2 === part), null, 2));
console.log(JSON.stringify({ visibleCopy: entries.size, reusablePairs: Object.keys(translations).length, missing: missing.length }));
