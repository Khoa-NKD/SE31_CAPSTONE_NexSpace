import 'dart:typed_data';

import 'package:feature_payment/src/data/services/invoice_file_saver_stub.dart'
    if (dart.library.io) 'package:feature_payment/src/data/services/invoice_file_saver_io.dart'
    as impl;

Future<String?> saveInvoicePdfBytes({
  required int bookingId,
  required Uint8List bytes,
}) => impl.saveInvoicePdfBytes(bookingId: bookingId, bytes: bytes);
