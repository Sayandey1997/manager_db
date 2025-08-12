import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/file_upload/model/upload_compleate_response.dart';

 class FileUploadState extends Equatable {
  final bool isLoading;
  final UploadCompleateResponse?  uploadCompleteData;
  final UploadCompleateResponse?  logoUpload;
  final UploadCompleateResponse?  favIconUpload;
  final String ? logoUrl;
  final String ? favUrl;
  const FileUploadState({this.uploadCompleteData,this.isLoading=false,this.logoUpload, this.favIconUpload, 
  this.logoUrl,this.favUrl});

  @override
   get props => [uploadCompleteData,isLoading,logoUpload,favIconUpload,logoUrl,favUrl];
  FileUploadState copyWith({
     bool? isLoading,
     UploadCompleateResponse?  uploadCompleteData,
      UploadCompleateResponse?  logoUpload,
      UploadCompleateResponse?  favIconUpload,
      String ? logoUrl,
      String ? favUrl,
  }) {
    return FileUploadState(
        isLoading: isLoading??this.isLoading,
      uploadCompleteData: uploadCompleteData??this.uploadCompleteData,
      logoUpload: logoUpload??this.logoUpload,
      favIconUpload: logoUpload??this.favIconUpload,
      logoUrl: logoUrl??this.logoUrl,
      favUrl: favUrl??this.favUrl,
    );
  }
}

 class FileUploadInitial extends FileUploadState {}

 class FileUploadError extends FileUploadState {
 final String msg;
  const FileUploadError({required this.msg});
  @override
  List<Object> get props => [msg];
}

