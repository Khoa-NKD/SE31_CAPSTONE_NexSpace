package base.api.feature.organizer.service;

import base.api.feature.auth.repository.IRoleRepository;
import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.organizer.repository.IOrganizerDocumentRepository;
import base.api.feature.organizer.repository.IOrganizerProfileRepository;
import base.api.shared.entity.RoleModel;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.organizer.OrganizerDocumentModel;
import base.api.shared.entity.organizer.OrganizerProfileModel;
import base.api.shared.enums.*;
import base.api.shared.exception.BadRequestException;
import jakarta.validation.Validator;
import java.time.Clock;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.mock.web.MockMultipartFile;
import static org.assertj.core.api.Assertions.*;
import static org.mockito.Mockito.*;

class OrganizerIdentityPreflightTest {
    private final IUserRepository users = mock(IUserRepository.class);
    private final IOrganizerProfileRepository profiles = mock(IOrganizerProfileRepository.class);
    private final IOrganizerDocumentRepository documents = mock(IOrganizerDocumentRepository.class);
    private final PrivateOrganizerDocumentStorage storage = mock(PrivateOrganizerDocumentStorage.class);
    private final OrganizerApplicationLifecycleService service = new OrganizerApplicationLifecycleService(users,
            mock(IRoleRepository.class), profiles, documents, storage, mock(OrganizerLifecycleAudit.class),
            mock(Validator.class), Clock.systemUTC(), mock(ApplicationEventPublisher.class), mock(OrganizerContractService.class));
    private final MockMultipartFile photo = new MockMultipartFile("file", "back.png", "image/png", new byte[] {2});
    private final OrganizerProfileModel profile = new OrganizerProfileModel();

    @BeforeEach void setup() {
        var owner = new UserModel(); owner.setId(7L); owner.setVerified(true); owner.setStatus(UserStatus.ACTIVE);
        owner.setRoleEntity(new RoleModel("USER", null));
        profile.setId(42L); profile.setOrganizer(owner); profile.setStatus(OrganizerProfileStatus.DRAFT);
        when(users.findById(7L)).thenReturn(Optional.of(owner));
        when(profiles.findByOrganizerId(7L)).thenReturn(Optional.of(profile));
        var front = new OrganizerDocumentModel(); front.setDocumentType(OrganizerDocumentType.ID_CARD_FRONT);
        front.setFileUrl("stored-front");
        when(documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(42L)).thenReturn(List.of(front));
    }

    @Test void matchingFrontEvidenceSuppliesAccentsButStandaloneBackIsCheckedFirst() {
        when(storage.inspectIdentityPhoto(photo, OrganizerDocumentType.ID_CARD_BACK, null)).thenReturn("NGUYEN HUY VU");
        when(storage.matchingFrontNameForPreflight(photo, "stored-front")).thenReturn("NGUYỄN HUY VŨ");
        assertThat(service.inspectIdentityPhoto(7L, 42L, OrganizerDocumentType.ID_CARD_BACK, photo))
                .isEqualTo("NGUYỄN HUY VŨ");
        var order = inOrder(storage);
        order.verify(storage).inspectIdentityPhoto(photo, OrganizerDocumentType.ID_CARD_BACK, null);
        order.verify(storage).matchingFrontNameForPreflight(photo, "stored-front");
    }

    @Test void staleOrMismatchingStoredFrontDoesNotRejectAValidStandaloneBack() {
        when(storage.inspectIdentityPhoto(photo, OrganizerDocumentType.ID_CARD_BACK, null)).thenReturn("NGUYEN HUY VU");
        assertThat(service.inspectIdentityPhoto(7L, 42L, OrganizerDocumentType.ID_CARD_BACK, photo))
                .isEqualTo("NGUYEN HUY VU");
        assertThatThrownBy(() -> OrganizerIdentityName.requireMrzMatch("Nguyễn Huy Vủ", "NGUYEN HUY VU"))
                .isInstanceOf(OrganizerApplicationValidationException.class);
        verify(storage, never()).inspectIdentityPhoto(photo, OrganizerDocumentType.ID_CARD_BACK, "stored-front");
    }

    @Test void anInvalidSelectedPhotoCannotBeRescuedByStoredFrontEvidence() {
        when(storage.inspectIdentityPhoto(photo, OrganizerDocumentType.ID_CARD_BACK, null))
                .thenThrow(new BadRequestException("Selected photo is unreadable"));
        assertThatThrownBy(() -> service.inspectIdentityPhoto(7L, 42L, OrganizerDocumentType.ID_CARD_BACK, photo))
                .isInstanceOf(BadRequestException.class).hasMessage("Selected photo is unreadable");
        verify(storage, never()).matchingFrontNameForPreflight(any(), any());
    }

    @Test void frontPhotosRemainIndependentAndNeverUseStoredBackEvidence() {
        when(storage.inspectIdentityPhoto(photo, OrganizerDocumentType.ID_CARD_FRONT, null)).thenReturn("NGUYỄN HUY VŨ");
        assertThat(service.inspectIdentityPhoto(7L, 42L, OrganizerDocumentType.ID_CARD_FRONT, photo))
                .isEqualTo("NGUYỄN HUY VŨ");
        verify(storage, never()).matchingFrontNameForPreflight(any(), any());
    }
}
