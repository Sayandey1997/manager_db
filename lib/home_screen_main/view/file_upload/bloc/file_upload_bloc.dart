import 'dart:typed_data';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/file_upload_repo.dart';

class FileUploadBloc extends Bloc<FileUploadEvent, FileUploadState> {
  final FileUploadRepo? fileUploadRepo;

  FileUploadBloc(this.fileUploadRepo) : super(FileUploadInitial()) {
    on<FileUploadData>(_handleFileUpload);
    on<UploadFileEvent>(_uploadFileEvent);
    on<FileUploadResetEvent>(_resetFileUpload);
  }

  Future<void> _handleFileUpload(FileUploadData event, Emitter<FileUploadState> emit) async {
    try {
      // emit(state.copyWith(isLoading: true,uploadCompleteData: null));
      final response = await FileUploadRepo.uploadFileInfo(
          fileName: event.fileName ?? "unnamed.jpg",
          size: event.fileSize ?? event.bytes!.length.toString(),
          filetype: "image/jpeg",
          workspaceId: event.workspaceId,
          projectId: event.projectId,
          uploadType: event.uploadType);
      print('main response===>${response?.toJson()}');
      if (response != null && response.status == "success") {
        emit(state.copyWith(isLoading: false));
        for (final element in response.uploadIdList) {
          final uploadResponse = await FileUploadRepo.chunkUploader(
              bytes: event.bytes ?? Uint8List(5),
              workspaceId: event.workspaceId,
              projectId: event.projectId,
              uploadType: event.uploadType,
              uploadId: element.uploadId,
              fileName: element.name,
              status: "0");

          if (uploadResponse == null || uploadResponse.status != "success") {
            emit(FileUploadError(msg: "Upload failed for ${element.name}"));
            return;
          } else {
            if (event.isLogo) {
              emit(state.copyWith(isLoading: false, uploadCompleteData: uploadResponse, logoUrl: uploadResponse.data?.filePath));
            } else {
              emit(state.copyWith(isLoading: false, uploadCompleteData: uploadResponse, favUrl: uploadResponse.data?.filePath));
            }
          }
        }
      } else {
        emit(state.copyWith(isLoading: false));
        debugPrint("FileUpload Error2: ${response?.msg}");
        emit(FileUploadError(msg: response?.msg ?? "Upload info request failed."));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false));
      debugPrint("FileUpload Error: $e");
      emit(FileUploadError(msg: "Error: $e"));
    }
  }

  Future<void> _uploadFileEvent(UploadFileEvent event, Emitter<FileUploadState> emit) async {
    emit(state.copyWith(isLoading: true, logoUrl: event.isLogo ? event.url : null, favUrl: event.isLogo == false ? event.url : null));
  }

  void _resetFileUpload(FileUploadResetEvent event, Emitter<FileUploadState> emit) {
    // semit(FileUploadInitial()); // or emit(FileUploadState()) if you want to retain default values
    emit(FileUploadState());
  }
}
