package base.api.feature.personalization.controller;

import base.api.feature.personalization.dto.response.FavoriteToggleResponseDto;
import base.api.feature.personalization.dto.response.FavoriteWorkspaceDto;
import base.api.feature.personalization.service.IFavoriteWorkspaceService;
import base.api.shared.base.BaseAPIController;
import base.api.shared.dto.ApiResponse;
import base.api.shared.dto.PageRequestDTO;
import base.api.shared.dto.PageResponseDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.http.CacheControl;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * Controller quản lý danh sách không gian làm việc yêu thích của khách hàng (Favorite Workspaces).
 * Sử dụng thao tác PUT/DELETE idempotent theo tài khoản đã xác thực từ JWT.
 */
@RestController
@RequestMapping({"/api/v1/customer/favorites", "/api/customer/favorites"})
@PreAuthorize("hasRole('USER')")
@RequiredArgsConstructor
@Tag(name = "Customer - Favorites", description = "Quản lý danh sách không gian làm việc yêu thích của khách hàng")
public class CustomerFavoriteController extends BaseAPIController {

    private final IFavoriteWorkspaceService favoriteWorkspaceService;

    @GetMapping
    @Operation(summary = "Lấy danh sách workspace yêu thích", description = "Trả về danh sách các không gian làm việc đang hoạt động mà khách hàng đã gắn tim (có phân trang)")
    public ResponseEntity<ApiResponse<PageResponseDTO<FavoriteWorkspaceDto>>> getMyFavorites(
            @ModelAttribute PageRequestDTO pageRequest) {
        Long actorId = getCurrentUserId();
        Page<FavoriteWorkspaceDto> page = favoriteWorkspaceService.getMyFavorites(actorId, pageRequest);
        return ResponseEntity.ok()
                .header(HttpHeaders.CACHE_CONTROL, CacheControl.noStore().cachePrivate().getHeaderValue())
                .body(new ApiResponse<>(true, PageResponseDTO.from(page), "Lấy danh sách không gian yêu thích thành công", 200, null));
    }

    @GetMapping("/ids")
    @Operation(summary = "Lấy danh sách ID workspace yêu thích", description = "Trả về danh sách ID các không gian đang khả dụng mà khách hàng đã thả tim để đồng bộ biểu tượng trái tim")
    public ResponseEntity<ApiResponse<List<Long>>> getMyFavoriteWorkspaceIds() {
        Long actorId = getCurrentUserId();
        List<Long> ids = favoriteWorkspaceService.getMyFavoriteWorkspaceIds(actorId);
        return ResponseEntity.ok()
                .header(HttpHeaders.CACHE_CONTROL, CacheControl.noStore().cachePrivate().getHeaderValue())
                .body(new ApiResponse<>(true, ids, "Lấy danh sách ID không gian yêu thích thành công", 200, null));
    }

    @PutMapping("/{workspaceId}")
    @Operation(summary = "Thêm workspace vào danh sách yêu thích", description = "Gắn tim lưu không gian làm việc (idempotent — gọi lặp lại không tạo bản ghi trùng)")
    public ResponseEntity<ApiResponse<FavoriteToggleResponseDto>> addFavorite(
            @PathVariable("workspaceId") Long workspaceId) {
        Long actorId = getCurrentUserId();
        FavoriteToggleResponseDto data = favoriteWorkspaceService.addFavorite(actorId, workspaceId);
        return success(data, "Đã thêm không gian vào danh sách yêu thích");
    }

    @DeleteMapping("/{workspaceId}")
    @Operation(summary = "Bỏ workspace khỏi danh sách yêu thích", description = "Gỡ tim khỏi không gian làm việc (idempotent — gọi lặp lại vẫn trả về trạng thái chưa yêu thích)")
    public ResponseEntity<ApiResponse<FavoriteToggleResponseDto>> removeFavorite(
            @PathVariable("workspaceId") Long workspaceId) {
        Long actorId = getCurrentUserId();
        FavoriteToggleResponseDto data = favoriteWorkspaceService.removeFavorite(actorId, workspaceId);
        return success(data, "Đã xóa không gian khỏi danh sách yêu thích");
    }
}

