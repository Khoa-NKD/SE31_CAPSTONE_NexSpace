package base.api.shared.controller;

import base.api.shared.base.BaseAPIController;
import base.api.shared.dto.ApiResponse;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

/**
 * Endpoint kiểm tra sức khỏe tối giản cho nền tảng deploy (Render / Docker HEALTHCHECK).
 * Không yêu cầu JWT và không tiết lộ thông tin cấu hình hay hạ tầng nhạy cảm.
 */
@RestController
@RequestMapping("/api/health")
public class HealthController extends BaseAPIController {

    @GetMapping
    public ResponseEntity<ApiResponse<Map<String, String>>> health() {
        return success(Map.of("status", "UP"), "OK");
    }
}
