package base.api.feature.organizer.service;

/** Immutable private PDF snapshot carried past commit without accessing managed entities. */
public record OrganizerContractAttachment(String filename, byte[] pdf) {
    public OrganizerContractAttachment { pdf = pdf.clone(); }
    @Override public byte[] pdf() { return pdf.clone(); }
    @Override public String toString() { return "OrganizerContractAttachment[private PDF]"; }
}
