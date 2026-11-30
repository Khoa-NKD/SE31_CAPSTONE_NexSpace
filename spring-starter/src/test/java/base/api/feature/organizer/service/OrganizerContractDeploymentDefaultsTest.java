package base.api.feature.organizer.service;

import base.api.feature.organizer.repository.IOrganizerContractRepository;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.organizer.OrganizerContractModel;
import base.api.shared.entity.organizer.OrganizerProfileModel;
import base.api.shared.exception.ConflictException;
import java.io.IOException;
import java.nio.file.Path;
import java.time.Clock;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.util.Optional;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.mockito.ArgumentCaptor;
import org.springframework.boot.env.PropertiesPropertySourceLoader;
import org.springframework.core.env.Profiles;
import org.springframework.core.io.ClassPathResource;
import org.springframework.mock.env.MockEnvironment;

import static org.assertj.core.api.Assertions.*;
import static org.mockito.Mockito.*;

class OrganizerContractDeploymentDefaultsTest {
    /** Resolve the real import list without loading a developer's private Local configuration. */
    private MockEnvironment defaults(String profile) throws IOException {
        var environment = new MockEnvironment();
        environment.setActiveProfiles(profile);
        var loader = new PropertiesPropertySourceLoader();
        var application = loader.load("application", new ClassPathResource("application.properties")).get(0);
        environment.getPropertySources().addFirst(application);
        for (String location : environment.getRequiredProperty("spring.config.import").split(",")) {
            for (var source : loader.load(location, new ClassPathResource(location.replace("classpath:", "")))) {
                var activation = source.getProperty("spring.config.activate.on-profile");
                if (activation == null || environment.acceptsProfiles(Profiles.of(activation.toString()))) {
                    environment.getPropertySources().addFirst(source);
                }
            }
        }
        return environment;
    }

    @ParameterizedTest
    @ValueSource(strings = {"prod", "production", "staging"})
    void deployedProfilesEnableTheBundledManagedAgreement(String profile) throws Exception {
        var environment = defaults(profile);
        assertThat(environment.getProperty("app.organizer.contract.enabled", Boolean.class)).isTrue();
        assertThat(environment.getProperty("app.organizer.contract.demo-enabled", Boolean.class)).isFalse();
        assertThat(environment.getProperty("app.organizer.documents-cloudinary-enabled", Boolean.class)).isFalse();
        assertThat(environment.getProperty("app.organizer.contract.platform.address"))
                .isEqualTo("Ngũ Hành Sơn, Đà Nẵng, Việt Nam");
        assertThat(environment.getProperty("app.organizer.contract.platform.representative-name"))
                .isEqualTo("Nguyễn Huy Vũ");
        OrganizerContractTemplate.requireConfiguration(environment);
    }

    @Test
    void productionCanIssueItsBundledPdfAndReadItFromAnotherStorageInstance(@TempDir Path directory) throws Exception {
        var environment = defaults("prod");
        var contracts = mock(IOrganizerContractRepository.class);
        when(contracts.findByProfileId(10L)).thenReturn(Optional.empty());
        var owner = new UserModel(); owner.setEmail("owner@example.test");
        var reviewer = new UserModel(); reviewer.setId(1L); reviewer.setUserName("reviewer-test");
        var profile = new OrganizerProfileModel(); profile.setId(10L); profile.setOrganizer(owner);
        profile.setLegalName("Organizer deployment test"); profile.setRepresentativeName("Test representative");
        profile.setReviewedBy(reviewer); profile.setReviewedAt(LocalDateTime.parse("2026-11-20T01:00:00"));
        var service = new OrganizerContractService(contracts, null, null, null,
                new OrganizerContractFiles(directory.toString()), new OrganizerContractPdf(), null, null, null,
                Clock.fixed(Instant.parse("2026-11-20T01:00:00Z"), ZoneOffset.UTC), null, environment, false);

        service.issue(profile);

        var captured = ArgumentCaptor.forClass(OrganizerContractModel.class);
        verify(contracts).saveAndFlush(captured.capture());
        var contract = captured.getValue();
        assertThat(contract.isDemo()).isFalse();
        assertThat(contract.getTemplateVersion()).isEqualTo("NEXSPACE-OTP-2");
        var bytes = new OrganizerContractFiles(directory.toString()).read(contract.getOriginalPdfKey());
        assertThat(OrganizerContractFiles.digest(bytes)).isEqualTo(contract.getContentHash());
        try (var document = org.apache.pdfbox.Loader.loadPDF(bytes)) {
            assertThat(new org.apache.pdfbox.text.PDFTextStripper().getText(document).replaceAll("\\s+", " "))
                    .contains("305 NEXSPACE", "Nguyễn Huy Vũ", "Organizer deployment test")
                    .doesNotContain("BẢN THỬ NGHIỆM LOCAL");
        }
    }

    @Test
    void serverIdentityOverridesBundledDefaultsAndBlankIdentityStillBlocksIssuance() throws Exception {
        var environment = defaults("prod")
                .withProperty("ORGANIZER_CONTRACT_PLATFORM_LEGAL_NAME", "Configured operator")
                .withProperty("ORGANIZER_CONTRACT_PLATFORM_TAX_ID", "TEST-TAX-ID")
                .withProperty("ORGANIZER_DOCUMENTS_CLOUDINARY_ENABLED", "true");
        assertThat(environment.getProperty("app.organizer.contract.platform.legal-name")).isEqualTo("Configured operator");
        assertThat(environment.getProperty("app.organizer.contract.platform.tax-id")).isEqualTo("TEST-TAX-ID");
        assertThat(environment.getProperty("app.organizer.documents-cloudinary-enabled", Boolean.class)).isTrue();
        environment.withProperty("ORGANIZER_CONTRACT_PLATFORM_TAX_ID", "");
        assertThatThrownBy(() -> OrganizerContractTemplate.requireConfiguration(environment))
                .isInstanceOf(ConflictException.class).hasMessageContaining("tax-id");
    }

    @Test
    void explicitDeploymentOptOutDoesNotFallBackToDemoSigning() throws Exception {
        var environment = defaults("production").withProperty("ORGANIZER_CONTRACT_ENABLED", "false");
        assertThat(environment.getProperty("app.organizer.contract.enabled", Boolean.class)).isFalse();
        var service = new OrganizerContractService(null, null, null, null, null, null, null,
                null, null, Clock.systemUTC(), null, environment, true);
        assertThatThrownBy(() -> service.issue(new OrganizerProfileModel())).isInstanceOf(ConflictException.class);
    }
}
