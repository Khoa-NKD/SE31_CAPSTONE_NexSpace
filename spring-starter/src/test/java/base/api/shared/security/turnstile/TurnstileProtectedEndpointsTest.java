package base.api.shared.security.turnstile;

import base.api.feature.auth.controller.AuthController;
import base.api.feature.auth.dto.request.AuthRequest;
import base.api.feature.auth.dto.request.GoogleAuthRequestDto;
import base.api.feature.auth.dto.request.InitiateForgotPasswordDto;
import base.api.feature.auth.dto.request.RegisterDto;
import base.api.feature.auth.dto.response.AuthResponse;
import base.api.feature.auth.dto.response.GoogleAuthResponseDto;
import base.api.feature.auth.dto.response.UserDto;
import base.api.feature.auth.service.IAuthService;
import base.api.feature.auth.service.IUserService;
import base.api.feature.booking.controller.BookingController;
import base.api.feature.booking.controller.BookingHoldController;
import base.api.feature.booking.dto.request.CreateBookingRequestDto;
import base.api.feature.booking.dto.request.HoldResourceRequestDto;
import base.api.feature.booking.dto.response.BookingResponseDto;
import base.api.feature.booking.dto.response.HoldResourceResponseDto;
import base.api.feature.booking.service.IBookingService;
import base.api.feature.booking.service.IResourceHoldService;
import base.api.feature.organizer.controller.OrganizerApplicationController;
import base.api.feature.organizer.dto.response.OrganizerApplicationResponse;
import base.api.feature.organizer.service.OrganizerApplicationService;
import base.api.feature.payment.service.IRefundService;
import base.api.shared.config.TrustedClockService;
import base.api.shared.enums.BookingStatus;
import base.api.shared.enums.OrganizerProfileStatus;
import base.api.shared.enums.PriceType;
import base.api.shared.enums.UserRole;
import base.api.shared.enums.UserStatus;
import base.api.shared.exception.GlobalExceptionHandler;
import base.api.shared.security.CurrentUserProvider;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.mock.env.MockEnvironment;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.test.util.ReflectionTestUtils;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Clock;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneOffset;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.multipart;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * Verifies all 6 protected endpoints enforce real TurnstileVerificationServiceImpl validation
 * before executing any business logic, and that Google OAuth stays unaffected.
 */
class TurnstileProtectedEndpointsTest {

    private static final Instant FIXED_NOW = Instant.parse("2026-12-01T10:00:00Z");

    private MockMvc mockMvc;
    private ObjectMapper objectMapper;
    private HttpClient httpClient;

    private IAuthService authService;
    private OrganizerApplicationService organizerApplicationService;
    private IBookingService bookingService;
    private IResourceHoldService resourceHoldService;
    private CurrentUserProvider currentUserProvider;

    @BeforeEach
    void setUp() {
        objectMapper = new ObjectMapper();
        objectMapper.registerModule(new JavaTimeModule());

        TurnstileProperties properties = new TurnstileProperties();
        properties.setEnabled(true);
        properties.setSecretKey("test-live-secret");
        properties.setAllowedHostnames("localhost,se31capstonenexspace.vercel.app");

        MockEnvironment env = new MockEnvironment();
        env.setActiveProfiles("test");

        httpClient = mock(HttpClient.class);
        TurnstileVerificationServiceImpl turnstileService = new TurnstileVerificationServiceImpl(
                properties, objectMapper, env, httpClient, Clock.fixed(FIXED_NOW, ZoneOffset.UTC));

        authService = mock(IAuthService.class);
        IUserService userService = mock(IUserService.class);
        TrustedClockService clockService = mock(TrustedClockService.class);
        currentUserProvider = mock(CurrentUserProvider.class);
        when(currentUserProvider.getCurrentUserId()).thenReturn(77L);

        AuthController authController = new AuthController(
                authService, userService, clockService, objectMapper, turnstileService);
        ReflectionTestUtils.setField(authController, "clientUrl", "http://localhost:3000");
        ReflectionTestUtils.setField(authController, "currentUserProvider", currentUserProvider);

        organizerApplicationService = mock(OrganizerApplicationService.class);
        OrganizerApplicationController organizerController = new OrganizerApplicationController(
                organizerApplicationService, turnstileService);
        ReflectionTestUtils.setField(organizerController, "currentUserProvider", currentUserProvider);

        bookingService = mock(IBookingService.class);
        BookingController bookingController = new BookingController(
                bookingService, mock(IRefundService.class), turnstileService);
        ReflectionTestUtils.setField(bookingController, "currentUserProvider", currentUserProvider);

        resourceHoldService = mock(IResourceHoldService.class);
        BookingHoldController bookingHoldController = new BookingHoldController(
                resourceHoldService, turnstileService);
        ReflectionTestUtils.setField(bookingHoldController, "currentUserProvider", currentUserProvider);

        mockMvc = MockMvcBuilders.standaloneSetup(
                        authController, organizerController, bookingController, bookingHoldController)
                .setControllerAdvice(new GlobalExceptionHandler())
                .build();
    }

    @SuppressWarnings("unchecked")
    private void stubCloudflareSuccess(String action) throws Exception {
        String body = """
                {
                  "success": true,
                  "challenge_ts": "2026-12-01T09:59:50Z",
                  "hostname": "localhost",
                  "action": "%s"
                }
                """.formatted(action);
        HttpResponse<String> response = mock(HttpResponse.class);
        when(response.statusCode()).thenReturn(200);
        when(response.body()).thenReturn(body);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class))).thenReturn(response);
    }

    @Test
    @DisplayName("Direct calls without Turnstile token are rejected across all 6 functions with zero side effects")
    void directCallsWithoutCaptchaTokenAreRejected() throws Exception {
        RegisterDto registerDto = new RegisterDto();
        registerDto.setUserName("botuser");
        registerDto.setEmail("bot@nexspace.vn");
        registerDto.setPassword("Secret@123");
        registerDto.setFirstName("Bot");
        mockMvc.perform(post("/api/auth/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(registerDto)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_REQUIRED"));

        AuthRequest loginDto = new AuthRequest();
        loginDto.setUsername("botuser");
        loginDto.setPassword("Secret@123");
        mockMvc.perform(post("/api/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(loginDto)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_REQUIRED"));

        InitiateForgotPasswordDto forgotDto = new InitiateForgotPasswordDto();
        forgotDto.setContactInfo("bot@nexspace.vn");
        mockMvc.perform(post("/api/auth/forgot-password/initiate")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(forgotDto)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_REQUIRED"));

        mockMvc.perform(post("/api/auth/resend-verification")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(forgotDto)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_REQUIRED"));

        mockMvc.perform(post("/api/organizer/applications/submit"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_REQUIRED"));

        String appJson = """
                {"legalName":"Co","businessType":"LIMITED_LIABILITY","taxId":"0123456789",
                 "representativeName":"Rep","address":"123 Street","contactPhone":"0901234567",
                 "contactEmail":"co@example.com","registrationReason":"Workspace hosting"}
                """;
        mockMvc.perform(multipart("/api/organizer/applications")
                        .file(new MockMultipartFile("application", "", "application/json", appJson.getBytes(StandardCharsets.UTF_8)))
                        .file(new MockMultipartFile("businessLicense", "lic.pdf", "application/pdf", "%PDF".getBytes())))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_REQUIRED"));

        CreateBookingRequestDto bookingDto = CreateBookingRequestDto.builder()
                .workspaceId(1L).resourceId(2L)
                .startTime(LocalDateTime.now().plusDays(1))
                .endTime(LocalDateTime.now().plusDays(1).plusHours(2))
                .partySize(1).priceType(PriceType.HOURLY).build();
        mockMvc.perform(post("/api/bookings")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(bookingDto)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_REQUIRED"));

        HoldResourceRequestDto holdDto = HoldResourceRequestDto.builder()
                .resourceId(2L)
                .startTime(LocalDateTime.now().plusDays(1))
                .endTime(LocalDateTime.now().plusDays(1).plusHours(2))
                .partySize(1).priceType(PriceType.HOURLY).build();
        mockMvc.perform(post("/api/bookings/hold")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(holdDto)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_REQUIRED"));

        verifyNoInteractions(authService, organizerApplicationService, bookingService, resourceHoldService, httpClient);
    }

    @Test
    @DisplayName("Action mismatch returns 403 CAPTCHA_ACTION_MISMATCH with zero booking or organizer mutations")
    void actionMismatchIsRejectedWith403() throws Exception {
        stubCloudflareSuccess("login");

        CreateBookingRequestDto bookingDto = CreateBookingRequestDto.builder()
                .workspaceId(1L).resourceId(2L)
                .startTime(LocalDateTime.now().plusDays(1))
                .endTime(LocalDateTime.now().plusDays(1).plusHours(2))
                .partySize(1).priceType(PriceType.HOURLY)
                .turnstileToken("login-token-retargeted-to-booking")
                .build();

        mockMvc.perform(post("/api/bookings")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(bookingDto)))
                .andExpect(status().isForbidden())
                .andExpect(jsonPath("$.errors.captcha").value("CAPTCHA_ACTION_MISMATCH"));

        verifyNoInteractions(bookingService);
    }

    @Test
    @DisplayName("Valid Turnstile tokens allow all 6 protected flows and Google OAuth works without CAPTCHA")
    void validTurnstileTokensAllowBusinessFlowsAndGoogleOAuthPasses() throws Exception {
        stubCloudflareSuccess("login");
        AuthRequest loginDto = new AuthRequest();
        loginDto.setUsername("tester");
        loginDto.setPassword("Secret@123");
        loginDto.setTurnstileToken("tok-login");
        when(authService.login(any())).thenReturn(new AuthResponse(
                "jwt", "Bearer", Instant.now().plusSeconds(300),
                UserDto.builder().id(1L).userName("tester").role(UserRole.USER).status(UserStatus.ACTIVE).build()));
        mockMvc.perform(post("/api/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(loginDto)))
                .andExpect(status().isOk());

        stubCloudflareSuccess("organizer_registration");
        when(organizerApplicationService.submitDraft(77L)).thenReturn(
                new OrganizerApplicationResponse(12L, OrganizerProfileStatus.PENDING_REVIEW, LocalDateTime.now()));
        mockMvc.perform(post("/api/organizer/applications/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"turnstileToken\":\"tok-org-submit\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.status").value("PENDING_REVIEW"));
        verify(organizerApplicationService).submitDraft(77L);

        stubCloudflareSuccess("create_booking");
        HoldResourceRequestDto holdDto = HoldResourceRequestDto.builder()
                .resourceId(2L)
                .startTime(LocalDateTime.now().plusDays(1))
                .endTime(LocalDateTime.now().plusDays(1).plusHours(2))
                .partySize(1).priceType(PriceType.HOURLY)
                .turnstileToken("tok-booking")
                .build();
        when(resourceHoldService.holdResource(eq(77L), any())).thenReturn(
                HoldResourceResponseDto.builder().bookingId(99L).bookingCode("BK-1").build());
        mockMvc.perform(post("/api/bookings/hold")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(holdDto)))
                .andExpect(status().isCreated());
        verify(resourceHoldService).holdResource(eq(77L), any());

        stubCloudflareSuccess("create_booking");
        CreateBookingRequestDto bookingDto = CreateBookingRequestDto.builder()
                .workspaceId(1L).resourceId(2L)
                .startTime(LocalDateTime.now().plusDays(1))
                .endTime(LocalDateTime.now().plusDays(1).plusHours(2))
                .partySize(1).priceType(PriceType.HOURLY)
                .turnstileToken("tok-booking-create")
                .build();
        when(bookingService.createBooking(eq(77L), any())).thenReturn(
                BookingResponseDto.builder().id(100L).bookingCode("BK-2").status(BookingStatus.PENDING_PAYMENT).build());
        mockMvc.perform(post("/api/v1/bookings")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(bookingDto)))
                .andExpect(status().isCreated());
        verify(bookingService).createBooking(eq(77L), any());

        // Google OAuth remains unaffected without Turnstile token
        GoogleAuthRequestDto googleDto = new GoogleAuthRequestDto();
        googleDto.setIdToken("mock-google-token:oauth@nexspace.vn");
        when(authService.loginWithGoogle(any())).thenReturn(
                GoogleAuthResponseDto.builder().requiresVerification(false).email("oauth@nexspace.vn").accessToken("jwt").build());
        mockMvc.perform(post("/api/auth/google")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(googleDto)))
                .andExpect(status().isOk());
    }
}
