package base.api.feature.organizer.service;

import base.api.feature.auth.dto.response.AuthResponse;
import base.api.feature.auth.mapper.UserMapper;
import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.organizer.dto.response.OrganizerContractSignResponse;
import base.api.shared.config.JwtUtil;
import base.api.shared.enums.UserRole;
import base.api.shared.exception.ConflictException;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Isolation;
import org.springframework.transaction.annotation.Transactional;

/** Commit the agreement, role upgrade and replacement session together without weakening OTP lockout. */
@Service
@RequiredArgsConstructor
public class OrganizerContractSigningService {
    private final OrganizerContractService contracts;
    private final IUserRepository users;
    private final JwtUtil jwt;

    @PreAuthorize("hasAnyRole('USER','ORGANIZER')")
    @Transactional(isolation = Isolation.READ_COMMITTED,
            noRollbackFor = OrganizerContractService.InvalidContractOtpException.class)
    public OrganizerContractSignResponse sign(Long actorId, Long contractId, String hash, String otp,
            boolean consent, boolean upgradeSession) {
        var contract = contracts.sign(actorId, contractId, hash, otp, consent);
        if (!"SIGNED".equals(contract.status())) throw new ConflictException("The agreement has not been signed");
        // An already-authenticated Organizer retry must not become an unlimited token-refresh endpoint.
        if (!upgradeSession) return new OrganizerContractSignResponse(contract, null);
        var actor = users.findById(actorId).orElseThrow(() -> new ConflictException("Account not found"));
        if (actor.getRole() != UserRole.ORGANIZER || !actor.isActive() || !actor.isVerified())
            throw new ConflictException("Organizer access could not be activated");
        String token = jwt.generateToken(actor);
        var session = new AuthResponse(token, "Bearer", jwt.extractExpiration(token), UserMapper.toDto(actor));
        return new OrganizerContractSignResponse(contract, session);
    }
}
