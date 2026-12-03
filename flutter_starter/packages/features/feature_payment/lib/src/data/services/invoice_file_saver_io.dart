import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

Future<String?> saveInvoicePdfBytes({
  required int bookingId,
  required Uint8List bytes,
}) async {
  final dir = await getTemporaryDirectory();
  final file = File(
    '${dir.path}${Platform.pathSeparator}nexspace_invoice_$bookingId.pdf',
  );
  await file.writeAsBytes(bytes, flush: true);
  return file.path;
}
