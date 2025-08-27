import 'dart:io';
import 'dart:typed_data';

import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:path_provider/path_provider.dart';

Future<void> dumpFileDownload(
    {required Uint8List bytes,
    required String tableName,
    required String formatType}) async {
  final dir = await getApplicationDocumentsDirectory();
  final fileName = "${tableName}_${DateTime.now().millisecondsSinceEpoch}.sql";
  final filePath = "${dir.path}/$fileName";
  print("filepath::${filePath}");
  final file = File(filePath);

  await file.writeAsBytes(bytes);
  showToastMessage(ctx!, true, "Dump file has exported successfully!");
}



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

Future<void> dumpFileDownloadHex({
  required String hexString,
  required String tableName,
}) async {
  try {
    // decode
    final bytes = hexToBytes(hexString);
    final dir = await getApplicationDocumentsDirectory();
    final fileName = "${tableName}_${DateTime.now().millisecondsSinceEpoch}.sql";
    final filePath = "${dir.path}/$fileName";
    print("filepath::${filePath}");
    final file = File(filePath);
    await file.writeAsBytes(bytes);
    showToastMessage(ctx!, true, "Dump file has exported successfully!");
  } catch (e) {
  }
}
