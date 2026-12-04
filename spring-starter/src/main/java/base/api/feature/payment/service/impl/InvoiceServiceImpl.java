package base.api.feature.payment.service.impl;

import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.payment.dto.response.InvoiceResponseDTO;
import base.api.feature.payment.repository.IPaymentTransactionRepository;
import base.api.feature.payment.service.IInvoiceService;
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
import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import com.lowagie.text.Document;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.PageSize;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.BaseFont;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.awt.Color;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.text.Normalizer;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;

@Slf4j
@Service
@RequiredArgsConstructor
public class InvoiceServiceImpl implements IInvoiceService {

    private final IBookingRepository bookingRepository;
    private final IPaymentTransactionRepository paymentTransactionRepository;
    private final EmailService emailService;

    @Value("${cloudinary.cloud-name:}")
    private String cloudName;

    @Value("${cloudinary.api-key:}")
    private String apiKey;

    @Value("${cloudinary.api-secret:}")
    private String apiSecret;

    @Value("${cloudinary.folder.nexspace.invoices:nexspace/invoices}")
    private String invoiceRootFolder;

    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    private static final DateTimeFormatter DATE_ONLY_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter TIME_ONLY_FORMATTER = DateTimeFormatter.ofPattern("HH:mm");

    private static final Color COLOR_INDIGO = new Color(79, 70, 229);
    private static final Color COLOR_INDIGO_DARK = new Color(67, 56, 202);
    private static final Color COLOR_INDIGO_BG = new Color(238, 242, 255);
    private static final Color COLOR_INDIGO_BORDER = new Color(199, 210, 254);
    private static final Color COLOR_INK = new Color(15, 23, 42);
    private static final Color COLOR_BODY = new Color(51, 65, 85);
    private static final Color COLOR_MUTED = new Color(100, 116, 139);
    private static final Color COLOR_SURFACE = new Color(248, 250, 252);
    private static final Color COLOR_TABLE_HEADER_BG = new Color(241, 245, 249);
    private static final Color COLOR_BORDER = new Color(226, 232, 240);
    private static final Color COLOR_TABLE_HEADER_BORDER = new Color(203, 213, 225);

    private static final Color COLOR_EMERALD = new Color(4, 120, 87);
    private static final Color COLOR_EMERALD_BG = new Color(236, 253, 245);
    private static final Color COLOR_EMERALD_BORDER = new Color(167, 243, 208);

    private static final Color COLOR_AMBER = new Color(180, 83, 9);
    private static final Color COLOR_AMBER_BG = new Color(255, 251, 235);
    private static final Color COLOR_AMBER_BORDER = new Color(253, 230, 138);

    private static final Color COLOR_RED = new Color(185, 28, 28);
    private static final Color COLOR_RED_BG = new Color(254, 242, 242);
    private static final Color COLOR_RED_BORDER = new Color(254, 202, 202);

    private static volatile byte[] cachedFontBytes;

    @Override
    @Transactional(readOnly = true)
    public byte[] generateInvoicePdf(Long bookingId, Long actorId) {
        BookingModel booking = getValidatedBooking(bookingId, actorId);
        PaymentTransactionModel tx = paymentTransactionRepository.findTopByBookingIdOrderByCreatedAtDesc(bookingId)
                .orElse(null);

        return createPdfDocument(booking, tx);
    }

    @Override
    @Transactional
    public InvoiceResponseDTO getOrCreateInvoice(Long bookingId, Long actorId) {
        BookingModel booking = getValidatedBooking(bookingId, actorId);
        PaymentTransactionModel tx = paymentTransactionRepository.findTopByBookingIdOrderByCreatedAtDesc(bookingId)
                .orElse(null);

        byte[] pdfBytes = createPdfDocument(booking, tx);

        LocalDateTime now = LocalDateTime.now();
        String year = String.valueOf(now.getYear());
        String month = String.format("%02d", now.getMonthValue());
        String folder = invoiceRootFolder.replace("{year}", year).replace("{month}", month);
        if (!folder.contains(year)) {
            folder = folder + "/" + year + "/" + month;
        }

        String invoiceNumber = "INV-" + (tx != null ? tx.getOrderCode() : booking.getId());
        String secureUrl = null;

        if (isCloudinaryConfigured()) {
            try {
                Cloudinary cloudinary = new Cloudinary(ObjectUtils.asMap(
                        "cloud_name", cloudName.trim(),
                        "api_key", apiKey.trim(),
                        "api_secret", apiSecret.trim()
                ));

                log.info("Uploading invoice PDF to Cloudinary: folder={}, public_id=invoice_{}", folder, booking.getBookingCode());
                @SuppressWarnings("rawtypes")
                Map uploadResult = cloudinary.uploader().upload(pdfBytes, ObjectUtils.asMap(
                        "resource_type", "raw",
                        "folder", folder,
                        "public_id", "invoice_" + booking.getBookingCode(),
                        "overwrite", true
                ));

                secureUrl = (String) uploadResult.get("secure_url");
                log.info("Invoice uploaded successfully to Cloudinary: {}", secureUrl);
            } catch (Exception e) {
                log.error("Failed to upload invoice to Cloudinary: {}", e.getMessage(), e);
            }
        } else {
            log.warn("Cloudinary not configured; invoice PDF generated in-memory without remote upload");
        }

        if (!StringUtils.hasText(secureUrl)) {
            secureUrl = "/api/customer/bookings/" + booking.getId() + "/receipt/download";
        }

        BigDecimal amount = resolveTotalAmount(booking, tx);

        return InvoiceResponseDTO.builder()
                .bookingId(booking.getId())
                .bookingCode(booking.getBookingCode())
                .orderCode(tx != null ? tx.getOrderCode() : null)
                .invoiceNumber(invoiceNumber)
                .invoiceUrl(secureUrl)
                .totalAmount(amount)
                .currency("VND")
                .status(booking.getStatus().name())
                .issuedAt(now)
                .build();
    }

    private BookingModel getValidatedBooking(Long bookingId, Long actorId) {
        BookingModel booking = bookingRepository.findById(bookingId)
                .orElseThrow(() -> new NotFoundException("Đơn đặt chỗ không tồn tại với ID: " + bookingId));

        if (actorId != null && booking.getCustomer() != null && !booking.getCustomer().getId().equals(actorId)) {
            throw new NotFoundException("Đơn đặt chỗ không tồn tại với ID: " + bookingId);
        }

        if (booking.getStatus() == BookingStatus.PENDING_PAYMENT || booking.getStatus() == BookingStatus.EXPIRED) {
            throw new BadRequestException("Đơn đặt chỗ chưa được thanh toán thành công, không thể xuất hóa đơn");
        }

        return booking;
    }

    private byte[] createPdfDocument(BookingModel booking, PaymentTransactionModel tx) {
        try (ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            Document document = new Document(PageSize.A4, 40, 40, 32, 32);
            PdfWriter.getInstance(document, out);

            BaseFont baseFont = createVietnameseBaseFont();
            String orderCodeStr = (tx != null && tx.getOrderCode() != null)
                    ? String.valueOf(tx.getOrderCode())
                    : String.valueOf(booking.getId());
            String invoiceNumber = "INV-" + orderCodeStr;

            document.addTitle(nfc("Hóa đơn điện tử NexSpace - " + invoiceNumber));
            document.addAuthor("NexSpace");
            document.addSubject(nfc("Biên nhận thanh toán đặt chỗ"));
            document.open();

            Font fontBrand = new Font(baseFont, 22, Font.BOLD, COLOR_INDIGO);
            Font fontDocTitle = new Font(baseFont, 15, Font.BOLD, COLOR_INK);
            Font fontKicker = new Font(baseFont, 8.5f, Font.BOLD, COLOR_INDIGO);
            Font fontCardTitle = new Font(baseFont, 10.5f, Font.BOLD, COLOR_INK);
            Font fontBody = new Font(baseFont, 9.5f, Font.NORMAL, COLOR_BODY);
            Font fontBodyBold = new Font(baseFont, 9.5f, Font.BOLD, COLOR_INK);
            Font fontDiscount = new Font(baseFont, 9.5f, Font.BOLD, COLOR_EMERALD);
            Font fontMuted = new Font(baseFont, 9, Font.NORMAL, COLOR_MUTED);
            Font fontSmallMuted = new Font(baseFont, 8.5f, Font.NORMAL, COLOR_MUTED);
            Font fontTinyMuted = new Font(baseFont, 8, Font.NORMAL, COLOR_MUTED);
            Font fontTotalLabel = new Font(baseFont, 8.5f, Font.BOLD, COLOR_INDIGO_DARK);
            Font fontTotalValue = new Font(baseFont, 15, Font.BOLD, COLOR_INDIGO);

            // 1. Top Brand Bar
            addTopBrandBar(document);

            // 2. Header (Brand left | Invoice title, number, date, status pill right)
            addHeaderSection(document, booking, tx, invoiceNumber, baseFont, fontBrand, fontDocTitle, fontBodyBold, fontMuted, fontSmallMuted);
            addHorizontalDivider(document, 10f, 14f);

            // 3. Customer & Workspace Info Cards
            addInfoCardsSection(document, booking, fontKicker, fontCardTitle, fontBody, fontBodyBold);

            // 4. Service Details Table
            BigDecimal totalAmount = resolveTotalAmount(booking, tx);
            addDetailsSection(document, booking, totalAmount, fontKicker, fontBodyBold, fontBody, fontSmallMuted);

            // 5. Payment Metadata & Financial Summary
            addSummarySection(document, booking, tx, totalAmount, fontKicker, fontBody, fontBodyBold, fontDiscount, fontSmallMuted, fontTinyMuted, fontTotalLabel, fontTotalValue);

            // 6. Footer
            addFooterSection(document, fontSmallMuted);

            document.close();
            return out.toByteArray();
        } catch (Exception e) {
            log.error("Failed to generate invoice PDF for booking {}: {}", booking.getId(), e.getMessage(), e);
            throw new RuntimeException("Lỗi sinh hóa đơn PDF: " + e.getMessage(), e);
        }
    }

    private void addTopBrandBar(Document document) throws Exception {
        PdfPTable bar = new PdfPTable(1);
        bar.setWidthPercentage(100);
        bar.setSpacingAfter(14f);
        PdfPCell cell = new PdfPCell(new Phrase(" "));
        cell.setBorder(Rectangle.NO_BORDER);
        cell.setBackgroundColor(COLOR_INDIGO);
        cell.setFixedHeight(4f);
        cell.setPadding(0);
        bar.addCell(cell);
        document.add(bar);
    }

    private void addHeaderSection(
            Document document,
            BookingModel booking,
            PaymentTransactionModel tx,
            String invoiceNumber,
            BaseFont baseFont,
            Font fontBrand,
            Font fontDocTitle,
            Font fontBodyBold,
            Font fontMuted,
            Font fontSmallMuted) throws Exception {

        PdfPTable headerTable = new PdfPTable(2);
        headerTable.setWidthPercentage(100);
        headerTable.setWidths(new float[]{56f, 44f});

        PdfPCell leftCell = new PdfPCell();
        leftCell.setBorder(Rectangle.NO_BORDER);
        leftCell.setPadding(0);
        leftCell.addElement(paragraph("NEXSPACE", fontBrand, Element.ALIGN_LEFT, 24f, 3f));
        leftCell.addElement(paragraph("Nền tảng đặt không gian làm việc thông minh", fontMuted, Element.ALIGN_LEFT, 13f, 2f));
        leftCell.addElement(paragraph("nexspace305@gmail.com  |  https://nexspace.sbs", fontSmallMuted, Element.ALIGN_LEFT, 12f, 0f));
        headerTable.addCell(leftCell);

        LocalDateTime issuedDate = resolveIssuedDate(booking, tx);
        PdfPCell rightCell = new PdfPCell();
        rightCell.setBorder(Rectangle.NO_BORDER);
        rightCell.setPadding(0);
        rightCell.addElement(paragraph("HÓA ĐƠN ĐIỆN TỬ", fontDocTitle, Element.ALIGN_RIGHT, 18f, 3f));
        rightCell.addElement(paragraph("Số hóa đơn: " + invoiceNumber, fontBodyBold, Element.ALIGN_RIGHT, 13f, 2f));
        rightCell.addElement(paragraph("Ngày xuất: " + issuedDate.format(DATE_FORMATTER), fontMuted, Element.ALIGN_RIGHT, 13f, 6f));
        rightCell.addElement(createStatusPillTable(booking, tx, baseFont));
        headerTable.addCell(rightCell);

        document.add(headerTable);
    }

    private PdfPTable createStatusPillTable(BookingModel booking, PaymentTransactionModel tx, BaseFont baseFont) {
        String label = "ĐÃ THANH TOÁN";
        Color textColor = COLOR_EMERALD;
        Color bgColor = COLOR_EMERALD_BG;
        Color borderColor = COLOR_EMERALD_BORDER;

        if (booking.getStatus() == BookingStatus.CANCELLED
                || (tx != null && tx.getStatus() == PaymentStatus.CANCELLED)) {
            label = "ĐÃ HỦY";
            textColor = COLOR_RED;
            bgColor = COLOR_RED_BG;
            borderColor = COLOR_RED_BORDER;
        } else if (booking.getStatus() == BookingStatus.NO_SHOW) {
            label = "KHÔNG ĐẾN NHẬN CHỖ";
            textColor = COLOR_AMBER;
            bgColor = COLOR_AMBER_BG;
            borderColor = COLOR_AMBER_BORDER;
        }

        String normalized = nfc(label);
        Font badgeFont = new Font(baseFont, 8.5f, Font.BOLD, textColor);
        float textWidth = baseFont.getWidthPoint(normalized, 8.5f);

        PdfPTable pillTable = new PdfPTable(1);
        pillTable.setTotalWidth(textWidth + 22f);
        pillTable.setLockedWidth(true);
        pillTable.setHorizontalAlignment(Element.ALIGN_RIGHT);

        PdfPCell pillCell = new PdfPCell(new Phrase(normalized, badgeFont));
        pillCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        pillCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        pillCell.setBackgroundColor(bgColor);
        pillCell.setBorderColor(borderColor);
        pillCell.setBorderWidth(0.75f);
        pillCell.setPaddingTop(4f);
        pillCell.setPaddingBottom(5f);
        pillCell.setPaddingLeft(10f);
        pillCell.setPaddingRight(10f);
        pillTable.addCell(pillCell);
        return pillTable;
    }

    private void addInfoCardsSection(
            Document document,
            BookingModel booking,
            Font fontKicker,
            Font fontCardTitle,
            Font fontBody,
            Font fontBodyBold) throws Exception {

        PdfPTable infoTable = new PdfPTable(3);
        infoTable.setWidthPercentage(100);
        infoTable.setWidths(new float[]{48.5f, 3f, 48.5f});
        infoTable.setSpacingAfter(16f);

        PdfPCell customerCell = createInfoCardCell();
        customerCell.addElement(paragraph("THÔNG TIN KHÁCH HÀNG", fontKicker, Element.ALIGN_LEFT, 12f, 5f));
        customerCell.addElement(paragraph(resolveCustomerName(booking.getCustomer()), fontCardTitle, Element.ALIGN_LEFT, 14f, 4f));
        String customerEmail = booking.getCustomer() != null && StringUtils.hasText(booking.getCustomer().getEmail())
                ? booking.getCustomer().getEmail().trim()
                : "Chưa cập nhật";
        customerCell.addElement(paragraph("Email: " + customerEmail, fontBody, Element.ALIGN_LEFT, 14f, 2f));
        if (booking.getCustomer() != null && StringUtils.hasText(booking.getCustomer().getPhone())) {
            customerCell.addElement(paragraph("Điện thoại: " + booking.getCustomer().getPhone().trim(), fontBody, Element.ALIGN_LEFT, 14f, 2f));
        }
        String bookingCode = StringUtils.hasText(booking.getBookingCode()) ? booking.getBookingCode().trim() : String.valueOf(booking.getId());
        customerCell.addElement(paragraph("Mã đặt chỗ: #" + bookingCode, fontBodyBold, Element.ALIGN_LEFT, 14f, 0f));
        infoTable.addCell(customerCell);

        PdfPCell spacerCell = new PdfPCell();
        spacerCell.setBorder(Rectangle.NO_BORDER);
        infoTable.addCell(spacerCell);

        PdfPCell workspaceCell = createInfoCardCell();
        workspaceCell.addElement(paragraph("ĐỊA ĐIỂM SỬ DỤNG", fontKicker, Element.ALIGN_LEFT, 12f, 5f));
        String wsName = (booking.getWorkspace() != null && StringUtils.hasText(booking.getWorkspace().getName()))
                ? booking.getWorkspace().getName().trim()
                : "NexSpace Workspace";
        workspaceCell.addElement(paragraph(wsName, fontCardTitle, Element.ALIGN_LEFT, 14f, 4f));
        workspaceCell.addElement(paragraph("Địa chỉ: " + resolveWorkspaceAddress(booking.getWorkspace()), fontBody, Element.ALIGN_LEFT, 14f, 2f));
        if (booking.getWorkspace() != null && StringUtils.hasText(booking.getWorkspace().getSupportPhone())) {
            workspaceCell.addElement(paragraph("Liên hệ cơ sở: " + booking.getWorkspace().getSupportPhone().trim(), fontBody, Element.ALIGN_LEFT, 14f, 0f));
        }
        infoTable.addCell(workspaceCell);

        document.add(infoTable);
    }

    private PdfPCell createInfoCardCell() {
        PdfPCell cell = new PdfPCell();
        cell.setBackgroundColor(COLOR_SURFACE);
        cell.setBorderColor(COLOR_BORDER);
        cell.setBorderWidth(0.75f);
        cell.setPadding(11f);
        return cell;
    }

    private void addDetailsSection(
            Document document,
            BookingModel booking,
            BigDecimal totalAmount,
            Font fontKicker,
            Font fontBodyBold,
            Font fontBody,
            Font fontSmallMuted) throws Exception {

        document.add(paragraph("CHI TIẾT DỊCH VỤ", fontKicker, Element.ALIGN_LEFT, 12f, 6f));

        PdfPTable detailsTable = new PdfPTable(4);
        detailsTable.setWidthPercentage(100);
        detailsTable.setWidths(new float[]{42f, 26f, 12f, 20f});
        detailsTable.setSpacingAfter(16f);

        addDetailsHeaderCell(detailsTable, "Dịch vụ / Vị trí", fontBodyBold, Element.ALIGN_LEFT);
        addDetailsHeaderCell(detailsTable, "Thời gian sử dụng", fontBodyBold, Element.ALIGN_LEFT);
        addDetailsHeaderCell(detailsTable, "Số khách", fontBodyBold, Element.ALIGN_CENTER);
        addDetailsHeaderCell(detailsTable, "Thành tiền", fontBodyBold, Element.ALIGN_RIGHT);

        // Col 1: Resource name/label + zone & price type
        PdfPCell serviceCell = createDetailsDataCell();
        serviceCell.addElement(paragraph(resolveResourceTitle(booking.getResource()), fontBodyBold, Element.ALIGN_LEFT, 14f, 2f));
        String subMeta = resolveResourceSubMeta(booking);
        if (StringUtils.hasText(subMeta)) {
            serviceCell.addElement(paragraph(subMeta, fontSmallMuted, Element.ALIGN_LEFT, 12f, 0f));
        }
        detailsTable.addCell(serviceCell);

        // Col 2: Smart date/time range
        PdfPCell timeCell = createDetailsDataCell();
        addTimeRangeContent(timeCell, booking.getStartTime(), booking.getEndTime(), fontBodyBold, fontBody);
        detailsTable.addCell(timeCell);

        // Col 3: Party size
        PdfPCell partyCell = createDetailsDataCell();
        partyCell.addElement(paragraph(booking.getPartySize() + " người", fontBody, Element.ALIGN_CENTER, 14f, 0f));
        detailsTable.addCell(partyCell);

        // Col 4: Base line amount (or totalAmount when baseAmount absent)
        BigDecimal lineAmount = (booking.getBaseAmount() != null && booking.getBaseAmount().compareTo(BigDecimal.ZERO) > 0)
                ? booking.getBaseAmount()
                : totalAmount;
        PdfPCell amountCell = createDetailsDataCell();
        amountCell.addElement(paragraph(formatCurrency(lineAmount) + " VNĐ", fontBodyBold, Element.ALIGN_RIGHT, 14f, 0f));
        detailsTable.addCell(amountCell);

        document.add(detailsTable);
    }

    private void addDetailsHeaderCell(PdfPTable table, String text, Font font, int alignment) {
        PdfPCell cell = new PdfPCell();
        cell.setBackgroundColor(COLOR_TABLE_HEADER_BG);
        cell.setBorder(Rectangle.BOTTOM);
        cell.setBorderColorBottom(COLOR_TABLE_HEADER_BORDER);
        cell.setBorderWidthBottom(0.75f);
        cell.setPadding(8f);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.addElement(paragraph(text, font, alignment, 13f, 0f));
        table.addCell(cell);
    }

    private PdfPCell createDetailsDataCell() {
        PdfPCell cell = new PdfPCell();
        cell.setBorder(Rectangle.BOTTOM);
        cell.setBorderColorBottom(COLOR_BORDER);
        cell.setBorderWidthBottom(0.75f);
        cell.setPaddingTop(10f);
        cell.setPaddingBottom(10f);
        cell.setPaddingLeft(8f);
        cell.setPaddingRight(8f);
        cell.setVerticalAlignment(Element.ALIGN_TOP);
        return cell;
    }

    private void addTimeRangeContent(
            PdfPCell cell,
            LocalDateTime startTime,
            LocalDateTime endTime,
            Font fontBold,
            Font fontBody) {

        if (startTime == null && endTime == null) {
            cell.addElement(paragraph("Chưa cập nhật", fontBody, Element.ALIGN_LEFT, 14f, 0f));
            return;
        }
        if (startTime != null && endTime != null && startTime.toLocalDate().equals(endTime.toLocalDate())) {
            cell.addElement(paragraph(startTime.format(DATE_ONLY_FORMATTER), fontBold, Element.ALIGN_LEFT, 14f, 2f));
            cell.addElement(paragraph(startTime.format(TIME_ONLY_FORMATTER) + " – " + endTime.format(TIME_ONLY_FORMATTER), fontBody, Element.ALIGN_LEFT, 13f, 0f));
            return;
        }
        if (startTime != null) {
            cell.addElement(paragraph(startTime.format(DATE_FORMATTER), fontBody, Element.ALIGN_LEFT, 14f, 2f));
        }
        if (endTime != null) {
            cell.addElement(paragraph("→ " + endTime.format(DATE_FORMATTER), fontBody, Element.ALIGN_LEFT, 13f, 0f));
        }
    }

    private void addSummarySection(
            Document document,
            BookingModel booking,
            PaymentTransactionModel tx,
            BigDecimal totalAmount,
            Font fontKicker,
            Font fontBody,
            Font fontBodyBold,
            Font fontDiscount,
            Font fontSmallMuted,
            Font fontTinyMuted,
            Font fontTotalLabel,
            Font fontTotalValue) throws Exception {

        PdfPTable summaryTable = new PdfPTable(3);
        summaryTable.setWidthPercentage(100);
        summaryTable.setWidths(new float[]{51f, 3f, 46f});
        summaryTable.setSpacingAfter(18f);

        // Left: Payment details box
        PdfPCell paymentInfoCell = createInfoCardCell();
        paymentInfoCell.setPadding(10f);
        paymentInfoCell.addElement(paragraph("THÔNG TIN THANH TOÁN", fontKicker, Element.ALIGN_LEFT, 12f, 5f));
        paymentInfoCell.addElement(paragraph("Phương thức: PayOS (VietQR Napas 24/7)", fontBodyBold, Element.ALIGN_LEFT, 14f, 2f));
        if (tx != null && tx.getOrderCode() != null) {
            paymentInfoCell.addElement(paragraph("Mã đơn thanh toán: " + tx.getOrderCode(), fontBody, Element.ALIGN_LEFT, 13.5f, 2f));
        }
        if (tx != null && StringUtils.hasText(tx.getGatewayTransactionId())) {
            paymentInfoCell.addElement(paragraph("Mã giao dịch NH: " + tx.getGatewayTransactionId().trim(), fontBody, Element.ALIGN_LEFT, 13.5f, 2f));
        }
        if (tx != null && tx.getPaidAt() != null) {
            paymentInfoCell.addElement(paragraph("Thời gian thanh toán: " + tx.getPaidAt().format(DATE_FORMATTER), fontBody, Element.ALIGN_LEFT, 13.5f, 2f));
        }
        if (StringUtils.hasText(booking.getQrTokenHash())) {
            paymentInfoCell.addElement(paragraph("Mã check-in: " + booking.getQrTokenHash().trim(), fontSmallMuted, Element.ALIGN_LEFT, 12.5f, 0f));
        }
        summaryTable.addCell(paymentInfoCell);

        PdfPCell spacerCell = new PdfPCell();
        spacerCell.setBorder(Rectangle.NO_BORDER);
        summaryTable.addCell(spacerCell);

        // Right: Breakdown (if applicable) + Total Box
        PdfPCell rightWrapper = new PdfPCell();
        rightWrapper.setBorder(Rectangle.NO_BORDER);
        rightWrapper.setPadding(0);

        if (hasBreakdownDetails(booking)) {
            PdfPTable breakdownTable = new PdfPTable(2);
            breakdownTable.setWidthPercentage(100);
            breakdownTable.setWidths(new float[]{55f, 45f});
            breakdownTable.setSpacingAfter(8f);

            addBreakdownRow(breakdownTable, "Giá cơ bản", formatCurrency(booking.getBaseAmount()) + " VNĐ", fontBody, fontBody);
            if (isPositive(booking.getSurchargeAmount())) {
                addBreakdownRow(breakdownTable, "Phụ thu", "+" + formatCurrency(booking.getSurchargeAmount()) + " VNĐ", fontBody, fontBody);
            }
            if (isPositive(booking.getAddonAmount())) {
                addBreakdownRow(breakdownTable, "Dịch vụ đi kèm", "+" + formatCurrency(booking.getAddonAmount()) + " VNĐ", fontBody, fontBody);
            }
            if (isPositive(booking.getDiscountAmount())) {
                addBreakdownRow(breakdownTable, "Giảm giá", "-" + formatCurrency(booking.getDiscountAmount()) + " VNĐ", fontBody, fontDiscount);
            }
            if (isPositive(booking.getServiceFeeAmount())) {
                addBreakdownRow(breakdownTable, "Phí dịch vụ", "+" + formatCurrency(booking.getServiceFeeAmount()) + " VNĐ", fontBody, fontBody);
            }
            if (isPositive(booking.getTaxAmount())) {
                addBreakdownRow(breakdownTable, "Thuế VAT", "+" + formatCurrency(booking.getTaxAmount()) + " VNĐ", fontBody, fontBody);
            }
            rightWrapper.addElement(breakdownTable);
        }

        PdfPTable totalCard = new PdfPTable(1);
        totalCard.setWidthPercentage(100);
        PdfPCell totalCell = new PdfPCell();
        totalCell.setBackgroundColor(COLOR_INDIGO_BG);
        totalCell.setBorderColor(COLOR_INDIGO_BORDER);
        totalCell.setBorderWidth(1f);
        totalCell.setPadding(11f);
        totalCell.addElement(paragraph("TỔNG THANH TOÁN", fontTotalLabel, Element.ALIGN_RIGHT, 12f, 4f));
        totalCell.addElement(paragraph(formatCurrency(totalAmount) + " VNĐ", fontTotalValue, Element.ALIGN_RIGHT, 18f, 3f));
        totalCell.addElement(paragraph("Đã bao gồm thuế và phí (nếu có)", fontTinyMuted, Element.ALIGN_RIGHT, 11f, 0f));
        totalCard.addCell(totalCell);
        rightWrapper.addElement(totalCard);

        summaryTable.addCell(rightWrapper);
        document.add(summaryTable);
    }

    private void addBreakdownRow(PdfPTable table, String label, String value, Font labelFont, Font valueFont) {
        PdfPCell left = new PdfPCell();
        left.setBorder(Rectangle.NO_BORDER);
        left.setPaddingTop(2f);
        left.setPaddingBottom(2f);
        left.setPaddingLeft(0);
        left.setPaddingRight(4f);
        left.addElement(paragraph(label, labelFont, Element.ALIGN_LEFT, 13f, 0f));
        table.addCell(left);

        PdfPCell right = new PdfPCell();
        right.setBorder(Rectangle.NO_BORDER);
        right.setPaddingTop(2f);
        right.setPaddingBottom(2f);
        right.setPaddingLeft(4f);
        right.setPaddingRight(0);
        right.addElement(paragraph(value, valueFont, Element.ALIGN_RIGHT, 13f, 0f));
        table.addCell(right);
    }

    private void addFooterSection(Document document, Font fontSmallMuted) throws Exception {
        addHorizontalDivider(document, 4f, 10f);
        document.add(paragraph("Cảm ơn quý khách đã lựa chọn NexSpace!", fontSmallMuted, Element.ALIGN_CENTER, 13f, 2f));
        document.add(paragraph("Hóa đơn điện tử này có giá trị xác nhận giao dịch thanh toán và đặt chỗ chính thức.", fontSmallMuted, Element.ALIGN_CENTER, 13f, 2f));
        document.add(paragraph("Hỗ trợ: nexspace305@gmail.com  |  https://nexspace.sbs", fontSmallMuted, Element.ALIGN_CENTER, 12f, 0f));
    }

    private void addHorizontalDivider(Document document, float spacingBefore, float spacingAfter) throws Exception {
        PdfPTable divider = new PdfPTable(1);
        divider.setWidthPercentage(100);
        divider.setSpacingBefore(spacingBefore);
        divider.setSpacingAfter(spacingAfter);
        PdfPCell cell = new PdfPCell(new Phrase(""));
        cell.setBorder(Rectangle.BOTTOM);
        cell.setBorderColorBottom(COLOR_BORDER);
        cell.setBorderWidthBottom(0.75f);
        cell.setFixedHeight(1f);
        cell.setPadding(0);
        divider.addCell(cell);
        document.add(divider);
    }

    private Paragraph paragraph(String text, Font font, int alignment, float leading, float spacingAfter) {
        Paragraph p = new Paragraph(leading, nfc(text), font);
        p.setAlignment(alignment);
        p.setSpacingAfter(spacingAfter);
        return p;
    }

    private BigDecimal resolveTotalAmount(BookingModel booking, PaymentTransactionModel tx) {
        if (tx != null && tx.getReceivedAmount() != null) {
            return tx.getReceivedAmount();
        }
        return booking.getFinalPrice() != null ? booking.getFinalPrice() : BigDecimal.ZERO;
    }

    private LocalDateTime resolveIssuedDate(BookingModel booking, PaymentTransactionModel tx) {
        if (tx != null && tx.getPaidAt() != null) {
            return tx.getPaidAt();
        }
        if (booking.getCreatedAt() != null) {
            return booking.getCreatedAt();
        }
        return LocalDateTime.now();
    }

    private String resolveCustomerName(UserModel customer) {
        if (customer == null) {
            return "Khách hàng";
        }
        String fullName = customer.getFullName();
        if (StringUtils.hasText(fullName)) {
            return fullName.trim();
        }
        if (StringUtils.hasText(customer.getUserName())) {
            return customer.getUserName().trim();
        }
        return "Khách hàng";
    }

    private String resolveWorkspaceAddress(WorkspaceModel workspace) {
        if (workspace == null) {
            return "Việt Nam";
        }
        List<String> parts = new ArrayList<>();
        String baseAddress = StringUtils.hasText(workspace.getAddress()) ? workspace.getAddress().trim() : "";
        if (!baseAddress.isEmpty()) {
            parts.add(baseAddress);
        }
        String normalizedBase = baseAddress.toLowerCase(Locale.ROOT);
        if (StringUtils.hasText(workspace.getDistrict())) {
            String district = workspace.getDistrict().trim();
            if (!normalizedBase.contains(district.toLowerCase(Locale.ROOT))) {
                parts.add(district);
            }
        }
        if (StringUtils.hasText(workspace.getCity())) {
            String city = workspace.getCity().trim();
            if (!normalizedBase.contains(city.toLowerCase(Locale.ROOT))) {
                parts.add(city);
            }
        }
        return parts.isEmpty() ? "Việt Nam" : String.join(", ", parts);
    }

    private String resolveResourceTitle(BookableResourceModel resource) {
        if (resource == null) {
            return "Chỗ ngồi làm việc";
        }
        String name = StringUtils.hasText(resource.getName()) ? resource.getName().trim() : "";
        String label = StringUtils.hasText(resource.getLabel()) ? resource.getLabel().trim() : "";
        if (!name.isEmpty() && !label.isEmpty()
                && !name.toLowerCase(Locale.ROOT).contains(label.toLowerCase(Locale.ROOT))) {
            return name + " (" + label + ")";
        }
        if (!name.isEmpty()) {
            return name;
        }
        if (!label.isEmpty()) {
            return label;
        }
        return "Chỗ ngồi làm việc";
    }

    private String resolveResourceSubMeta(BookingModel booking) {
        List<String> meta = new ArrayList<>();
        if (booking.getResource() != null && StringUtils.hasText(booking.getResource().getZoneName())) {
            meta.add("Khu vực: " + booking.getResource().getZoneName().trim());
        }
        String priceTypeLabel = formatPriceType(booking.getPriceType());
        if (StringUtils.hasText(priceTypeLabel)) {
            meta.add("Gói: " + priceTypeLabel);
        }
        return String.join("  •  ", meta);
    }

    private String formatPriceType(PriceType priceType) {
        if (priceType == null) {
            return "";
        }
        return switch (priceType) {
            case HOURLY -> "Theo giờ";
            case DAILY -> "Theo ngày";
            case MONTHLY -> "Theo tháng";
        };
    }

    private boolean hasBreakdownDetails(BookingModel booking) {
        return booking.getBaseAmount() != null && (
                isPositive(booking.getSurchargeAmount())
                        || isPositive(booking.getAddonAmount())
                        || isPositive(booking.getDiscountAmount())
                        || isPositive(booking.getServiceFeeAmount())
                        || isPositive(booking.getTaxAmount())
        );
    }

    private boolean isPositive(BigDecimal value) {
        return value != null && value.compareTo(BigDecimal.ZERO) > 0;
    }

    private static BaseFont createVietnameseBaseFont() throws Exception {
        byte[] fontBytes = loadVietnameseFontBytes();
        return BaseFont.createFont(
                "LiberationSans-Regular.ttf",
                BaseFont.IDENTITY_H,
                BaseFont.EMBEDDED,
                true,
                fontBytes,
                null
        );
    }

    private static byte[] loadVietnameseFontBytes() throws IOException {
        if (cachedFontBytes != null) {
            return cachedFontBytes;
        }
        String[] candidates = {
                "/font-fallback/LiberationSans-Regular.ttf",
                "/org/apache/pdfbox/resources/ttf/LiberationSans-Regular.ttf"
        };
        for (String path : candidates) {
            try (InputStream stream = InvoiceServiceImpl.class.getResourceAsStream(path)) {
                if (stream != null) {
                    cachedFontBytes = stream.readAllBytes();
                    return cachedFontBytes;
                }
            }
        }
        throw new IllegalStateException("Không tìm thấy font Unicode hỗ trợ tiếng Việt để xuất hóa đơn PDF");
    }

    private String nfc(String value) {
        if (value == null) {
            return "";
        }
        return Normalizer.normalize(value, Normalizer.Form.NFC);
    }

    private String formatCurrency(BigDecimal amount) {
        if (amount == null) return "0";
        return String.format("%,d", amount.longValue()).replace(',', '.');
    }

    private boolean isCloudinaryConfigured() {
        return StringUtils.hasText(cloudName) && StringUtils.hasText(apiKey) && StringUtils.hasText(apiSecret);
    }

    @Override
    @Transactional(readOnly = true)
    public void sendInvoiceEmail(Long bookingId) {
        try {
            BookingModel booking = bookingRepository.findById(bookingId).orElse(null);
            if (booking == null) {
                log.warn("Không tìm thấy đơn đặt chỗ id={} để gửi hóa đơn email", bookingId);
                return;
            }
            if (booking.getCustomer() == null || !StringUtils.hasText(booking.getCustomer().getEmail())) {
                log.warn("Đơn đặt chỗ id={} không có email khách hàng để gửi hóa đơn", bookingId);
                return;
            }

            String customerEmail = booking.getCustomer().getEmail();
            String customerName = resolveCustomerName(booking.getCustomer());

            PaymentTransactionModel tx = paymentTransactionRepository.findTopByBookingIdOrderByCreatedAtDesc(bookingId).orElse(null);
            byte[] pdfBytes = createPdfDocument(booking, tx);

            String workspaceName = booking.getWorkspace() != null && StringUtils.hasText(booking.getWorkspace().getName())
                    ? booking.getWorkspace().getName().trim() : "NexSpace";
            String spaceName = resolveResourceTitle(booking.getResource());
            String bookingCode = booking.getBookingCode();
            String amountStr = formatCurrency(resolveTotalAmount(booking, tx)) + " VNĐ";

            String startTimeStr = booking.getStartTime() != null ? booking.getStartTime().format(DATE_FORMATTER) : "";
            String endTimeStr = booking.getEndTime() != null ? booking.getEndTime().format(DATE_FORMATTER) : "";

            String htmlBody = String.format("""
                <div style="font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 28px; border: 1px solid #e2e8f0; border-radius: 16px; background-color: #ffffff; color: #1e293b;">
                    <div style="text-align: center; margin-bottom: 24px; padding-bottom: 20px; border-bottom: 1px solid #f1f5f9;">
                        <h2 style="color: #4f46e5; margin: 0 0 6px 0; font-size: 24px; font-weight: 800; letter-spacing: -0.5px;">NexSpace</h2>
                        <span style="display: inline-block; padding: 4px 12px; background-color: #ecfdf5; color: #059669; border-radius: 9999px; font-size: 12px; font-weight: 700;">Thanh Toán Thành Công</span>
                        <p style="color: #64748b; font-size: 13px; margin: 10px 0 0 0;">Hóa đơn điện tử & Xác nhận đặt chỗ dịch vụ</p>
                    </div>

                    <div style="background-color: #f8fafc; border-radius: 12px; padding: 18px; margin-bottom: 24px;">
                        <p style="margin: 0 0 8px 0; font-size: 14px; color: #334155;">Kính gửi <strong>%s</strong>,</p>
                        <p style="margin: 0; font-size: 13px; color: #475569; line-height: 1.6;">
                            Hệ thống đã nhận thanh toán thành công qua PayOS cho đơn đặt chỗ <strong>#%s</strong> tại NexSpace. Chi tiết đơn đặt chỗ và biên lai giao dịch được cập nhật như sau:
                        </p>
                    </div>

                    <div style="border: 1px solid #e2e8f0; border-radius: 12px; padding: 16px 20px; margin-bottom: 24px;">
                        <table style="width: 100%%; border-collapse: collapse; font-size: 13px;">
                            <tr style="border-bottom: 1px solid #f1f5f9;">
                                <td style="padding: 10px 0; color: #64748b;">Mã đơn:</td>
                                <td style="padding: 10px 0; font-weight: 700; color: #0f172a; text-align: right; font-family: monospace;">#%s</td>
                            </tr>
                            <tr style="border-bottom: 1px solid #f1f5f9;">
                                <td style="padding: 10px 0; color: #64748b;">Không gian:</td>
                                <td style="padding: 10px 0; font-weight: 600; color: #0f172a; text-align: right;">%s</td>
                            </tr>
                            <tr style="border-bottom: 1px solid #f1f5f9;">
                                <td style="padding: 10px 0; color: #64748b;">Vị trí / Chỗ ngồi:</td>
                                <td style="padding: 10px 0; font-weight: 600; color: #4f46e5; text-align: right;">%s</td>
                            </tr>
                            <tr style="border-bottom: 1px solid #f1f5f9;">
                                <td style="padding: 10px 0; color: #64748b;">Khung giờ:</td>
                                <td style="padding: 10px 0; color: #0f172a; text-align: right;">%s – %s</td>
                            </tr>
                            <tr style="border-bottom: 1px solid #f1f5f9;">
                                <td style="padding: 10px 0; color: #64748b;">Tổng tiền đã trả:</td>
                                <td style="padding: 10px 0; font-size: 16px; font-weight: 800; color: #059669; text-align: right;">%s</td>
                            </tr>
                            <tr>
                                <td style="padding: 10px 0; color: #64748b;">Cổng thanh toán:</td>
                                <td style="padding: 10px 0; color: #0f172a; text-align: right;">VietQR Live (PayOS)</td>
                            </tr>
                        </table>
                    </div>

                    <div style="background-color: #f0fdf4; border: 1px dashed #86efac; border-radius: 10px; padding: 14px; margin-bottom: 24px; text-align: center;">
                        <span style="color: #166534; font-size: 13px; font-weight: 600;">📎 File hóa đơn PDF chính thức đã được đính kèm cùng email này.</span>
                    </div>

                    <div style="font-size: 11px; color: #94a3b8; text-align: center; border-top: 1px solid #f1f5f9; padding-top: 20px; line-height: 1.5;">
                        Cần hỗ trợ? Quý khách vui lòng gửi email về <strong>nexspace305@gmail.com</strong>.<br/>
                        © 2026 NexSpace Technologies Inc. All rights reserved.
                    </div>
                </div>
            """,
                    customerName,
                    bookingCode,
                    bookingCode,
                    workspaceName,
                    spaceName,
                    startTimeStr,
                    endTimeStr,
                    amountStr
            );

            String subject = "[NexSpace] Hóa đơn điện tử & Xác nhận thanh toán #" + bookingCode;
            String pdfFilename = "Hoa_Don_NexSpace_" + bookingCode + ".pdf";

            emailService.sendHtmlEmailWithAttachment(customerEmail, subject, htmlBody, pdfFilename, pdfBytes, "application/pdf");
            log.info("Đã kích hoạt gửi hóa đơn PDF qua email cho bookingId={} tới {}", bookingId, customerEmail);
        } catch (Exception e) {
            log.error("Lỗi khi gửi email hóa đơn cho bookingId={}: {}", bookingId, e.getMessage(), e);
        }
    }
}
