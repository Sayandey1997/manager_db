import 'dart:io';
import 'dart:typed_data';

import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:path_provider/path_provider.dart';

Future<void> dumpFileDownload(Uint8List bytes) async {
  final dir = await getApplicationDocumentsDirectory();
  final fileName = "database_dump_${DateTime.now().millisecondsSinceEpoch}.sql";
  final filePath = "${dir.path}/$fileName";
  print("filepath::${filePath}");
  final file = File(filePath);

  await file.writeAsBytes(bytes);
  showToastMessage(ctx!, true, "Dump file has exported successfully!");
}