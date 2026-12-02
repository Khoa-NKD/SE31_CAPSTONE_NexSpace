package base.api.feature.personalization.controller;

import base.api.feature.auth.service.ITokenRevocationService;
import base.api.feature.auth.service.impl.CustomUserDetailsService;
import base.api.feature.personalization.dto.response.FavoriteToggleResponseDto;
import base.api.feature.personalization.dto.response.FavoriteWorkspaceDto;
import base.api.feature.personalization.service.IFavoriteWorkspaceService;
import base.api.shared.config.JwtAuthenticationFilter;
import base.api.shared.config.JwtUtil;
import base.api.shared.config.SecurityConfig;
import base.api.shared.enums.BookingConfirmationMode;
import base.api.shared.enums.UserStatus;
import base.api.shared.enums.WorkspaceCategory;
import base.api.shared.entity.RoleModel;
import base.api.shared.entity.UserModel;
import base.api.shared.exception.BadRequestException;
import base.api.shared.exception.GlobalExceptionHandler;
import base.api.shared.exception.NotFoundException;
import base.api.shared.security.AuthUser;
import base.api.shared.security.CurrentUserProvider;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.data.domain.PageImpl;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

import static org.hamcrest.Matchers.containsString;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@WebMvcTest(value = CustomerFavoriteController.class, properties = "spring.profiles.active=test")
@Import({SecurityConfig.class, JwtAuthenticationFilter.class, CurrentUserProvider.class, GlobalExceptionHandler.class})
class CustomerFavoriteControllerTest {

    @Autowired private MockMvc mockMvc;

    @MockitoBean private IFavoriteWorkspaceService favoriteWorkspaceService;
    @MockitoBean private JwtUtil jwtUtil;
    @MockitoBean private CustomUserDetailsService customUserDetailsService;
    @MockitoBean private ITokenRevocationService tokenRevocationService;

    private AuthUser principal(Long id, String role) {
        UserModel account = new UserModel();
        account.setId(id);
        account.setUserName("user" + id);
        account.setStatus(UserStatus.ACTIVE);
        account.setRoleEntity(new RoleModel(role, role));
        return new AuthUser(account);
    }

    @Test
    @DisplayName("TC-SEC-01: Guest chưa đăng nhập bị chặn HTTP 401")
    void guestCannotAccessFavorites() throws Exception {
        mockMvc.perform(get("/api/v1/customer/favorites"))
                .andExpect(status().isUnauthorized());
        mockMvc.perform(put("/api/v1/customer/favorites/101"))
                .andExpect(status().isUnauthorized());
        mockMvc.perform(delete("/api/v1/customer/favorites/101"))
                .andExpect(status().isUnauthorized());
        verifyNoInteractions(favoriteWorkspaceService);
    }

    @Test
    @DisplayName("TC-SEC-02: ADMIN và ORGANIZER bị từ chối HTTP 403")
    void nonCustomerRolesAreForbidden() throws Exception {
        for (String role : List.of("ADMIN", "ORGANIZER")) {
            mockMvc.perform(get("/api/v1/customer/favorites").with(user(principal(2L, role))))
                    .andExpect(status().isForbidden());
            mockMvc.perform(put("/api/v1/customer/favorites/101").with(user(principal(2L, role))))
                    .andExpect(status().isForbidden());
            mockMvc.perform(delete("/api/v1/customer/favorites/101").with(user(principal(2L, role))))
                    .andExpect(status().isForbidden());
        }
        verifyNoInteractions(favoriteWorkspaceService);
    }

    @Test
    @DisplayName("GET /api/v1/customer/favorites - Trả phân trang chuẩn và Cache-Control private no-store")
    void getMyFavorites_Success() throws Exception {
        FavoriteWorkspaceDto dto = FavoriteWorkspaceDto.builder()
                .workspaceId(101L)
                .favoritedAt(LocalDateTime.of(2026, 12, 2, 8, 0))
                .name("NexSpace Central")
                .category(WorkspaceCategory.COWORKING_HUB)
                .district("Quận 1")
                .city("Hồ Chí Minh")
                .address("72 Lê Thánh Tôn")
                .bookingConfirmationMode(BookingConfirmationMode.INSTANT)
                .pricePerHour(BigDecimal.valueOf(50000))
                .rating(4.8)
                .reviewsCount(10L)
                .coverImageUrl("https://cdn.example/101.jpg")
                .build();

        when(favoriteWorkspaceService.getMyFavorites(eq(10L), any()))
                .thenReturn(new PageImpl<>(List.of(dto)));

        mockMvc.perform(get("/api/v1/customer/favorites").with(user(principal(10L, "USER"))))
                .andExpect(status().isOk())
                .andExpect(header().string("Cache-Control", containsString("no-store")))
                .andExpect(header().string("Cache-Control", containsString("private")))
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.content[0].workspaceId").value(101))
                .andExpect(jsonPath("$.data.listObjects[0].workspaceId").value(101))
                .andExpect(jsonPath("$.data.listObjects[0].name").value("NexSpace Central"));
    }

    @Test
    @DisplayName("GET /api/v1/customer/favorites/ids - Trả danh sách ID và Cache-Control private no-store")
    void getMyFavoriteIds_Success() throws Exception {
        when(favoriteWorkspaceService.getMyFavoriteWorkspaceIds(10L)).thenReturn(List.of(101L, 104L));

        mockMvc.perform(get("/api/v1/customer/favorites/ids").with(user(principal(10L, "USER"))))
                .andExpect(status().isOk())
                .andExpect(header().string("Cache-Control", containsString("no-store")))
                .andExpect(jsonPath("$.data[0]").value(101))
                .andExpect(jsonPath("$.data[1]").value(104));
    }

    @Test
    @DisplayName("PUT /api/v1/customer/favorites/{id} - Serialize đúng field JSON isFavorited=true")
    void addFavorite_SuccessAndExactJsonProperty() throws Exception {
        when(favoriteWorkspaceService.addFavorite(10L, 101L))
                .thenReturn(FavoriteToggleResponseDto.builder()
                        .workspaceId(101L)
                        .isFavorited(true)
                        .favoritedAt(LocalDateTime.of(2026, 12, 2, 8, 10))
                        .build());

        mockMvc.perform(put("/api/v1/customer/favorites/101").with(user(principal(10L, "USER"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.statusCode").value(200))
                .andExpect(jsonPath("$.data.workspaceId").value(101))
                .andExpect(jsonPath("$.data.isFavorited").value(true));

        verify(favoriteWorkspaceService).addFavorite(10L, 101L);
    }

    @Test
    @DisplayName("DELETE /api/v1/customer/favorites/{id} - Serialize đúng field JSON isFavorited=false")
    void removeFavorite_SuccessAndExactJsonProperty() throws Exception {
        when(favoriteWorkspaceService.removeFavorite(10L, 101L))
                .thenReturn(FavoriteToggleResponseDto.builder()
                        .workspaceId(101L)
                        .isFavorited(false)
                        .favoritedAt(null)
                        .build());

        mockMvc.perform(delete("/api/v1/customer/favorites/101").with(user(principal(10L, "USER"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.statusCode").value(200))
                .andExpect(jsonPath("$.data.workspaceId").value(101))
                .andExpect(jsonPath("$.data.isFavorited").value(false));

        verify(favoriteWorkspaceService).removeFavorite(10L, 101L);
    }

    @Test
    @DisplayName("Validation & NotFound - Trả 400 cho ID sai và 404 khi workspace không khả dụng")
    void errorHandling_BadRequestAndNotFound() throws Exception {
        when(favoriteWorkspaceService.addFavorite(10L, 0L))
                .thenThrow(new BadRequestException("ID không gian làm việc phải là số nguyên dương"));
        when(favoriteWorkspaceService.addFavorite(10L, 999L))
                .thenThrow(new NotFoundException("Không tìm thấy không gian làm việc hoặc không gian hiện không khả dụng"));

        mockMvc.perform(put("/api/v1/customer/favorites/0").with(user(principal(10L, "USER"))))
                .andExpect(status().isBadRequest());
        mockMvc.perform(put("/api/v1/customer/favorites/abc").with(user(principal(10L, "USER"))))
                .andExpect(status().isBadRequest());
        mockMvc.perform(put("/api/v1/customer/favorites/999").with(user(principal(10L, "USER"))))
                .andExpect(status().isNotFound());
    }
}

