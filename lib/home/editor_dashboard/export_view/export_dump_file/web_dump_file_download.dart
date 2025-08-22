import 'dart:html' as html;
import 'dart:typed_data';

import 'package:kuick_diagram/Common/common_all/common_function.dart';

void dumpFileDownload({
  required Uint8List bytes,
  required String tableName,
  required String formatType
}) {
  final blob = html.Blob([bytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);

  final anchor = html.AnchorElement(href: url)
    ..setAttribute("download", "$tableName.sql")
    ..click();

  html.Url.revokeObjectUrl(url);
  showToastMessage(ctx!, true, "Dump file has exported successfully!");
}




/// Decode hex string to Uint8List
Uint8List hexToBytes(String hex) {
  final cleanHex = hex.replaceAll(RegExp(r'[^0-9a-fA-F]'), '');
  final length = cleanHex.length ~/ 2;
  final result = Uint8List(length);

  for (var i = 0; i < length; i++) {
    final byte = cleanHex.substring(i * 2, i * 2 + 2);
    result[i] = int.parse(byte, radix: 16);
  }

  return result;
}

void dumpFileDownloadHex({
  required String hexString,
  required String tableName,
}) {
  // convert hex to bytes
  final bytes = hexToBytes(hexString);

  // now save as .sql file
  final blob = html.Blob([bytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);

  final anchor = html.AnchorElement(href: url)
    ..setAttribute("download", "$tableName.sql")
    ..click();

  html.Url.revokeObjectUrl(url);
  showToastMessage(ctx!, true, "Dump file has exported successfully!");
}
