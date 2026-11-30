import { strict as assert } from 'node:assert';
import { test } from 'node:test';
import { optimizeIdentityPhoto } from '../../src/features/organizer-lifecycle/api/optimize-identity-photo.ts';

test('identity uploads preserve the source pixels, type and filename instead of lossy canvas encoding', async () => {
  const bitmap = Object.getOwnPropertyDescriptor(globalThis, 'createImageBitmap');
  const document = Object.getOwnPropertyDescriptor(globalThis, 'document');
  Object.defineProperty(globalThis, 'createImageBitmap', { configurable: true, value: async () => ({
    width: 1200, height: 760, close() {}
  }) });
  Object.defineProperty(globalThis, 'document', { configurable: true, value: { createElement: () => ({
    width: 0, height: 0,
    getContext: () => ({ fillStyle: '', fillRect() {}, drawImage() {} }),
    toBlob: (callback: (blob: Blob) => void) => callback(new Blob([new Uint8Array(1024)], { type: 'image/jpeg' }))
  }) } });
  try {
    for (const [type, extension] of [['image/png', 'png'], ['image/jpeg', 'jpg']]) {
      const bytes = new Uint8Array(300 * 1024).fill(37);
      const file = new File([bytes], `identity.${extension}`, { type });
      const result = await optimizeIdentityPhoto(file);
      assert.equal(result, file);
      assert.equal(result.type, type);
      assert.equal(result.name, `identity.${extension}`);
      assert.deepEqual(new Uint8Array(await result.arrayBuffer()), bytes);
    }
  } finally {
    if (bitmap) Object.defineProperty(globalThis, 'createImageBitmap', bitmap);
    else Reflect.deleteProperty(globalThis, 'createImageBitmap');
    if (document) Object.defineProperty(globalThis, 'document', document);
    else Reflect.deleteProperty(globalThis, 'document');
  }
});
