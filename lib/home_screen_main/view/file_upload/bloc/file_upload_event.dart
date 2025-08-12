import 'dart:typed_data';
import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class FileUploadEvent extends Equatable {
  const FileUploadEvent();
}

class FileUploadData extends FileUploadEvent {
  final File? file; // For non-web
  final Uint8List? bytes; // For web
  final String? fileName;
  final String? fileSize;
  final String?uploadType;
  final String?projectId;
  final String?workspaceId;
  final bool isLogo;
  const FileUploadData({
    this.file,
    this.bytes,
    this.fileName,
    this.fileSize,
    this.uploadType,
    this.projectId,
    this.workspaceId,
    this.isLogo=true,
  });

  @override
  List<Object?> get props => [file, bytes, fileName, fileSize,uploadType,projectId,workspaceId,isLogo];
}

/// upload file event
class UploadFileEvent extends FileUploadEvent {
  final String url;
  final bool isLogo;
  

  const UploadFileEvent({
   required this.url,
    this.isLogo=true,
   
  });

  @override
  List<Object?> get props => [url, isLogo];
}

class FileUploadResetEvent extends FileUploadEvent{
  @override
  List<Object?> get props => [];
}