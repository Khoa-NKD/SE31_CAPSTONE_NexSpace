package base.api.feature.organizer.service;

import static org.assertj.core.api.Assertions.*;
import static org.mockito.Mockito.*;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.organizer.dto.response.OrganizerContractResponse;
import base.api.shared.config.JwtUtil;
import base.api.shared.entity.RoleModel;
import base.api.shared.entity.UserModel;
import base.api.shared.enums.UserRole;
import base.api.shared.enums.UserStatus;
import java.util.Optional;
import org.junit.jupiter.api.Test;

class OrganizerContractSigningServiceTest {
    private final OrganizerContractService contracts = mock(OrganizerContractService.class);
    private final IUserRepository users = mock(IUserRepository.class);
    private final JwtUtil jwt = new JwtUtil("test-only-contract-session-key-at-least-32-bytes", 3600000);
    private final OrganizerContractSigningService signing = new OrganizerContractSigningService(contracts, users, jwt);

    private OrganizerContractResponse contract(String status) {
        return new OrganizerContractResponse(1L, "NX-TEST", "TEST", status, false, "Agreement", "a".repeat(64),
                null, null, null, null, "o***@example.test", false);
    }

    @Test void theReplacementJwtAndUserBothHaveTheCommittedOrganizerRole() {
        when(contracts.sign(7L, 1L, "hash", "123456", true)).thenReturn(contract("SIGNED"));
        var user = new UserModel(); user.setId(7L); user.setUserName("owner"); user.setEmail("owner@example.test");
        user.setVerified(true); user.setStatus(UserStatus.ACTIVE); user.setRoleEntity(new RoleModel("ORGANIZER", null));
        when(users.findById(7L)).thenReturn(Optional.of(user));
        var result = signing.sign(7L, 1L, "hash", "123456", true, true);
        assertThat(jwt.parseClaims(result.session().getAccessToken()).get("role", String.class)).isEqualTo("ORGANIZER");
        assertThat(jwt.extractUserId(result.session().getAccessToken())).isEqualTo(7L);
        assertThat(result.session().getUser().getRole()).isEqualTo(UserRole.ORGANIZER);
        assertThat(result.toString()).doesNotContain(result.session().getAccessToken());
    }

    @Test void anInvalidOtpNeverReachesSessionIssuance() {
        when(contracts.sign(7L, 1L, "hash", "000000", true))
                .thenThrow(new OrganizerContractService.InvalidContractOtpException("Incorrect email code"));
        assertThatThrownBy(() -> signing.sign(7L, 1L, "hash", "000000", true, true))
                .isInstanceOf(OrganizerContractService.InvalidContractOtpException.class);
        verifyNoInteractions(users);
    }

    @Test void anOrganizerRetryCannotRefreshItsTokenLifetime() {
        when(contracts.sign(7L, 1L, "hash", "123456", true)).thenReturn(contract("SIGNED"));
        assertThat(signing.sign(7L, 1L, "hash", "123456", true, false).session()).isNull();
        verifyNoInteractions(users);
    }

    @Test void aNonSignedResultCannotCreateASession() {
        when(contracts.sign(7L, 1L, "hash", "123456", true)).thenReturn(contract("PENDING_SIGNATURE"));
        assertThatThrownBy(() -> signing.sign(7L, 1L, "hash", "123456", true, true))
                .isInstanceOf(base.api.shared.exception.ConflictException.class);
        verifyNoInteractions(users);
    }
}
