package base.api.feature.organizer.controller;

import base.api.feature.organizer.dto.request.SubmitOrganizerApplicationRequest;
import base.api.feature.organizer.dto.request.SaveOrganizerDraftRequest;
import base.api.feature.organizer.dto.response.OrganizerApplicationDetailsResponse;
import base.api.feature.organizer.dto.response.OrganizerApplicationResponse;
import base.api.feature.organizer.service.OrganizerApplicationService;
import base.api.shared.base.BaseAPIController;
import base.api.shared.dto.ApiResponse;
import base.api.shared.security.turnstile.ITurnstileVerificationService;
import base.api.shared.security.turnstile.TurnstileAction;
import base.api.shared.security.turnstile.TurnstileTokenRequestDto;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import jakarta.validation.groups.Default;
import org.springframework.validation.annotation.Validated;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/organizer/applications")
@RequiredArgsConstructor
public class OrganizerApplicationController extends BaseAPIController {
    private final OrganizerApplicationService service;
    private final ITurnstileVerificationService turnstileVerificationService;

    public record RepresentativeNameRequest(@jakarta.validation.constraints.NotNull @jakarta.validation.constraints.Positive Long applicationId,
            @jakarta.validation.constraints.NotNull @jakarta.validation.constraints.Size(max = 100) String representativeName) {}

    @PreAuthorize("hasAnyRole('USER', 'ORGANIZER')")
    @PostMapping("/current/representative-name-check")
    public ResponseEntity<ApiResponse<OrganizerApplicationService.RepresentativeNameCheck>> checkRepresentativeName(
            @Valid @RequestBody RepresentativeNameRequest request) {
        return success(service.checkRepresentativeName(getCurrentUserId(), request.applicationId(), request.representativeName()));
    }

    @PreAuthorize("hasAnyRole('USER', 'ORGANIZER')")
    @PostMapping(consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<ApiResponse<OrganizerApplicationResponse>> submit(
            @Validated({Default.class, SubmitOrganizerApplicationRequest.Submission.class})
            @RequestPart("application") SubmitOrganizerApplicationRequest request,
            @RequestPart(value = "businessLicense", required = false) MultipartFile businessLicense,
            @RequestPart(value = "turnstileToken", required = false) String turnstileTokenPart,
            HttpServletRequest httpRequest) {
        String token = (request.turnstileToken() != null && !request.turnstileToken().isBlank())
                ? request.turnstileToken()
                : turnstileTokenPart;
        turnstileVerificationService.verify(token, TurnstileAction.ORGANIZER_REGISTRATION, httpRequest);
        return created(service.submit(getCurrentUserId(), request, businessLicense),
                "Application submitted successfully. Pending administrator review.");
    }

    @PreAuthorize("hasAnyRole('USER', 'ORGANIZER')")
    @GetMapping("/current")
    public ResponseEntity<ApiResponse<OrganizerApplicationDetailsResponse>> current() {
        return success(service.current(getCurrentUserId()));
    }

    @PreAuthorize("hasAnyRole('USER', 'ORGANIZER')")
    @GetMapping("/history")
    public ResponseEntity<ApiResponse<java.util.List<OrganizerApplicationDetailsResponse>>> history() {
        return success(service.history(getCurrentUserId()));
    }

    @PreAuthorize("hasAnyRole('USER', 'ORGANIZER')")
    @PostMapping("/draft")
    public ResponseEntity<ApiResponse<OrganizerApplicationDetailsResponse>> startDraft() {
        return success(service.startDraft(getCurrentUserId()), "Draft application is ready");
    }

    @PreAuthorize("hasAnyRole('USER', 'ORGANIZER')")
    @PutMapping(value = "/draft", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<OrganizerApplicationDetailsResponse>> saveDraft(
            @Valid @RequestBody SaveOrganizerDraftRequest request) {
        return success(service.saveDraft(getCurrentUserId(), request), "Draft application saved");
    }

    @PreAuthorize("hasAnyRole('USER', 'ORGANIZER')")
    @PostMapping("/submit")
    public ResponseEntity<ApiResponse<OrganizerApplicationResponse>> submitDraft(
            @RequestBody(required = false) TurnstileTokenRequestDto request,
            HttpServletRequest httpRequest) {
        String token = request != null ? request.turnstileToken() : null;
        turnstileVerificationService.verify(token, TurnstileAction.ORGANIZER_REGISTRATION, httpRequest);
        return success(service.submitDraft(getCurrentUserId()), "Application submitted successfully. Pending administrator review.");
    }
}
