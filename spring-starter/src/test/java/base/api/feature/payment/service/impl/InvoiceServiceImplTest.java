package base.api.feature.payment.service.impl;

import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.payment.dto.response.InvoiceResponseDTO;
import base.api.feature.payment.repository.IPaymentTransactionRepository;
import base.api.shared.config.EmailService;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.booking.BookingModel;
import base.api.shared.entity.payment.PaymentTransactionModel;
import base.api.shared.entity.resource.BookableResourceModel;
import base.api.shared.entity.workspace.WorkspaceModel;
import base.api.shared.enums.BookingStatus;
import base.api.shared.enums.PaymentStatus;
import base.api.shared.enums.PriceType;
import base.api.shared.exception.BadRequestException;
import base.api.shared.exception.NotFoundException;
import org.apache.pdfbox.Loader;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class InvoiceServiceImplTest {

    @Mock
    private IBookingRepository bookingRepository;

    @Mock
    private IPaymentTransactionRepository paymentTransactionRepository;

    @Mock
    private EmailService emailService;

    private InvoiceServiceImpl invoiceService;

    private UserModel customer;
    private WorkspaceModel workspace;
    private BookableResourceModel resource;
    private BookingModel booking;
    private PaymentTransactionModel transaction;

    @BeforeEach
    void setUp() {
        invoiceService = new InvoiceServiceImpl(bookingRepository, paymentTransactionRepository, emailService);
        ReflectionTestUtils.setField(invoiceService, "invoiceRootFolder", "nexspace/invoices");

        customer = new UserModel();
        customer.setId(100L);
        customer.setFirstName("Van A");
        customer.setLastName("Nguyen");
        customer.setEmail("vana@nexspace.vn");
        customer.setPhone("0901234567");

        workspace = new WorkspaceModel();
        workspace.setId(10L);
        workspace.setName("NexSpace Central");
        workspace.setAddress("123 Le Loi, Q1, HCMC");

        resource = new BookableResourceModel();
        resource.setId(50L);
        resource.setName("Hot Desk Deluxe #5");

        booking = new BookingModel();
        booking.setId(500L);
        booking.setBookingCode("NX-500-ABC");
        booking.setCustomer(customer);
        booking.setWorkspace(workspace);
        booking.setResource(resource);
        booking.setStatus(BookingStatus.CONFIRMED);
        booking.setPartySize(2);
        booking.setFinalPrice(BigDecimal.valueOf(250000));
        booking.setStartTime(LocalDateTime.of(2026, 11, 15, 9, 0));
        booking.setEndTime(LocalDateTime.of(2026, 11, 15, 17, 0));
        booking.setQrTokenHash("NXQR-HASH-500");
        booking.setCreatedAt(LocalDateTime.of(2026, 11, 11, 10, 0));

        transaction = new PaymentTransactionModel();
        transaction.setId(1L);
        transaction.setOrderCode(123456789L);
        transaction.setBooking(booking);
        transaction.setAmount(BigDecimal.valueOf(250000));
        transaction.setReceivedAmount(BigDecimal.valueOf(250000));
        transaction.setStatus(PaymentStatus.SUCCESS);
        transaction.setGatewayTransactionId("MB99887766");
        transaction.setCreatedAt(LocalDateTime.of(2026, 11, 11, 10, 5));
    }

    @Test
    @DisplayName("generateInvoicePdf produces valid PDF bytes for confirmed booking")
    void generateInvoicePdf_success() {
        when(bookingRepository.findById(500L)).thenReturn(Optional.of(booking));
        when(paymentTransactionRepository.findTopByBookingIdOrderByCreatedAtDesc(500L)).thenReturn(Optional.of(transaction));

        byte[] pdfBytes = invoiceService.generateInvoicePdf(500L, 100L);

        assertThat(pdfBytes).isNotNull();
        assertThat(pdfBytes.length).isGreaterThan(100);
        // PDF magic header %PDF
        String header = new String(pdfBytes, 0, 4);
        assertThat(header).isEqualTo("%PDF");
    }

    @Test
    @DisplayName("generateInvoicePdf throws NotFoundException when booking not found or ownership mismatch")
    void generateInvoicePdf_unauthorizedOrNotFound() {
        when(bookingRepository.findById(500L)).thenReturn(Optional.of(booking));

        // Actor 999 is neither customer nor admin
        assertThatThrownBy(() -> invoiceService.generateInvoicePdf(500L, 999L))
                .isInstanceOf(NotFoundException.class)
                .hasMessageContaining("Đơn đặt chỗ không tồn tại với ID: 500");
    }

    @Test
    @DisplayName("generateInvoicePdf throws BadRequestException when booking is PENDING_PAYMENT")
    void generateInvoicePdf_pendingPayment() {
        booking.setStatus(BookingStatus.PENDING_PAYMENT);
        when(bookingRepository.findById(500L)).thenReturn(Optional.of(booking));

        assertThatThrownBy(() -> invoiceService.generateInvoicePdf(500L, 100L))
                .isInstanceOf(BadRequestException.class)
                .hasMessageContaining("Đơn đặt chỗ chưa được thanh toán thành công, không thể xuất hóa đơn");
    }

    @Test
    @DisplayName("getOrCreateInvoice returns invoice DTO with proper details")
    void getOrCreateInvoice_success() {
        when(bookingRepository.findById(500L)).thenReturn(Optional.of(booking));
        when(paymentTransactionRepository.findTopByBookingIdOrderByCreatedAtDesc(500L)).thenReturn(Optional.of(transaction));

        InvoiceResponseDTO result = invoiceService.getOrCreateInvoice(500L, 100L);

        assertThat(result).isNotNull();
        assertThat(result.getBookingId()).isEqualTo(500L);
        assertThat(result.getBookingCode()).isEqualTo("NX-500-ABC");
        assertThat(result.getTotalAmount()).isEqualByComparingTo(BigDecimal.valueOf(250000));
        assertThat(result.getStatus()).isEqualTo("CONFIRMED");
        assertThat(result.getInvoiceUrl()).isNotBlank();
    }

    @Test
    @DisplayName("generateInvoicePdf preserves Vietnamese diacritics, fits 1 page, and renders breakdown")
    void generateInvoicePdf_preservesVietnameseDiacriticsAndBreakdown() throws Exception {
        customer.setFirstName("Nguyễn Thị");
        customer.setLastName("Hồng Nhung");
        customer.setEmail("hongnhung@nexspace.sbs");
        customer.setPhone("0912345678");

        workspace.setName("Không gian làm việc NexSpace Quận 1");
        workspace.setAddress("68 Nguyễn Huệ");
        workspace.setDistrict("Phường Bến Nghé, Quận 1");
        workspace.setCity("TP. Hồ Chí Minh");
        workspace.setSupportPhone("028 3822 9999");

        resource.setName("Phòng họp Sáng Tạo");
        resource.setLabel("MR-02");
        resource.setZoneName("Tầng 5 - Khu yên tĩnh");

        booking.setPriceType(PriceType.HOURLY);
        booking.setBaseAmount(BigDecimal.valueOf(500000));
        booking.setSurchargeAmount(BigDecimal.valueOf(50000));
        booking.setAddonAmount(BigDecimal.valueOf(100000));
        booking.setDiscountAmount(BigDecimal.valueOf(75000));
        booking.setServiceFeeAmount(BigDecimal.valueOf(25000));
        booking.setTaxAmount(BigDecimal.valueOf(60000));
        booking.setFinalPrice(BigDecimal.valueOf(660000));

        transaction.setReceivedAmount(BigDecimal.valueOf(660000));
        transaction.setPaidAt(LocalDateTime.of(2026, 11, 15, 8, 30));

        when(bookingRepository.findById(500L)).thenReturn(Optional.of(booking));
        when(paymentTransactionRepository.findTopByBookingIdOrderByCreatedAtDesc(500L)).thenReturn(Optional.of(transaction));

        byte[] pdfBytes = invoiceService.generateInvoicePdf(500L, 100L);

        try (PDDocument pdf = Loader.loadPDF(pdfBytes)) {
            assertThat(pdf.getNumberOfPages()).isEqualTo(1);
            String extractedText = new PDFTextStripper().getText(pdf);

            assertThat(extractedText).contains("HÓA ĐƠN ĐIỆN TỬ");
            assertThat(extractedText).contains("ĐÃ THANH TOÁN");
            assertThat(extractedText).contains("Nguyễn Thị Hồng Nhung");
            assertThat(extractedText).contains("Không gian làm việc NexSpace Quận 1");
            assertThat(extractedText).contains("Phường Bến Nghé");
            assertThat(extractedText).contains("Quận 1");
            assertThat(extractedText).contains("TP. Hồ Chí Minh");
            assertThat(extractedText).contains("Phòng họp Sáng Tạo");
            assertThat(extractedText).contains("TỔNG THANH TOÁN");
            assertThat(extractedText).contains("Giảm giá");
            assertThat(extractedText).contains("Thuế VAT");
            assertThat(extractedText).contains("VNĐ");
            assertThat(extractedText).contains("nexspace.sbs");
        }
    }

    @Test
    @DisplayName("generateInvoicePdf handles null optional fields, null tx, and CANCELLED status")
    void generateInvoicePdf_handlesNullOptionalFieldsAndCancelledStatus() throws Exception {
        customer.setFirstName(null);
        customer.setLastName(null);
        customer.setUserName("khachhang01");
        customer.setPhone(null);

        workspace.setName(null);
        workspace.setAddress("120 Cầu Giấy");
        workspace.setDistrict(null);
        workspace.setCity("Hà Nội");
        workspace.setSupportPhone(null);

        resource.setName(null);
        resource.setLabel("Bàn đơn B-12");
        resource.setZoneName(null);

        booking.setBaseAmount(null);
        booking.setPriceType(null);
        booking.setQrTokenHash(null);
        booking.setStartTime(LocalDateTime.of(2026, 11, 15, 9, 0));
        booking.setEndTime(LocalDateTime.of(2026, 11, 16, 17, 0));

        // 1. Null transaction fallback
        when(bookingRepository.findById(500L)).thenReturn(Optional.of(booking));
        when(paymentTransactionRepository.findTopByBookingIdOrderByCreatedAtDesc(500L)).thenReturn(Optional.empty());

        byte[] noTxPdf = invoiceService.generateInvoicePdf(500L, 100L);
        try (PDDocument pdf = Loader.loadPDF(noTxPdf)) {
            assertThat(pdf.getNumberOfPages()).isEqualTo(1);
            String text = new PDFTextStripper().getText(pdf);
            assertThat(text).contains("khachhang01");
            assertThat(text).contains("Bàn đơn B-12");
            assertThat(text).contains("INV-500");
            assertThat(text).doesNotContain("null");
        }

        // 2. Cancelled booking/transaction status badge
        booking.setStatus(BookingStatus.CANCELLED);
        transaction.setStatus(PaymentStatus.CANCELLED);
        when(paymentTransactionRepository.findTopByBookingIdOrderByCreatedAtDesc(500L)).thenReturn(Optional.of(transaction));

        byte[] cancelledPdf = invoiceService.generateInvoicePdf(500L, 100L);
        try (PDDocument pdf = Loader.loadPDF(cancelledPdf)) {
            assertThat(pdf.getNumberOfPages()).isEqualTo(1);
            String text = new PDFTextStripper().getText(pdf);
            assertThat(text).contains("ĐÃ HỦY");
        }
    }
}
