package base.api.shared.controller;

import base.api.shared.config.SecurityConfig;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.util.Arrays;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.aMapWithSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

class HealthControllerTest {

    @Test
    @DisplayName("GET /api/health returns 200 UP without leaking sensitive metadata")
    void healthEndpoint_ReturnsMinimalUpPayload() throws Exception {
        MockMvc mockMvc = MockMvcBuilders.standaloneSetup(new HealthController()).build();

        mockMvc.perform(get("/api/health"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.statusCode").value(200))
                .andExpect(jsonPath("$.message").value("OK"))
                .andExpect(jsonPath("$.data", aMapWithSize(1)))
                .andExpect(jsonPath("$.data.status").value("UP"));
    }

    @Test
    @DisplayName("/api/health is registered in SecurityConfig public and no-JWT allowlists")
    void securityConfig_ExposesHealthEndpointWithoutAuth() {
        assertThat(Arrays.asList(SecurityConfig.PUBLIC_ENDPOINTS)).contains("/api/health");
        assertThat(Arrays.asList(SecurityConfig.STRICT_NO_JWT_ENDPOINTS)).contains("/api/health");
    }
}
