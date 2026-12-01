import { createHash } from 'node:crypto';
import { mkdir, writeFile, readFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = fileURLToPath(new URL('../public/models/workspace/', import.meta.url));
const assets = ['potted_plant_02', 'modern_ceiling_lamp_01'];
const officeModels = [
  ['office-desk', 'v2'], ['office-chair', 'v1'], ['white-kitchen-wall-cabinet', 'v1']
];
const manifest = [];

async function request(url) {
  const parsed = new URL(url);
  if (parsed.protocol !== 'https:' || !['api.polyhaven.com', 'dl.polyhaven.org', 'tevy.dev', 'raw.githubusercontent.com'].includes(parsed.hostname)) {
    throw new Error('Unexpected asset host');
  }
  for (let attempt = 0; attempt < 3; attempt++) {
    try {
      const response = await fetch(url, { headers: { 'User-Agent': 'NexSpace CC0 asset preparation' }, signal: AbortSignal.timeout(45000) });
      if (!response.ok) throw new Error(`Asset request failed: HTTP ${response.status}`);
      return Buffer.from(await response.arrayBuffer());
    } catch (error) {
      if (attempt === 2) throw error;
    }
  }
}

for (const id of assets) {
  const metadata = JSON.parse((await request(`https://api.polyhaven.com/files/${id}`)).toString());
  const model = metadata.gltf?.['1k']?.gltf;
  if (!model) throw new Error(`Missing 1K glTF: ${id}`);
  const files = [[`${id}_1k.gltf`, model], ...Object.entries(model.include)];
  const records = [];
  // Keep downloads bounded and reproducible, including every referenced local texture and buffer.
  for (const [relative, entry] of files) {
    const target = path.resolve(root, id, relative);
    if (!target.startsWith(path.resolve(root, id) + path.sep)) throw new Error('Invalid asset path');
    if (entry.size > 10_000_000) throw new Error('Unexpectedly large asset');
    const bytes = await request(entry.url);
    if (bytes.length !== entry.size || createHash('md5').update(bytes).digest('hex') !== entry.md5) {
      throw new Error(`Source checksum mismatch: ${id}/${relative}`);
    }
    await mkdir(path.dirname(target), { recursive: true });
    await writeFile(target, bytes);
    records.push({ path: relative, source: entry.url, bytes: bytes.length, sha256: createHash('sha256').update(bytes).digest('hex') });
  }
  manifest.push({ id, entryPoint: `${id}_1k.gltf`, license: 'CC0-1.0', source: `https://polyhaven.com/a/${id}`, files: records });
  console.log(`${id}: ${Math.round(records.reduce((total, file) => total + file.bytes, 0) / 1024)} KiB verified`);
}
for (const [id, version] of officeModels) {
  const source = `https://tevy.dev/models/${id}/${version}/lod0.glb`;
  const bytes = await request(source);
  if (bytes.length > 3_000_000 || bytes.readUInt32LE(0) !== 0x46546c67 || bytes.readUInt32LE(4) !== 2 || bytes.readUInt32LE(8) !== bytes.length) {
    throw new Error(`Invalid office glTF model: ${id}`);
  }
  await mkdir(path.join(root,id), {recursive:true});
  await writeFile(path.join(root,id,'model.glb'), bytes);
  manifest.push({ id, entryPoint: 'model.glb', license: 'CC0-1.0', source: `https://tevy.dev/models/${id}`, files: [{path:'model.glb', source, bytes:bytes.length, sha256:createHash('sha256').update(bytes).digest('hex')}] });
  console.log(`${id}: ${Math.round(bytes.length / 1024)} KiB, glTF 2 validated`);
}
const decoderRoot = path.join(root, 'decoders/basis');
await mkdir(decoderRoot, {recursive:true});
const decoders = [];
for (const name of ['basis_transcoder.js','basis_transcoder.wasm','README.md']) {
  const bytes = await readFile(new URL(`../node_modules/three/examples/jsm/libs/basis/${name}`, import.meta.url));
  await writeFile(path.join(decoderRoot,name),bytes);
  decoders.push({path:name, bytes:bytes.length, sha256:createHash('sha256').update(bytes).digest('hex')});
}
await writeFile(path.join(decoderRoot,'LICENSE'), await request('https://raw.githubusercontent.com/BinomialLLC/basis_universal/master/LICENSE'));
await writeFile(path.join(decoderRoot,'manifest.json'), JSON.stringify({source:'Three.js 0.187.0, bundled Basis Universal transcoder', files:decoders},null,2)+'\n');
await writeFile(path.join(root, 'manifest.json'), JSON.stringify(manifest, null, 2) + '\n');
console.log('All workspace models downloaded and verified.');
