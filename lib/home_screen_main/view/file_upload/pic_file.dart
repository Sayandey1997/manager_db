/* import 'dart:typed_data';
import 'dart:io' as io;
import 'package:flutter/foundation.dart'; // for kIsWeb
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image/image.dart' as img;

import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_event.dart';

class PicFileResult {
  final bool? status;
  final String? msg;
  final String? url;
  const PicFileResult({this.status, this.msg, this.url});
}

Future<PicFileResult> pickFiles({required BuildContext context, String? uploadType, String? projectId, String? workspaceId, bool isLogo = true}) async {
  try {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png'],
      allowMultiple: false,
      withData: true,
    );

    if (result != null && result.files.isNotEmpty) {
      final pickedFile = result.files.first;
      if (pickedFile.size > 4 * 1024 * 1024) {
        return PicFileResult(status: false, msg: "File size must be less than 4 MB.");
      }
      // else if(pickedFile.size > 1 * 1024 * 1024){
      //   return PicFileResult(status: false, msg: "File size must be less than 4 MB.");
      // }
      Uint8List? bytes;
      String? fileName = pickedFile.name;
      String? fileSize = pickedFile.size.toString();

      if (kIsWeb) {
        bytes = pickedFile.bytes;
        if (bytes == null) {
          return PicFileResult(status: false, msg: "Unable to read file bytes.");
        }
      } else {
        if (pickedFile.path == null) {
          return PicFileResult(status: false, msg: "Invalid file path.");
        }
        io.File file = io.File(pickedFile.path!);
        bytes = await file.readAsBytes();
      }
      /* final decodedImage = img.decodeImage(bytes);
      if (decodedImage == null) {
        return PicFileResult(status: false, msg: "File is not a valid image.");
      } */
      img.Image? decodedImage;
      try {
        decodedImage = img.decodeImage(bytes);
        if (decodedImage == null) {
          return PicFileResult(status: false, msg: "File is not a valid image.");
        }
      } catch (e) {
        return PicFileResult(status: false, msg: "File is not a valid image.");
      }

      /* if (pickedFile.size > 1 * 1024 * 1024) {
        return PicFileResult(status: false, msg: "File size must be less than 4 MB.");
      } */

      if (decodedImage.width < 400 || decodedImage.height < 400) {
        return PicFileResult(status: false, msg: "Image too small (minimum size is 400x400 pixels).");
      }
      final fileUploadBloc = context.read<FileUploadBloc>();
      fileUploadBloc.add(FileUploadData(
          isLogo: isLogo,
          file: kIsWeb ? null : io.File(pickedFile.path!),
          bytes: bytes,
          fileName: fileName,
          fileSize: fileSize,
          uploadType: uploadType,
          projectId: projectId,
          workspaceId: workspaceId));
      return PicFileResult(status: true, msg: "File upload in progress...");
    } else {
      return PicFileResult(status: false, msg: "No file selected.");
    }
  } catch (e) {
    debugPrint("Pic File Error::: $e");
    return PicFileResult(status: false, msg: "Something went wrong: $e");
  }
}
 */

import 'dart:async';
import 'dart:typed_data';
import 'dart:io' as io;
import 'package:flutter/foundation.dart'; // for kIsWeb
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image/image.dart' as img;

//import 'dart:html' as html;

import 'package:kuick_diagram/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/file_upload/bloc/file_upload_event.dart';

class PicFileResult {
  final bool? status;
  final String? msg;
  final String? url;
  const PicFileResult({this.status, this.msg, this.url});
}

/// Runs image decoding off the main thread
Future<img.Image?> decodeImageInIsolate(Uint8List bytes) async {
  return compute(_decodeImage, bytes);
}

img.Image? _decodeImage(Uint8List bytes) {
  return img.decodeImage(bytes);
}

/// Returns image dimensions on Web using dart:html
/*Future<Size> getImageSizeFromBytes(Uint8List bytes) async {
  final completer = Completer<Size>();
  final blob = html.Blob([bytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);
  final image = html.ImageElement();

  image.onLoad.listen((event) {
    completer.complete(Size(image.width!.toDouble(), image.height!.toDouble()));
    html.Url.revokeObjectUrl(url);
  });

  image.onError.listen((event) {
    completer.completeError('Invalid image');
    html.Url.revokeObjectUrl(url);
  });

  image.src = url;

  return completer.future;
}*/
Future<Size> getImageSizeFromBytes(Uint8List bytes) async {
  try {
    final decodedImage = img.decodeImage(bytes);
    if (decodedImage == null) {
      throw Exception("Invalid image");
    }
    return Size(
      decodedImage.width.toDouble(),
      decodedImage.height.toDouble(),
    );
  } catch (e) {
    throw Exception("Failed to decode image: $e");
  }
}

Future<PicFileResult> pickFiles({
  required BuildContext context,
  String? uploadType,
  String? projectId,
  String? workspaceId,
  bool isLogo = true,
}) async {
  try {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png'],
      allowMultiple: false,
      withData: true,
    );

    if (result == null || result.files.isEmpty) {
      return const PicFileResult(status: false, msg: "No file selected.");
    }

    final pickedFile = result.files.first;

    if (pickedFile.size > 4 * 1024 * 1024) {
      return const PicFileResult(status: false, msg: "File size must be less than 4 MB.");
    }

    Uint8List? bytes;
    String? fileName = pickedFile.name;
    String? fileSize = pickedFile.size.toString();

    if (kIsWeb) {
      bytes = pickedFile.bytes;
      if (bytes == null) {
        return const PicFileResult(status: false, msg: "Unable to read file bytes.");
      }
    } else {
      if (pickedFile.path == null) {
        return const PicFileResult(status: false, msg: "Invalid file path.");
      }
      io.File file = io.File(pickedFile.path!);
      bytes = await file.readAsBytes();
    }

    /// Validate image
    if (kIsWeb) {
      try {
        final size = await getImageSizeFromBytes(bytes);
        if (size.width < 400 || size.height < 400) {
          return const PicFileResult(
              status: false, msg: "Image too small (minimum size is 400x400 pixels).");
        }
      } catch (_) {
        return const PicFileResult(status: false, msg: "File is not a valid image.");
      }
    }
    else {
      final decodedImage = await decodeImageInIsolate(bytes);
      if (decodedImage == null) {
        return const PicFileResult(status: false, msg: "File is not a valid image.");
      }
      if (decodedImage.width < 400 || decodedImage.height < 400) {
        return const PicFileResult(
            status: false, msg: "Image too small (minimum size is 400x400 pixels).");
      }
    }

    /// Notify BLoC of upload started (optional: for showing a loading spinner)
    final fileUploadBloc = context.read<FileUploadBloc>();
    fileUploadBloc.add(FileUploadData(
      isLogo: isLogo,
      file: kIsWeb ? null : io.File(pickedFile.path!),
      bytes: bytes,
      fileName: fileName,
      fileSize: fileSize,
      uploadType: uploadType,
      projectId: projectId,
      workspaceId: workspaceId,
    ));

    return const PicFileResult(status: true, msg: "File upload in progress...");
  } catch (e) {
    debugPrint("Pic File Error::: $e");
    return PicFileResult(status: false, msg: "Something went wrong: $e");
  }
}
