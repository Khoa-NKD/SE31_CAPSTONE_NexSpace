import { strict as assert } from 'node:assert';
import { test } from 'node:test';
import { completeOrganizerSigning } from '../../src/features/organizer-contract/utils/complete-signing.ts';
import { checkRouteAccess } from '../../src/features/auth/utils/role-guard.ts';
import type { OrganizerContractSignResult } from '../../src/features/organizer-contract/api/contract.ts';
import type { UserDto } from '../../src/features/auth/api/types.ts';

const owner: UserDto = { id: 7, userName: 'owner', email: 'owner@example.test', status: 'ACTIVE', role: 'USER' };
const signed: OrganizerContractSignResult = {
  contract: { id: 1, contractNumber: 'NX-TEST', templateVersion: 'TEST', status: 'SIGNED', demo: false,
    content: 'Agreement', contentHash: 'hash', issuedAt: null, signedAt: null, otpExpiresAt: null,
    resendAvailableAt: null, maskedEmail: 'o***@example.test', canSign: false },
  session: { accessToken: 'new-organizer-test-token', tokenType: 'Bearer', user: { ...owner, role: 'ORGANIZER' } }
};

test('the new JWT and role are active before dashboard navigation and follow-up queries', async () => {
  let session = { user: owner, accessToken: 'old-user-test-token' };
  const order: string[] = [];
  assert.equal(await completeOrganizerSigning(signed, 7, session.accessToken, {
    getSession: () => session,
    setAuth: (value) => { session = value; order.push('session'); },
    onConfirmed: () => { assert.equal(session.accessToken, signed.session?.accessToken); order.push('confirmed'); },
    navigate: async () => { assert.equal(checkRouteAccess('/dashboard/organizer', true, session.user).allowed, true); order.push('dashboard'); }
  }), true);
  assert.deepEqual(order, ['session', 'confirmed', 'dashboard']);
});

test('account changes and invalid signing results never replace a session or navigate', async () => {
  const forbidden = () => { throw new Error('Must not be called'); };
  const actions = { getSession: () => ({ user: { ...owner, id: 99 }, accessToken: 'different-token' }),
    setAuth: forbidden, onConfirmed: forbidden, navigate: async () => forbidden() };
  assert.equal(await completeOrganizerSigning(signed, 7, 'old-user-test-token', actions), false);
  await assert.rejects(completeOrganizerSigning({ ...signed, contract: { ...signed.contract, status: 'PENDING_SIGNATURE' } }, 7,
    'old-user-test-token', { ...actions, getSession: () => ({ user: owner, accessToken: 'old-user-test-token' }) }), /not been signed/);
  await assert.rejects(completeOrganizerSigning({ ...signed, session: { ...signed.session!, user: { ...owner, id: 99, role: 'ORGANIZER' } } },
    7, 'old-user-test-token', { ...actions, getSession: () => ({ user: owner, accessToken: 'old-user-test-token' }) }), /Sign in again/);
});

test('an already active Organizer can finish an idempotent retry without minting another session', async () => {
  let navigated = false;
  await completeOrganizerSigning({ ...signed, session: null }, 7, 'existing-organizer-token', {
    getSession: () => ({ user: { ...owner, role: 'ORGANIZER' }, accessToken: 'existing-organizer-token' }),
    setAuth: () => { throw new Error('Existing Organizer session must be retained'); },
    onConfirmed: () => {}, navigate: async () => { navigated = true; }
  });
  assert.equal(navigated, true);
});
