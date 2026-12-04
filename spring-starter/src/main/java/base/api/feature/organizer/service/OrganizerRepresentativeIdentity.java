package base.api.feature.organizer.service;

import base.api.shared.entity.organizer.OrganizerDocumentModel;
import base.api.shared.enums.OrganizerDocumentType;
import java.util.List;

/** Shared server guard for draft edits, final submissions and administrator-requested replacements. */
final class OrganizerRepresentativeIdentity {
    private OrganizerRepresentativeIdentity() {}

    static void validate(String name, List<OrganizerDocumentModel> documents, PrivateOrganizerDocumentStorage storage) {
        if (OrganizerIdentityName.normalize(name).isEmpty()) return;
        var front = documents.stream().filter(document -> document.isCurrent()
                && document.getDocumentType() == OrganizerDocumentType.ID_CARD_FRONT).findFirst().orElse(null);
        if (front != null) {
            if (front.getIdentityHolderName() == null || !OrganizerIdentityName.matches(name, front.getIdentityHolderName())) {
                // The caller holds the profile lock in a write transaction; Hibernate persists only this metadata.
                String refreshed = storage.readIdentityHolderName(front.getFileUrl());
                if (refreshed != null) front.setIdentityHolderName(refreshed);
            }
            OrganizerIdentityName.requireMatch(name, front.getIdentityHolderName());
        }
        var back = documents.stream().filter(document -> document.isCurrent()
                && document.getDocumentType() == OrganizerDocumentType.ID_CARD_BACK).findFirst().orElse(null);
        if (back == null) return;
        if (back.getIdentityHolderName() == null || !OrganizerIdentityName.mrzForm(name).equals(OrganizerIdentityName.mrzForm(back.getIdentityHolderName()))) {
            String refreshed = storage.readIdentityHolderName(back.getFileUrl(), OrganizerDocumentType.ID_CARD_BACK);
            if (refreshed != null) back.setIdentityHolderName(refreshed);
        }
        // A verified front supplies accents; the back contributes the complete unaccented MRZ name.
        OrganizerIdentityName.requireMrzMatch(front == null ? name : OrganizerIdentityName.mrzForm(name), back.getIdentityHolderName());
    }
}
