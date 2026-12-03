import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CancelBookingDialogResult {
  const CancelBookingDialogResult({
    this.reason,
    this.bankName,
    this.bankBin,
    this.bankAccountNumber,
    this.bankAccountName,
  });

  final String? reason;
  final String? bankName;
  final String? bankBin;
  final String? bankAccountNumber;
  final String? bankAccountName;
}

class CancelBookingDialog extends StatefulWidget {
  const CancelBookingDialog({
    super.key,
    required this.preview,
    required this.banks,
  });

  final CancellationPreview preview;
  final List<BankOption> banks;

  @override
  State<CancelBookingDialog> createState() => _CancelBookingDialogState();
}

class _CancelBookingDialogState extends State<CancelBookingDialog> {
  final _reasonController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _accountNameController = TextEditingController();
  BankOption? _selectedBank;

  @override
  void dispose() {
    _reasonController.dispose();
    _accountNumberController.dispose();
    _accountNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat('#,##0', 'vi_VN');
    final needsBank = widget.preview.refundAmount > 0;

    return AlertDialog(
      title: Text('Huỷ đơn #${widget.preview.bookingCode}'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hoàn dự kiến: ${widget.preview.refundPercent.toStringAsFixed(0)}% '
              '(${money.format(widget.preview.refundAmount)}đ)',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            if (widget.preview.cancellationPolicyExplanation != null) ...[
              const SizedBox(height: 6),
              Text(widget.preview.cancellationPolicyExplanation!),
            ],
            const SizedBox(height: 14),
            TextField(
              controller: _reasonController,
              decoration: const InputDecoration(labelText: 'Lý do huỷ'),
              maxLines: 2,
            ),
            if (needsBank) ...[
              const SizedBox(height: 14),
              DropdownButtonFormField<BankOption>(
                initialValue: _selectedBank,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Ngân hàng nhận hoàn',
                ),
                items: widget.banks
                    .map(
                      (b) => DropdownMenuItem(
                        value: b,
                        child: Text(
                          b.shortName ?? b.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) => setState(() => _selectedBank = val),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _accountNumberController,
                decoration: const InputDecoration(labelText: 'Số tài khoản'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _accountNameController,
                decoration: const InputDecoration(
                  labelText: 'Tên chủ tài khoản',
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Đóng'),
        ),
        FilledButton(
          onPressed: widget.preview.canCancel
              ? () => Navigator.of(context).pop(
                  CancelBookingDialogResult(
                    reason: _reasonController.text.trim(),
                    bankName: _selectedBank?.name,
                    bankBin: _selectedBank?.bin,
                    bankAccountNumber: _accountNumberController.text.trim(),
                    bankAccountName: _accountNameController.text.trim(),
                  ),
                )
              : null,
          child: const Text('Xác nhận huỷ'),
        ),
      ],
    );
  }
}
