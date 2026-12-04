import { toast } from '@/lib/toast';

// Replace the previous save result as the organizer advances through the wizard.
const wizardSaveToast = 'workspace-wizard-save';

export function dismissWizardSaveResult() {
  toast.dismiss(wizardSaveToast);
}

export function showWizardSaveResult(type: 'success' | 'error', message: string, description?: string) {
  toast[type](message, { id: wizardSaveToast, description });
}
