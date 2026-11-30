package base.api.feature.organizer.dto.response;

import base.api.feature.auth.dto.response.AuthResponse;

/** A role-upgrade session is returned only by signing, never by agreement queries. */
public record OrganizerContractSignResponse(OrganizerContractResponse contract, AuthResponse session) {
    @Override public String toString() {
        return "OrganizerContractSignResponse[session=REDACTED]";
    }
}
