package base.api.feature.organizer.controller;

import base.api.feature.auth.service.ITokenRevocationService;
import base.api.feature.auth.service.impl.CustomUserDetailsService;
import base.api.feature.organizer.service.OrganizerContractService;
import base.api.feature.organizer.service.OrganizerContractSigningService;
import base.api.shared.config.*;
import base.api.shared.entity.*;
import base.api.shared.security.*;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import static org.mockito.Mockito.*;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@WebMvcTest(value = OrganizerContractController.class, properties = "spring.profiles.active=test")
@Import({SecurityConfig.class, JwtAuthenticationFilter.class, CurrentUserProvider.class})
class OrganizerContractControllerTest {
    @Autowired MockMvc mvc;
    @MockitoBean OrganizerContractService service;
    @MockitoBean OrganizerContractSigningService signing;
    @MockitoBean JwtUtil jwtUtil;
    @MockitoBean CustomUserDetailsService userDetails;
    @MockitoBean ITokenRevocationService revocations;
    @Test void readConfirmationRequiresBothAcknowledgementsAndUsesTheAuthenticatedOwner() throws Exception {
        String endpoint = "/api/organizer/contract/read-confirmation";
        String prefix = "{\"contractId\":1,\"contentHash\":\"" + "a".repeat(64) + "\",";
        mvc.perform(post(endpoint).contentType("application/json").content(prefix + "\"readToEnd\":true,\"consent\":true}"))
                .andExpect(status().isUnauthorized());
        for (String flags : java.util.List.of("\"readToEnd\":false,\"consent\":true", "\"readToEnd\":true,\"consent\":false")) {
            mvc.perform(post(endpoint).with(user(actor("USER"))).contentType("application/json").content(prefix + flags + "}"))
                    .andExpect(status().isBadRequest());
        }
        verifyNoInteractions(service);
        mvc.perform(post(endpoint).with(user(actor("USER"))).contentType("application/json")
                .content(prefix + "\"readToEnd\":true,\"consent\":true}"))
                .andExpect(status().isOk());
        verify(service).confirmRead(7L, 1L, "a".repeat(64));
    }
    AuthUser actor(String role) {
        var user = new UserModel(); user.setId(7L); user.setUserName("owner"); user.setEmail("owner@example.test");
        user.setRoleEntity(new RoleModel(role, null));
        return new AuthUser(user);
    }
    @Test void anonymousAndWrongRolesCannotAccessAgreements() throws Exception {
        mvc.perform(get("/api/organizer/contract")).andExpect(status().isUnauthorized());
        mvc.perform(get("/api/organizer/contract").with(user(actor("ADMIN")))).andExpect(status().isForbidden());
        mvc.perform(get("/api/admin/organizer-applications/1/contract").with(user(actor("USER")))).andExpect(status().isForbidden());
        mvc.perform(post("/api/organizer/contract/otp").with(user(actor("ORGANIZER"))).contentType("application/json")
                .content("{\"contractId\":1,\"contentHash\":\"" + "a".repeat(64) + "\"}")).andExpect(status().isForbidden());
        verifyNoInteractions(service);
    }
    @Test void ownerIsTakenFromSessionAndPdfIsPrivate() throws Exception {
        when(service.ownerPdf(7L)).thenReturn("%PDF-test".getBytes(java.nio.charset.StandardCharsets.US_ASCII));
        mvc.perform(get("/api/organizer/contract/pdf?download=true&userId=999").with(user(actor("USER"))))
                .andExpect(status().isOk()).andExpect(header().string("Cache-Control", "no-store, private"))
                .andExpect(header().string("Content-Type", "application/pdf"))
                .andExpect(header().string("Content-Disposition", org.hamcrest.Matchers.startsWith("attachment")));
        verify(service).ownerPdf(7L); verifyNoMoreInteractions(service);
    }
    @Test void malformedIdentityOrMissingConsentNeverReachesSigning() throws Exception {
        mvc.perform(post("/api/organizer/contract/sign").with(user(actor("USER"))).contentType("application/json")
                .content("{\"contractId\":1,\"contentHash\":\"invalid\",\"otp\":\"123456\",\"consent\":false}"))
                .andExpect(status().isBadRequest());
        verifyNoInteractions(service, signing);
    }

    @Test void signingUsesTheAuthenticatedOwnerAndNeverCachesTheReplacementSession() throws Exception {
        String body = "{\"contractId\":1,\"contentHash\":\"" + "a".repeat(64) + "\",\"otp\":\"123456\",\"consent\":true,\"userId\":999}";
        var session = new base.api.feature.auth.dto.response.AuthResponse("test-organizer-token", "Bearer", java.time.Instant.now().plusSeconds(60), null);
        when(signing.sign(7L, 1L, "a".repeat(64), "123456", true, true))
                .thenReturn(new base.api.feature.organizer.dto.response.OrganizerContractSignResponse(null, session));
        mvc.perform(post("/api/organizer/contract/sign").with(user(actor("USER")))
                .contentType("application/json").content(body))
                .andExpect(status().isOk()).andExpect(header().string("Cache-Control", "no-store"))
                .andExpect(jsonPath("$.data.session.accessToken").value("test-organizer-token"));
        verify(signing).sign(7L, 1L, "a".repeat(64), "123456", true, true);
    }
}
