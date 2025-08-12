import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_common_dialog.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/pic_file.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_bloc/project_head_info_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_bloc/project_head_info_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_widgets/upload_image_container.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/hive_db_provider.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';

class BrandingDialog extends StatefulWidget {
  final bool isWelcomePopup;
  const BrandingDialog({super.key, this.isWelcomePopup = false});

  @override
  State<BrandingDialog> createState() => _BrandingDialogState();
}

class _BrandingDialogState extends State<BrandingDialog> {
  String? logoUrl;
  String? favUrl;
  String _logoImageUrl = '';
  String _favIconImageUrl = '';
  bool? isWelcomePopup;
  String? projectId;
  String? projectName;
  List<String>? projectPlatform;
  List<String>? projectPrefLang;
  String? projectGoal;
  String? projectSettingId;
  String projectSetupType = "branding";
  ValueNotifier<bool> isLogoUpload = ValueNotifier<bool>(false);
  @override
  void initState() {
    ProjectInfoData? data = ProjectInfoDataStore().getProjectInfoData();
    logoUrl = data?.prjLogoUrl;
    favUrl = data?.prjFavUrl;
    isWelcomePopup = data?.isWelcomePopup ?? widget.isWelcomePopup;
    projectId = data?.projectId ?? "";
    projectSettingId = data?.projectSettingId ?? "";
    projectName = data?.projectName;
    projectPlatform = data?.choosePlatformType;
    projectPrefLang = data?.prfLang;
    projectGoal = data?.projectGoal;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double middleGap = 30;
    return ValueListenableBuilder(
        valueListenable: isLogoUpload,
        builder: (context, value, c) {
          return BlocBuilder<FileUploadBloc, FileUploadState>(
            builder: (context, state) {
              // if(value){
              //   if(!checkEmpty( state.uploadCompleteData?.data?.filePath)){
              //     logoUrl=state.uploadCompleteData?.data?.filePath;
              //   }else{
              //     logoUrl="";
              //   }
              // }else{
              //   if(!checkEmpty( state.uploadCompleteData?.data?.filePath)){
              //     favUrl=state.uploadCompleteData?.data?.filePath;
              //   }else{
              //     favUrl="";
              //   }
              // }

              return buildStepProjectHeader(
                  onClose: isWelcomePopup == true
                      ? null
                      : () {
                          ProjectInfoDataStore().closePopUp(needClearData: true);
                        },
                  middleGap: middleGap,
                  context: context,
                  title: 'Set Up Brand Guidelines',
                  subtitle: 'Set up your brand color and logo for personalized project',
                  onSkip: () async {
                    await _onSkip();
                  },
                  children: [
                    /*  getFileUploadUI(
                        label: "Logo",
                        logo: logoUrl,
                        onTap: () {
                          isLogoUpload.value = true;
                          state.copyWith(uploadCompleteData: null);
                          _onFileUpload.call(isLogoUpload: true);
                        }), */
                    getFileUploadUI(
                        label: "Logo",
                        logo: logoUrl,
                        labelText: 'Upload your logo here',
                        onUpdateUrls: (logoUrl, favUrl) {
                          setState(() {
                            _logoImageUrl = logoUrl ?? '';
                            _favIconImageUrl = favUrl ?? '';
                          });
                        },
                        onDeleteTap: () {
                          context.read<FileUploadBloc>().add(FileUploadResetEvent());
                          setState(() {
                            _logoImageUrl = '';
                            _favIconImageUrl = '';
                          });
                        },
                        onTap: () {
                          isLogoUpload.value = true;
                          // state.copyWith(
                          //     uploadCompleteData: null);
                          _onFileUpload.call(isLogoUpload: true);
                        }),
                    SizedBox(height: middleGap),
                    /*  getFileUploadUI(
                        label: 'Favicon',
                        fav: favUrl,
                        onTap: () {
                          isLogoUpload.value = false;
                          state.copyWith(uploadCompleteData: null);
                          _onFileUpload.call(isLogoUpload: false);
                        }), */
                    getFileUploadUI(
                        label: "favicon",
                        logo: favUrl,
                        labelText: !checkEmpty(favUrl) ? 'Replace your favicon here' : 'Upload your favicon here',
                        onUpdateUrls: (logoUrl, favUrl) {
                          setState(() {
                            _logoImageUrl = logoUrl ?? '';
                            _favIconImageUrl = favUrl ?? '';
                          });
                        },
                        onDeleteTap: () {
                          context.read<FileUploadBloc>().add(FileUploadResetEvent());
                          setState(() {
                            _logoImageUrl = '';
                            _favIconImageUrl = '';
                          });
                        },
                        onTap: () {
                          isLogoUpload.value = false;
                          // state.copyWith(
                          //     uploadCompleteData: null);
                          _onFileUpload.call(isLogoUpload: false);
                        }),
                    RRow(
                      width: double.infinity,
                      marginTop: middleGap,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: HoverBuilder(
                            builder: (isHover) {
                              return CommonButton(
                                color: Colors.transparent,
                                textColor: isHover ? AppThemes.color9 : AppThemes.color8,
                                text: 'Back',
                                buttonType: ButtonType.outline,
                                borderColor: isHover ? AppThemes.color9 : AppThemes.color8,
                                onTap: () async {
                                  setInfoData();
                                  ProjectInfoDataStore().closePopUp(needClearData: false);
                                  await ProjectInfoDataStore().navigateProjectHeadInfoStep(
                                    projectHeadInfoStep: 1,
                                    isWelcomePopup: widget.isWelcomePopup,
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: HoverBuilder(
                            builder: (isHover) {
                              return CommonButton(
                                text: 'Continue',
                                color: isHover ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                                textColor: AppThemes.fixColor1,
                                onTap: () async {
                                  if (!checkEmpty(_logoImageUrl) || !checkEmpty(_favIconImageUrl)) {
                                    ProjectSetupBloc projectSetupBloc = BlocProvider.of<ProjectSetupBloc>(context);
                                    projectSetupBloc.add(AddSetupProjects(
                                      projectId: projectId,
                                      projectSettingId: projectSettingId,
                                      projectSetupType: projectSetupType,
                                      projectLang: projectPrefLang,
                                      projectPlatform: projectPlatform,
                                      projectType:projectGoal,
                                      projectFavicon: _favIconImageUrl,
                                      projectLogo: _logoImageUrl,
                                      isWelcomePopup: isWelcomePopup,
                                    ));
                                       setInfoData();
                                  } else {
                                    await _onSkip();
                                  }
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    )
                  ],
                  whichStep: 2);
            },
          );
        });
  }

  Future<void> _onSkip() async {
    setInfoData();
    ProjectInfoDataStore().closePopUp(needClearData: false);
    await ProjectInfoDataStore().navigateProjectHeadInfoStep(projectHeadInfoStep: 3, isWelcomePopup: widget.isWelcomePopup);
  }

/*
  Widget getFileUploadUI({String? label, VoidCallback? onTap, String? logo, String? fav}) {
    return BlocBuilder<FileUploadBloc, FileUploadState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: RText(
                marginBottom: 6,
                text: label ?? '',
                style: AppThemes.frontStyle14(),
              ),
            ),
            RContainer(
              height: 78,
              width: 305,
              child: Row(
                spacing: 12,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: onTap,
                    child: UploadImageContainer(
                      imageUrl: label.toString().toLowerCase() == "logo" ? state.logoUrl ?? logo : state.favUrl ?? fav,
                    ),
                  ),
                  Align(
                    child: Container(
                      padding: EdgeInsets.only(top: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 5,
                        children: [
                          HoverBuilder(
                            builder: (isHover) {
                              return RichText(
                                text: TextSpan(
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'Upload your image here',
                                      style: AppThemes.frontStyle14().copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: isHover?  AppThemes.blueHoverColor : AppThemes.infoShade2,
                                        decoration: isHover?TextDecoration.underline: null,
                                        decorationColor: AppThemes.appColor,
                                      ),
                                      recognizer: TapGestureRecognizer()..onTap = onTap,
                                    ),
                                  ],
                                ),
                              );
                            }
                          ),
                          RichText(
                            text: TextSpan(
                              children: <TextSpan>[
                                TextSpan(
                                  text: '100 x 100 px minimum',
                                  style: AppThemes.frontStyle12().copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppThemes.color8,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              children: <TextSpan>[
                                TextSpan(
                                  text: 'Allowed file type: jpeg, png, svg',
                                  style: AppThemes.frontStyle12().copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppThemes.color8,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
*/

  void setInfoData() {
    ProjectInfoDataStore().setProjectInfoData(ProjectInfoData(isWelcomePopup: isWelcomePopup, prjLogoUrl: logoUrl, prjFavUrl: favUrl, projectId: projectId));
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    EasyLoading.show();
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    PicFileResult result = await pickFiles(context: context, workspaceId: workSpaceId, projectId: projectId, uploadType: "branding", isLogo: isLogoUpload);
    showToastMessage(context, result.status ?? false, result.msg);
    EasyLoading.dismiss();
  }
}
