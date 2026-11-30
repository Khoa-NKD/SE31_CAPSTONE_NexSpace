import type { ApplicationDetails, ApplicationInput } from '../../organizer-application/api/application.ts';
import type { LifecycleContext } from './lifecycle.ts';

interface DraftIdentityGateway {
  current: () => Promise<ApplicationDetails | null>;
  save: (input: ApplicationInput) => Promise<ApplicationDetails>;
  lifecycle: () => Promise<LifecycleContext>;
}

const normalized = (value: string | undefined) =>
  (value ?? '').normalize('NFC').trim().replace(/\s+/g, ' ').toUpperCase();

/** Persist only the visible representative name before upload; keep other stored fields and use the resulting revision. */
export async function synchronizeDraftIdentity(
  context: LifecycleContext,
  name: string | undefined,
  businessType: ApplicationInput['businessType'] | undefined,
  gateway: DraftIdentityGateway
) {
  if (context.status !== 'DRAFT' || name === undefined) return context;
  const stored = await gateway.current();
  if (!stored || stored.id !== context.id || stored.status !== 'DRAFT')
    throw new Error('The current application changed. Reload before adding files');
  if (normalized(stored.representativeName) !== normalized(name)) {
    const type = stored.businessType ?? businessType;
    if (!type) throw new Error('Choose your business type before uploading identity photos.');
    await gateway.save({
      legalName: stored.legalName ?? '', businessType: type, taxId: stored.taxId ?? '',
      representativeName: name.trim(), address: stored.address ?? '', contactPhone: stored.contactPhone ?? '',
      contactEmail: stored.contactEmail ?? '', registrationReason: stored.registrationReason ?? ''
    });
  }
  const latest = await gateway.lifecycle();
  if (latest.id !== context.id || latest.status !== 'DRAFT')
    throw new Error('The current application changed. Reload before adding files');
  return latest;
}
