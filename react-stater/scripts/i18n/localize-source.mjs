import fs from 'node:fs';
import path from 'node:path';
import ts from 'typescript';

const apply = process.argv.includes('--write');
const ignored = new Set(['src/components/ui/ui-text.tsx', 'src/features/landing/context/language-context.tsx']);
const invariant = /^(?:Nex|Space|NexSpace|English|Tiếng Việt|Email|OTP|PDF|VAT|API|CSS|HTML|JSON|CSV|SVG|PNG|JPG|JPEG|GLB|ZIP|UUID|URL|ID|IP|Wi-Fi|WiFi|PayOS|PayOS QR|Cloudinary|Google|GitHub|Facebook|Zalo|VND|USD|VNĐ|AM|PM|AP-Southeast-1 \(HCM\))$/i;
const useful = (text) => /[a-zA-ZÀ-ỹ]{3}/u.test(text) && !invariant.test(text.trim()) && !/^(?:https?:|[\w.+-]+@)/i.test(text.trim());
const decode = (value) => value.replace(/&#(x[\da-f]+|\d+);/gi, (_, code) => String.fromCodePoint(code[0].toLowerCase() === 'x' ? parseInt(code.slice(1), 16) : Number(code)))
  .replaceAll('&amp;', '&').replaceAll('&lt;', '<').replaceAll('&gt;', '>').replaceAll('&quot;', '"').replaceAll('&apos;', "'").replaceAll('&#39;', "'");

// Match JSX's own line/indentation cleanup, preserving deliberate spaces around inline children.
function jsxText(raw) {
  const lines = raw.split(/\r\n|\n|\r/);
  let last = 0;
  for (let i = 0; i < lines.length; i++) if (/[^ \t]/.test(lines[i])) last = i;
  return decode(lines.map((line, index) => {
    let text = line.replace(/\t/g, ' ');
    if (index !== 0) text = text.replace(/^ +/, '');
    if (index !== lines.length - 1) text = text.replace(/ +$/, '');
    return text && index !== last ? `${text} ` : text;
  }).join(''));
}
function componentOwner(node) {
  for (let item = node.parent; item; item = item.parent) {
    if (!ts.isFunctionLike(item) || !item.body) continue;
    const direct = item.name?.getText();
    if (direct && /^[A-Z]/.test(direct)) return item;
    let parent = item.parent;
    while (parent && (ts.isCallExpression(parent) || ts.isParenthesizedExpression(parent))) parent = parent.parent;
    if (parent && ts.isVariableDeclaration(parent) && /^[A-Z]/.test(parent.name.getText())) return item;
  }
}
function translateFile(file) {
  const normalized = file.replaceAll('\\', '/');
  if (ignored.has(normalized)) return;
  const source = fs.readFileSync(file, 'utf8');
  const ast = ts.createSourceFile(file, source, ts.ScriptTarget.Latest, true, ts.ScriptKind.TSX);
  const edits = [];
  const owners = new Set();
  let textImport = false, hookImport = false;
  function visit(node) {
    if (ts.isJsxElement(node) || ts.isJsxSelfClosingElement(node)) {
      const tag = (ts.isJsxElement(node) ? node.openingElement : node).tagName.getText(ast);
      if (['UiText', 'script', 'style', 'code', 'pre', 'title'].includes(tag)) return;
      if (tag === 'option' && ts.isJsxElement(node) && !node.openingElement.attributes.properties.some((prop) => ts.isJsxAttribute(prop) && prop.name.getText(ast) === 'value')) {
        if (node.children.length === 1 && ts.isJsxText(node.children[0])) {
          // Localize the label while keeping the exact original submitted value.
          edits.push({ start: node.openingElement.attributes.end, end: node.openingElement.attributes.end, text: ` value=${JSON.stringify(jsxText(node.children[0].getText(ast)))}` });
        } else return;
      }
    }
    if (ts.isJsxText(node)) {
      const text = jsxText(node.getText(ast));
      if (useful(text)) {
        edits.push({ start: node.pos, end: node.end, text: `<UiText value={${JSON.stringify(text)}} />` });
        textImport = true;
      }
    } else if (ts.isJsxExpression(node) && (ts.isJsxElement(node.parent) || ts.isJsxFragment(node.parent))
      && node.expression && (ts.isStringLiteral(node.expression) || ts.isNoSubstitutionTemplateLiteral(node.expression)) && useful(node.expression.text)) {
      edits.push({ start: node.getStart(ast), end: node.end, text: `<UiText value={${JSON.stringify(node.expression.text)}} />` });
      textImport = true;
      return;
    } else if (ts.isJsxAttribute(node) && ['placeholder', 'title', 'aria-label', 'alt'].includes(node.name.getText(ast)) && node.initializer && ts.isStringLiteral(node.initializer) && useful(node.initializer.text)) {
      const owner = componentOwner(node);
      if (owner) {
        owners.add(owner); hookImport = true;
        edits.push({ start: node.initializer.getStart(ast), end: node.initializer.end, text: `{uiCopy(${JSON.stringify(node.initializer.text)})}` });
      }
    }
    ts.forEachChild(node, visit);
  }
  visit(ast);
  for (const owner of owners) {
    if (ts.isBlock(owner.body)) edits.push({ start: owner.body.getStart(ast) + 1, end: owner.body.getStart(ast) + 1, text: '\n  const uiCopy = useUiString();' });
    else {
      edits.push({ start: owner.body.getStart(ast), end: owner.body.getStart(ast), text: '{ const uiCopy = useUiString(); return (' });
      edits.push({ start: owner.body.end, end: owner.body.end, text: '); }' });
    }
  }
  if (!textImport && !hookImport) return;
  if (!source.includes("from '@/components/ui/ui-text'")) {
    const symbols = [textImport ? 'UiText' : '', hookImport ? 'useUiString' : ''].filter(Boolean).join(', ');
    const directives = ast.statements.filter(ts.isExpressionStatement).filter((item) => ts.isStringLiteral(item.expression));
    const after = directives.length && directives[0].pos === 0 ? directives[0].end : 0;
    edits.push({ start: after, end: after, text: `\nimport { ${symbols} } from '@/components/ui/ui-text';\n` });
  }
  let result = source;
  for (const edit of edits.sort((a, b) => b.start - a.start || b.end - a.end)) result = result.slice(0, edit.start) + edit.text + result.slice(edit.end);
  if (apply) fs.writeFileSync(file, result);
  changed.push(normalized);
}
const changed = [];
function walk(directory) {
  for (const entry of fs.readdirSync(directory, { withFileTypes: true })) {
    const file = path.join(directory, entry.name);
    if (entry.isDirectory()) walk(file);
    else if (file.endsWith('.tsx')) translateFile(file);
  }
}
walk('src');
console.log(JSON.stringify({ apply, files: changed.length }));
fs.writeFileSync(path.resolve('../../../artifacts/i18n/localized-files.json'), JSON.stringify(changed, null, 2));
