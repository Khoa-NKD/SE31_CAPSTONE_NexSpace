import { strict as assert } from 'node:assert';
import { test } from 'node:test';
import { synchronizeDraftIdentity } from '../../src/features/organizer-lifecycle/api/synchronize-draft-identity.ts';

const context = { id: 42, status: 'DRAFT' as const, revision: 3, suspended: false, canApprove: false,
  canReject: false, canSuspend: false, canCorrect: false, currentDocumentIds: [] };
const stored = { id: 42, status: 'DRAFT' as const, businessType: 'SOLE_PROPRIETOR' as const,
  legalName: 'Stored business', representativeName: 'Phan Trần Anh Thư', taxId: '1234567891', address: 'Stored address' };

test('upload uses the visible name and revision without overwriting other draft fields', async () => {
  const order: string[] = [];
  const result = await synchronizeDraftIdentity(context, 'nguyễn HUY Vũ', 'HOUSEHOLD_BUSINESS', {
    current: async () => stored,
    save: async (input) => { order.push('save'); assert.equal(input.representativeName, 'nguyễn HUY Vũ');
      assert.equal(input.businessType, 'SOLE_PROPRIETOR'); assert.equal(input.address, 'Stored address'); return { ...stored, ...input }; },
    lifecycle: async () => { order.push('revision'); return { ...context, revision: 4 }; }
  });
  assert.deepEqual(order, ['save', 'revision']);
  assert.equal(result.revision, 4);
});

test('an already matching name avoids another write and a failed name save stops upload preparation', async () => {
  let writes = 0;
  await synchronizeDraftIdentity(context, 'PHAN TRẦN ANH THƯ', undefined, {
    current: async () => stored, save: async () => { writes++; return stored; }, lifecycle: async () => context
  });
  assert.equal(writes, 0);
  await assert.rejects(synchronizeDraftIdentity(context, 'Different person', undefined, {
    current: async () => stored, save: async () => { throw new Error('Name does not match the current card'); },
    lifecycle: async () => { throw new Error('Must not continue after a rejected name'); }
  }), /Name does not match/);
});
