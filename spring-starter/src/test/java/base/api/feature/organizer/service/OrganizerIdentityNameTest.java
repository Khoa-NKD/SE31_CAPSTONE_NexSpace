package base.api.feature.organizer.service;

import base.api.shared.entity.organizer.OrganizerDocumentModel;
import base.api.shared.enums.OrganizerDocumentType;
import java.text.Normalizer;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import static org.assertj.core.api.Assertions.*;
import static org.mockito.Mockito.*;

class OrganizerIdentityNameTest {
    @ParameterizedTest
    @ValueSource(strings = {
            "Họ và tên: NGUYỄN VĂN AN\nNgày sinh: 01/01/1990",
            "Họ, chữ đệm và tên / Full name:\nNGUYỄN VĂN AN\nDate of birth: 01/01/1990",
            "Full name: NGUYỄN VĂN AN Date of birth: 01/01/1990",
            "Họ và tên\nFull name\nNGUYỄN VĂN\nAN\nGiới tính: Nam"
    })
    void extractsOnlyTheLabelledFullName(String ocr) {
        assertThat(OrganizerIdentityName.normalize(OrganizerIdentityName.extract(ocr))).isEqualTo("NGUYỄN VĂN AN");
    }

    @ParameterizedTest
    @ValueSource(strings = {
            "CĂN CƯỚC CÔNG DÂN\nNGUYỄN VĂN AN\nNgày sinh: 01/01/1990",
            "Full name:\nDate of birth: 01/01/1990",
            "Họ và tên: NGUYỄN VĂN AN\nNgày sinh: 01/01/1990\nFull name: TRẦN VĂN BÌNH\nSex: Male",
            "Họ và tên: NGUYEN V4N AN\nNgày sinh: 01/01/1990"
    })
    void doesNotGuessMissingAmbiguousOrCorruptNames(String ocr) {
        assertThat(OrganizerIdentityName.extract(ocr)).isNull();
    }

    @Test
    void normalizesCaseUnicodeAndWhitespaceWithoutAcceptingAnotherName() {
        String decomposed = Normalizer.normalize("nguyễn\u00a0văn   an", Normalizer.Form.NFD);
        assertThatCode(() -> OrganizerIdentityName.requireMatch(decomposed, "NGUYỄN VĂN AN")).doesNotThrowAnyException();
        for (String other : List.of("Nguyễn Văn Anh", "Trần Văn An", "Nguyen Van An")) {
            assertThatThrownBy(() -> OrganizerIdentityName.requireMatch(other, "NGUYỄN VĂN AN"))
                    .isInstanceOf(OrganizerApplicationValidationException.class)
                    .satisfies(failure -> assertThat(((OrganizerApplicationValidationException) failure).getErrors())
                            .containsEntry("representativeName", OrganizerIdentityName.MISMATCH));
        }
        assertThatCode(() -> OrganizerIdentityName.requireMatch("", "NGUYỄN VĂN AN")).doesNotThrowAnyException();
        assertThatThrownBy(() -> OrganizerIdentityName.requireMatch("Nguyễn Văn An", null))
                .isInstanceOf(OrganizerApplicationValidationException.class);
    }

    @Test
    void usesTheCurrentFrontCardAndCachesLegacyOcrWithoutTrustingTheEnteredName() {
        var storage = mock(PrivateOrganizerDocumentStorage.class);
        var replaced = new OrganizerDocumentModel(); replaced.setCurrent(false);
        replaced.setDocumentType(OrganizerDocumentType.ID_CARD_FRONT); replaced.setIdentityHolderName("TRẦN VĂN BÌNH");
        var front = new OrganizerDocumentModel(); front.setDocumentType(OrganizerDocumentType.ID_CARD_FRONT); front.setFileUrl("private-front");
        when(storage.readIdentityHolderName("private-front")).thenReturn("NGUYỄN VĂN AN");
        var documents = List.of(replaced, front);
        OrganizerRepresentativeIdentity.validate("Nguyễn Văn An", documents, storage);
        OrganizerRepresentativeIdentity.validate("NGUYỄN VĂN AN", documents, storage);
        assertThat(front.getIdentityHolderName()).isEqualTo("NGUYỄN VĂN AN");
        verify(storage, times(1)).readIdentityHolderName("private-front");
        assertThatThrownBy(() -> OrganizerRepresentativeIdentity.validate("Trần Văn Bình", documents, storage))
                .isInstanceOf(OrganizerApplicationValidationException.class);
    }
}
