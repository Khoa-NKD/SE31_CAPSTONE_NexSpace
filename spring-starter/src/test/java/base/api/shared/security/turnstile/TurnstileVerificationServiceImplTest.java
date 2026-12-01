package base.api.shared.security.turnstile;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.mock.env.MockEnvironment;
import org.springframework.mock.web.MockHttpServletRequest;

import java.io.IOException;
import java.net.URLDecoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.net.http.HttpTimeoutException;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.time.Clock;
import java.time.Instant;
import java.time.ZoneOffset;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Flow;
import java.util.concurrent.atomic.AtomicInteger;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

class TurnstileVerificationServiceImplTest {

    private static final Instant FIXED_NOW = Instant.parse("2026-12-01T10:00:00Z");

    private TurnstileProperties properties;
    private ObjectMapper objectMapper;
    private MockEnvironment environment;
    private HttpClient httpClient;
    private Clock fixedClock;
    private TurnstileVerificationServiceImpl service;

    @BeforeEach
    void setUp() {
        properties = new TurnstileProperties();
        properties.setEnabled(true);
        properties.setSecretKey("test-live-secret-key-0001");
        properties.setAllowedHostnames("se31capstonenexspace.vercel.app, localhost");
        properties.setMaxRetries(1);
        properties.setMaxTokenAgeSeconds(300);

        objectMapper = new ObjectMapper();
        environment = new MockEnvironment();
        environment.setActiveProfiles("local");
        httpClient = mock(HttpClient.class);
        fixedClock = Clock.fixed(FIXED_NOW, ZoneOffset.UTC);

        service = new TurnstileVerificationServiceImpl(properties, objectMapper, environment, httpClient, fixedClock);
    }

    @SuppressWarnings("unchecked")
    private HttpResponse<String> jsonResponse(int statusCode, String body) {
        HttpResponse<String> response = mock(HttpResponse.class);
        when(response.statusCode()).thenReturn(statusCode);
        when(response.body()).thenReturn(body);
        return response;
    }

    private String readBody(HttpRequest request) {
        StringBuilder sb = new StringBuilder();
        request.bodyPublisher().orElseThrow().subscribe(new Flow.Subscriber<>() {
            @Override
            public void onSubscribe(Flow.Subscription subscription) {
                subscription.request(Long.MAX_VALUE);
            }

            @Override
            public void onNext(ByteBuffer item) {
                byte[] bytes = new byte[item.remaining()];
                item.get(bytes);
                sb.append(new String(bytes, StandardCharsets.UTF_8));
            }

            @Override
            public void onError(Throwable throwable) {
            }

            @Override
            public void onComplete() {
            }
        });
        return sb.toString();
    }

    @Test
    @DisplayName("Valid token with matching action, hostname, and challenge_ts succeeds")
    void verify_ValidToken_Succeeds() throws Exception {
        String json = """
                {
                  "success": true,
                  "challenge_ts": "2026-12-01T09:59:30Z",
                  "hostname": "se31capstonenexspace.vercel.app",
                  "action": "login"
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("203.0.113.10");

        service.verify("valid-turnstile-token", TurnstileAction.LOGIN, request);

        ArgumentCaptor<HttpRequest> reqCaptor = ArgumentCaptor.forClass(HttpRequest.class);
        verify(httpClient).send(reqCaptor.capture(), any());
        String decoded = URLDecoder.decode(readBody(reqCaptor.getValue()), StandardCharsets.UTF_8);
        assertThat(decoded).contains("secret=test-live-secret-key-0001");
        assertThat(decoded).contains("response=valid-turnstile-token");
        assertThat(decoded).contains("remoteip=203.0.113.10");
        assertThat(decoded).contains("idempotency_key=");
    }

    @Test
    @DisplayName("Missing or blank token throws CAPTCHA_REQUIRED without calling Cloudflare")
    void verify_MissingOrBlankToken_ThrowsRequired() {
        for (String token : List.of("", "   ")) {
            assertThatThrownBy(() -> service.verify(token, TurnstileAction.REGISTER, "127.0.0.1"))
                    .isInstanceOf(TurnstileVerificationException.class)
                    .satisfies(ex -> {
                        var tex = (TurnstileVerificationException) ex;
                        assertThat(tex.getErrorCode()).isEqualTo(TurnstileErrorCode.CAPTCHA_REQUIRED);
                        assertThat(tex.getHttpStatus().value()).isEqualTo(400);
                    });
        }
        assertThatThrownBy(() -> service.verify((String) null, TurnstileAction.REGISTER, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_REQUIRED);

        verifyNoInteractions(httpClient);
    }

    @Test
    @DisplayName("Token exceeding max length throws CAPTCHA_INVALID without calling Cloudflare")
    void verify_OversizedToken_ThrowsInvalid() {
        String huge = "a".repeat(2049);
        assertThatThrownBy(() -> service.verify(huge, TurnstileAction.LOGIN, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_INVALID);

        verifyNoInteractions(httpClient);
    }

    @Test
    @DisplayName("Invalid Cloudflare response throws CAPTCHA_INVALID")
    void verify_CloudflareInvalidResponse_ThrowsInvalid() throws Exception {
        String json = """
                {
                  "success": false,
                  "error-codes": ["invalid-input-response"]
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        assertThatThrownBy(() -> service.verify("bad-token", TurnstileAction.LOGIN, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_INVALID);
    }

    @Test
    @DisplayName("Cloudflare timeout-or-duplicate throws CAPTCHA_EXPIRED")
    void verify_CloudflareTimeoutOrDuplicate_ThrowsExpired() throws Exception {
        String json = """
                {
                  "success": false,
                  "error-codes": ["timeout-or-duplicate"]
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        assertThatThrownBy(() -> service.verify("expired-token", TurnstileAction.FORGOT_PASSWORD, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_EXPIRED);
    }

    @Test
    @DisplayName("Token older than 300 seconds via challenge_ts throws CAPTCHA_EXPIRED")
    void verify_StaleChallengeTimestamp_ThrowsExpired() throws Exception {
        String json = """
                {
                  "success": true,
                  "challenge_ts": "2026-12-01T09:54:59Z",
                  "hostname": "localhost",
                  "action": "create_booking"
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        assertThatThrownBy(() -> service.verify("stale-token", TurnstileAction.CREATE_BOOKING, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_EXPIRED);
    }

    @Test
    @DisplayName("Reused token is blocked locally with CAPTCHA_DUPLICATE (409)")
    void verify_ReusedToken_ThrowsDuplicate() throws Exception {
        String json = """
                {
                  "success": true,
                  "challenge_ts": "2026-12-01T09:59:50Z",
                  "hostname": "localhost",
                  "action": "resend_otp"
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        service.verify("one-time-token", TurnstileAction.RESEND_OTP, "127.0.0.1");

        assertThatThrownBy(() -> service.verify("one-time-token", TurnstileAction.RESEND_OTP, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .satisfies(ex -> {
                    var tex = (TurnstileVerificationException) ex;
                    assertThat(tex.getErrorCode()).isEqualTo(TurnstileErrorCode.CAPTCHA_DUPLICATE);
                    assertThat(tex.getHttpStatus().value()).isEqualTo(409);
                });

        verify(httpClient, times(1)).send(any(), any());
    }

    @Test
    @DisplayName("Multiple simultaneous requests with same token allow at most one verification")
    void verify_ConcurrentSameToken_AllowsOnlyOne() throws Exception {
        String json = """
                {
                  "success": true,
                  "challenge_ts": "2026-12-01T09:59:55Z",
                  "hostname": "localhost",
                  "action": "create_booking"
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        int threads = 8;
        ExecutorService executor = Executors.newFixedThreadPool(threads);
        CountDownLatch ready = new CountDownLatch(threads);
        CountDownLatch start = new CountDownLatch(1);
        AtomicInteger successes = new AtomicInteger();
        List<TurnstileErrorCode> errors = Collections.synchronizedList(new ArrayList<>());

        for (int i = 0; i < threads; i++) {
            executor.submit(() -> {
                ready.countDown();
                try {
                    start.await();
                    service.verify("race-token-123", TurnstileAction.CREATE_BOOKING, "127.0.0.1");
                    successes.incrementAndGet();
                } catch (TurnstileVerificationException tex) {
                    errors.add(tex.getErrorCode());
                } catch (InterruptedException ignored) {
                    Thread.currentThread().interrupt();
                }
            });
        }

        ready.await();
        start.countDown();
        executor.shutdown();
        executor.awaitTermination(5, java.util.concurrent.TimeUnit.SECONDS);

        assertThat(successes.get()).isEqualTo(1);
        assertThat(errors).hasSize(threads - 1);
        assertThat(errors).containsOnly(TurnstileErrorCode.CAPTCHA_DUPLICATE);
        verify(httpClient, times(1)).send(any(), any());
    }

    @Test
    @DisplayName("Action mismatch throws CAPTCHA_ACTION_MISMATCH (403)")
    void verify_ActionMismatch_ThrowsActionMismatch() throws Exception {
        String json = """
                {
                  "success": true,
                  "challenge_ts": "2026-12-01T09:59:50Z",
                  "hostname": "localhost",
                  "action": "login"
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        assertThatThrownBy(() -> service.verify("wrong-action-token", TurnstileAction.CREATE_BOOKING, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .satisfies(ex -> {
                    var tex = (TurnstileVerificationException) ex;
                    assertThat(tex.getErrorCode()).isEqualTo(TurnstileErrorCode.CAPTCHA_ACTION_MISMATCH);
                    assertThat(tex.getHttpStatus().value()).isEqualTo(403);
                });
    }

    @Test
    @DisplayName("Hostname mismatch throws CAPTCHA_HOSTNAME_MISMATCH (403)")
    void verify_HostnameMismatch_ThrowsHostnameMismatch() throws Exception {
        String json = """
                {
                  "success": true,
                  "challenge_ts": "2026-12-01T09:59:50Z",
                  "hostname": "evil.attacker.example",
                  "action": "login"
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        assertThatThrownBy(() -> service.verify("wrong-host-token", TurnstileAction.LOGIN, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .satisfies(ex -> {
                    var tex = (TurnstileVerificationException) ex;
                    assertThat(tex.getErrorCode()).isEqualTo(TurnstileErrorCode.CAPTCHA_HOSTNAME_MISMATCH);
                    assertThat(tex.getHttpStatus().value()).isEqualTo(403);
                });
    }

    @Test
    @DisplayName("Cloudflare timeout retries once with same idempotency_key then fails closed with 503")
    void verify_Timeout_RetriesWithSameIdempotencyKeyAndFailsClosed() throws Exception {
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenThrow(new HttpTimeoutException("timed out"));

        assertThatThrownBy(() -> service.verify("timeout-token", TurnstileAction.LOGIN, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .satisfies(ex -> {
                    var tex = (TurnstileVerificationException) ex;
                    assertThat(tex.getErrorCode()).isEqualTo(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
                    assertThat(tex.getHttpStatus().value()).isEqualTo(503);
                });

        ArgumentCaptor<HttpRequest> captor = ArgumentCaptor.forClass(HttpRequest.class);
        verify(httpClient, times(2)).send(captor.capture(), any());
        assertThat(readBody(captor.getAllValues().get(0)))
                .isEqualTo(readBody(captor.getAllValues().get(1)));
    }

    @Test
    @DisplayName("Cloudflare 5xx or malformed JSON fails closed with CAPTCHA_SERVICE_UNAVAILABLE (503)")
    void verify_ServiceUnavailableAndMalformedJson_FailsClosed() throws Exception {
        var errResponse = jsonResponse(502, "Bad Gateway");
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(errResponse);

        assertThatThrownBy(() -> service.verify("http502-token", TurnstileAction.REGISTER, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);

        var malformedResponse = jsonResponse(200, "{not-valid-json");
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(malformedResponse);

        assertThatThrownBy(() -> service.verify("malformed-json-token", TurnstileAction.REGISTER, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);

        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenThrow(new IOException("network reset"));

        assertThatThrownBy(() -> service.verify("io-error-token", TurnstileAction.REGISTER, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
    }

    @Test
    @DisplayName("Spoofed X-Forwarded-For header is ignored when trustProxyHeaders is false")
    void verify_SpoofedIpHeadersIgnoredByDefault() throws Exception {
        String json = """
                {
                  "success": true,
                  "challenge_ts": "2026-12-01T09:59:50Z",
                  "hostname": "localhost",
                  "action": "login"
                }
                """;
        var response = jsonResponse(200, json);
        when(httpClient.send(any(HttpRequest.class), any(HttpResponse.BodyHandler.class)))
                .thenReturn(response);

        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("198.51.100.7");
        request.addHeader("X-Forwarded-For", "1.2.3.4");
        request.addHeader("CF-Connecting-IP", "5.6.7.8");

        service.verify("ip-check-token", TurnstileAction.LOGIN, request);

        ArgumentCaptor<HttpRequest> captor = ArgumentCaptor.forClass(HttpRequest.class);
        verify(httpClient).send(captor.capture(), any());
        String decoded = URLDecoder.decode(readBody(captor.getValue()), StandardCharsets.UTF_8);
        assertThat(decoded).contains("remoteip=198.51.100.7");
        assertThat(decoded).doesNotContain("1.2.3.4").doesNotContain("5.6.7.8");
    }

    @Test
    @DisplayName("Production profile cannot disable Turnstile or use Cloudflare test keys or miss hostnames")
    void productionValidator_FailsFastOnUnsafeConfig() {
        MockEnvironment prodEnv = new MockEnvironment();
        prodEnv.setActiveProfiles("production");

        TurnstileProperties disabled = new TurnstileProperties();
        disabled.setEnabled(false);
        disabled.setSecretKey("real-secret");
        disabled.setAllowedHostnames("se31capstonenexspace.vercel.app");
        assertThatThrownBy(() -> new TurnstileConfigurationValidator(disabled, prodEnv).validate())
                .isInstanceOf(IllegalStateException.class)
                .hasMessageContaining("cannot be disabled");

        TurnstileProperties missingSecret = new TurnstileProperties();
        missingSecret.setEnabled(true);
        missingSecret.setAllowedHostnames("se31capstonenexspace.vercel.app");
        assertThatThrownBy(() -> new TurnstileConfigurationValidator(missingSecret, prodEnv).validate())
                .isInstanceOf(IllegalStateException.class)
                .hasMessageContaining("TURNSTILE_SECRET_KEY");

        TurnstileProperties testKey = new TurnstileProperties();
        testKey.setEnabled(true);
        testKey.setSecretKey("1x0000000000000000000000000000000AA");
        testKey.setAllowedHostnames("se31capstonenexspace.vercel.app");
        assertThatThrownBy(() -> new TurnstileConfigurationValidator(testKey, prodEnv).validate())
                .isInstanceOf(IllegalStateException.class)
                .hasMessageContaining("test secret keys");

        TurnstileProperties emptyHosts = new TurnstileProperties();
        emptyHosts.setEnabled(true);
        emptyHosts.setSecretKey("real-secret");
        assertThatThrownBy(() -> new TurnstileConfigurationValidator(emptyHosts, prodEnv).validate())
                .isInstanceOf(IllegalStateException.class)
                .hasMessageContaining("TURNSTILE_ALLOWED_HOSTNAMES");

        TurnstileVerificationServiceImpl prodService = new TurnstileVerificationServiceImpl(
                disabled, objectMapper, prodEnv, httpClient, fixedClock);
        assertThatThrownBy(() -> prodService.verify("any", TurnstileAction.LOGIN, "127.0.0.1"))
                .isInstanceOf(TurnstileVerificationException.class)
                .extracting("errorCode").isEqualTo(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
    }

    @Test
    @DisplayName("TurnstileProperties.toString redacts secretKey")
    void properties_ToStringRedactsSecret() {
        properties.setSecretKey("super-sensitive-secret-value");
        assertThat(properties.toString())
                .contains("***REDACTED***")
                .doesNotContain("super-sensitive-secret-value");
    }
}
