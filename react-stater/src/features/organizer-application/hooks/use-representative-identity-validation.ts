import { useEffect } from 'react';
import { useWatch, type UseFormReturn } from 'react-hook-form';
import { useQuery } from '@tanstack/react-query';
import { ApiError } from '@/lib/api-client';
import { verificationDocumentsQueryOptions } from '@/features/organizer-verification-documents/api/documents';
import {
  checkRepresentativeName,
  type ApplicationDetails,
  type ApplicationInput
} from '../api/application';

/** Compare unsaved input with the current server-owned card; obsolete responses cannot change field errors. */
export function useRepresentativeIdentityValidation(
  form: UseFormReturn<ApplicationInput>,
  details: ApplicationDetails | null,
  actorId?: number
) {
  const name = useWatch({ control: form.control, name: 'representativeName' }) ?? '';
  const documents = useQuery({
    ...verificationDocumentsQueryOptions(actorId ?? 0),
    enabled: !!actorId && details?.status === 'DRAFT'
  });
  const identityIds =
    documents.data?.profileId === details?.id
      ? documents.data?.documents
          .filter((document) => document.documentType === 'ID_CARD_FRONT' || document.documentType === 'ID_CARD_BACK')
          .map((document) => document.id).join(',')
      : '';
  const applicationId = details?.status === 'DRAFT' ? details.id : undefined;

  useEffect(() => {
    if (form.getFieldState('representativeName').error?.type === 'identityMatch') {
      form.clearErrors('representativeName');
    }
    if (!applicationId || !identityIds || !name.trim()) return;
    const controller = new AbortController();
    const timer = setTimeout(() => {
      void checkRepresentativeName(applicationId, name, controller.signal).then(
        (result) => {
          if (!controller.signal.aborted && !result.valid) {
            form.setError('representativeName', {
              type: 'identityMatch',
              message:
                result.message ??
                'The representative name must match the full name on the identity card.'
            });
          }
        },
        (failure: unknown) => {
          if (!controller.signal.aborted) {
            form.setError('representativeName', {
              type: 'identityMatch',
              message:
                failure instanceof ApiError
                  ? (failure.validationErrors?.representativeName ?? failure.message)
                  : 'Could not check the representative name. Try again.'
            });
          }
        }
      );
    }, 350);
    return () => {
      clearTimeout(timer);
      controller.abort();
    };
  }, [applicationId, identityIds, name, form]);

  return name;
}
