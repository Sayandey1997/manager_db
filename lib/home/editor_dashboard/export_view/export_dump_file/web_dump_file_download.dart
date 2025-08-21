import 'dart:html' as html;
import 'dart:typed_data';

import 'package:kuick_diagram/Common/common_all/common_function.dart';

void dumpFileDownload(Uint8List bytes) {
  final blob = html.Blob([bytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);

  final anchor = html.AnchorElement(href: url)
    ..setAttribute("download", "database_dump.sql")
    ..click();

  html.Url.revokeObjectUrl(url);
  showToastMessage(ctx!, true, "Dump file has exported successfully!");
}
