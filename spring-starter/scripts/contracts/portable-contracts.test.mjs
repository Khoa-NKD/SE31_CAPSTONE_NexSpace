import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs/promises';
import os from 'node:os';
import path from 'node:path';
import { backupContracts, restoreContracts } from './portable-contracts.mjs';

test('transfer preserves hashes, dry-run writes nothing and retries do not overwrite artifacts', async () => {
  const root = await fs.mkdtemp(path.join(os.tmpdir(), 'nexspace-contract-transfer-'));
  const source = path.join(root, 'source'), target = path.join(root, 'target'), backup = path.join(root, 'backup');
  await fs.mkdir(source); await fs.mkdir(target);
  const name = '11111111-1111-1111-1111-111111111111.pdf', bytes = Buffer.from('%PDF-immutable agreement');
  await fs.writeFile(path.join(source, name), bytes);
  assert.deepEqual(await backupContracts(source, backup), { files: 1 });
  assert.equal((await restoreContracts(backup, target)).dryRun, true);
  assert.equal((await fs.readdir(target)).length, 0);
  assert.equal((await restoreContracts(backup, target, true)).restored, 1);
  assert.deepEqual(await fs.readFile(path.join(target, name)), bytes);
  assert.equal((await restoreContracts(backup, target, true)).restored, 0);
  await fs.writeFile(path.join(target, name), '%PDF-different');
  await assert.rejects(restoreContracts(backup, target, true), /not be overwritten/);
  await fs.writeFile(path.join(backup, name), '%PDF-tampered');
  await assert.rejects(restoreContracts(backup, target, true), /integrity/);
});

test('restore rejects traversal in manifest before writing any files', async () => {
  const root = await fs.mkdtemp(path.join(os.tmpdir(), 'nexspace-contract-transfer-'));
  const source = path.join(root, 'source'), target = path.join(root, 'target');
  await fs.mkdir(source); await fs.mkdir(target);
  await fs.writeFile(path.join(source, 'manifest.json'), JSON.stringify({ version: 1, files: [{ name: '../escaped.pdf', sha256: 'a'.repeat(64), size: 1 }] }));
  await assert.rejects(restoreContracts(source, target, true), /Invalid manifest/);
  assert.deepEqual(await fs.readdir(target), []);
});
