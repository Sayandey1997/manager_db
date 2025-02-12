// import 'dart:io';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:path_provider/path_provider.dart';
//
// final errorLogProvider = Provider<ErrorLogFileGenerator>((ref) {
//   return ErrorLogFileGenerator(ref: ref);
// });
// class ErrorLogFileGenerator {
//   Ref ref;
//
// //
//   ErrorLogFileGenerator({required this.ref});
//
//   Future<String> get _localPath async {
//     final Directory _appDocDir = await getApplicationDocumentsDirectory();
//     ///App Document Directory + folder name
//     final Directory _appDocDirFolder = Directory('${_appDocDir.path}/RedoQDB/');
//     if (await _appDocDirFolder.exists()) {
//       ///if folder already exists return path
//       return _appDocDirFolder.path;
//     } else {
//       ///if folder not exists create folder and then return its path
//       final Directory _appDocDirNewFolder = await _appDocDirFolder.create(recursive: true);
//       return _appDocDirNewFolder.path;
//     }
//   }
//
//   Future<File> get _localFile async {
//     final path = await _localPath;
//     return File('$path/ErrorLog.txt');
//   }
//
//   Future<String> readContent() async {
//     try {
//       final file = await _localFile;
//       /// Read the file
//       final contents = await file.readAsString();
//       return contents;
//     } catch (e) {
//       // If encountering an error, return 0
//       return "";
//     }
//   }
//
//   Future writeContent(String newContent) async {
//     final file = await _localFile;
//     String content = await readContent();
//     String writeContent = content.isEmpty ? newContent : '$content \n$newContent';
//     /// Write the file
//     await file.writeAsString(writeContent);
//   }
// }