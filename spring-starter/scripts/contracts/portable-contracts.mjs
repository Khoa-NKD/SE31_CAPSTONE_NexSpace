import fs from 'node:fs/promises';
import path from 'node:path';
import crypto from 'node:crypto';
import { fileURLToPath } from 'node:url';

const filename = /^[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}\.pdf$/;
const digest = (bytes) => crypto.createHash('sha256').update(bytes).digest('hex');
async function privateDirectory(directory, create = false) {
  const absolute = path.resolve(directory);
  if (create) await fs.mkdir(absolute, { recursive: true, mode: 0o700 });
  const stat = await fs.lstat(absolute);
  if (!stat.isDirectory() || stat.isSymbolicLink()) throw new Error('Use a real private directory, not a symbolic link.');
  return absolute;
}
async function readPdf(directory, name) {
  if (!filename.test(name)) throw new Error('Invalid artifact filename.');
  const file = path.join(directory, name);
  const stat = await fs.lstat(file);
  if (!stat.isFile() || stat.isSymbolicLink() || stat.size > 64 * 1024 * 1024) throw new Error('Invalid or oversized private PDF.');
  const bytes = await fs.readFile(file);
  if (!bytes.subarray(0, 5).equals(Buffer.from('%PDF-'))) throw new Error('Artifact is not a PDF.');
  return bytes;
}

/** Export immutable bytes and their digests. The database must be backed up from the same stopped writer. */
export async function backupContracts(source, destination) {
  const root = await privateDirectory(source);
  const target = path.resolve(destination);
  await fs.mkdir(target, { mode: 0o700 }); // Refuse to merge with or overwrite an earlier backup.
  const files = [];
  for (const entry of await fs.readdir(root, { withFileTypes: true })) {
    if (!filename.test(entry.name)) continue;
    const bytes = await readPdf(root, entry.name);
    await fs.writeFile(path.join(target, entry.name), bytes, { flag: 'wx', mode: 0o600 });
    files.push({ name: entry.name, size: bytes.length, sha256: digest(bytes) });
  }
  await fs.writeFile(path.join(target, 'manifest.json'), JSON.stringify({ version: 1, files }, null, 2), { flag: 'wx', mode: 0o600 });
  return { files: files.length };
}

/** Validate the entire transfer before writes; restore only missing files and never change a stored contract. */
export async function restoreContracts(source, destination, apply = false) {
  const root = await privateDirectory(source);
  const manifestPath = path.join(root, 'manifest.json');
  const manifestStat = await fs.lstat(manifestPath);
  if (!manifestStat.isFile() || manifestStat.isSymbolicLink() || manifestStat.size > 16 * 1024 * 1024) throw new Error('Invalid manifest.');
  const manifest = JSON.parse(await fs.readFile(manifestPath, 'utf8'));
  if (manifest.version !== 1 || !Array.isArray(manifest.files)) throw new Error('Unsupported manifest.');
  const names = new Set();
  const missing = [];
  const target = await privateDirectory(destination, apply);
  for (const item of manifest.files) {
    if (!filename.test(item.name) || names.has(item.name) || !/^[a-f0-9]{64}$/.test(item.sha256)) throw new Error('Invalid manifest entry.');
    names.add(item.name);
    const bytes = await readPdf(root, item.name);
    if (bytes.length !== item.size || digest(bytes) !== item.sha256) throw new Error('Backup integrity check failed.');
    try {
      const existing = await readPdf(target, item.name);
      if (digest(existing) !== item.sha256) throw new Error('An existing artifact differs; it will not be overwritten.');
    } catch (error) {
      if (error.code !== 'ENOENT') throw error;
      missing.push(item);
    }
  }
  if (apply) {
    for (const item of missing) {
      const bytes = await readPdf(root, item.name);
      if (digest(bytes) !== item.sha256) throw new Error('Backup changed during restore.');
      await fs.writeFile(path.join(target, item.name), bytes, { flag: 'wx', mode: 0o600 });
    }
  }
  return { files: names.size, missing: missing.length, restored: apply ? missing.length : 0, dryRun: !apply };
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const [action, source, destination, flag] = process.argv.slice(2);
  if (!source || !destination || !['backup', 'restore'].includes(action) || (flag && flag !== '--apply')) {
    console.error('Usage: node portable-contracts.mjs backup SOURCE NEW_BACKUP_DIRECTORY | restore BACKUP PRIVATE_DIRECTORY [--apply]');
    process.exitCode = 1;
  } else {
    try { console.log(JSON.stringify(action === 'backup' ? await backupContracts(source, destination) : await restoreContracts(source, destination, flag === '--apply'))); }
    catch (error) { console.error(error.message); process.exitCode = 1; }
  }
}
