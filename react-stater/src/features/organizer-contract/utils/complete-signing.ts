import type { OrganizerContract, OrganizerContractSignResult } from '../api/contract.ts';
import type { AuthResponse, UserDto } from '../../auth/api/types.ts';
import { getUserRole } from '../../auth/utils/role-guard.ts';

interface SessionSnapshot { user: UserDto | null; accessToken: string | null }
interface SigningCompletion {
  getSession: () => SessionSnapshot;
  setAuth: (session: AuthResponse) => void;
  onConfirmed: (contract: OrganizerContract) => void;
  navigate: () => Promise<void>;
}

/** Activate the server-issued role before queries or dashboard guards run; never switch another account's session. */
export async function completeOrganizerSigning(
  result: OrganizerContractSignResult,
  expectedActorId: number,
  signingToken: string | null,
  actions: SigningCompletion
) {
  const current = actions.getSession();
  if (current.user?.id !== expectedActorId || current.accessToken !== signingToken) return false;
  if (result.contract.status !== 'SIGNED') throw new Error('The agreement has not been signed');
  if (result.session) {
    if (result.session.user.id !== expectedActorId || getUserRole(result.session.user) !== 'ORGANIZER' ||
        !result.session.accessToken) throw new Error('Agreement saved. Sign in again to refresh your access.');
    actions.setAuth(result.session);
  } else if (getUserRole(current.user) !== 'ORGANIZER') {
    throw new Error('Agreement saved. Sign in again to refresh your access.');
  }
  actions.onConfirmed(result.contract);
  await actions.navigate();
  return true;
}
