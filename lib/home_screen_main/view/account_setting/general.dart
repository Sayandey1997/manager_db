import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart' show HiveConstants;
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/Textfield_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/button_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/common_header.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace/workspace_widgets/upload_image_container.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../../shimmer/general_info_shimmer.dart';
import '../file_upload/bloc/file_upload_bloc.dart';
import '../file_upload/bloc/file_upload_event.dart';
import '../file_upload/pic_file.dart';
import 'bloc/account_update_bloc.dart';

class General extends StatefulWidget {
  const General({super.key, this.onNewProjectTap});
  final void Function()? onNewProjectTap;

  @override
  State<General> createState() => _GeneralState();
}

class _GeneralState extends State<General> {
  TextEditingController firstNameController = TextEditingController();
  // TextEditingController lastNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? url;
  String? logoUrl;
  String? logoImageUrl;
  ValueNotifier<bool> isLogoUpload = ValueNotifier(true);
  bool _isVisible = false;

  @override
  initState() {
    context.read<AccountUpdateBloc>().add(AccountDataGetEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Form(
        key: _formKey,
        child: RColumn(
          height: double.infinity,
          width: double.infinity,
          bgColor: AppThemes.color2,
          paddingBottom: 8.0,
          paddingTop: 30,
          paddingLeft: (MediaQuery.sizeOf(context).width) / (50),
          paddingRight: (MediaQuery.sizeOf(context).width) / (50),
          alignment: Alignment.centerLeft,
          children: [
            CommonHeaderForAll(
              showButton: true,
              title: 'Personal info',
              subTitle: 'Update your Photo and Personal details here',
              buttonTitle: 'New Project',
              onNewProjectTap: widget.onNewProjectTap,
            ),
            const SizedBox(
              height: 30,
            ),
            BlocConsumer<AccountUpdateBloc, AccountUpdateState>(listener: (context, state) {
              if (state is AccountGetDataLoading) {
                _isVisible = false;
              }
              if (state is AccountGetDataState) {
                setState(() {
                  firstNameController.text = state.getUserDetails.data.loginUserName;
                  logoImageUrl = state.getUserDetails.data.loginUserProfileImage;
                  logoUrl = state.getUserDetails.data.loginUserProfileImage;
                  _isVisible = true;
                  // !checkEmpty(logoImageUrl) ? isLogoUpload.value = true : isLogoUpload.value = false;
                });
              }
            }, builder: (context, state) {
              if (state is AccountGetDataLoading) {
                return
                  Expanded(child:
                  SingleChildScrollView(child: GeneralInfoShimmer()));

              } else if (state is AccountGetDataState) {
                return
                  Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RRow(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RRow(
                          children: [
                            getFileUploadUI(
                                label: "Image",
                                logo: logoUrl,
                                labelText: 'Upload your logo here',
                                onDeleteTap: () {
                                  context.read<FileUploadBloc>().add(FileUploadResetEvent());
                                  setState(() {
                                    logoImageUrl = null;
                                    logoUrl = null;
                                  });
                                },
                                onUpdateUrls: (logoUrl, favUrl) {
                                  setState(() {
                                    logoImageUrl = logoUrl ?? '';
                                    // favIconImageUrl = favUrl ?? '';
                                  });
                                },
                                onTap: () {
                                  isLogoUpload.value = true;
                                  _onFileUpload.call(isLogoUpload: true);
                                }),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),

                    ///Name TextField
                    CommonTemplateTextField(
                      helperTextString: '',
                      height: 50,
                      width: 360,
                      controller: firstNameController,
                      labelText: "Full Name*",
                      hintText: 'Enter your full Name',
                      errorMessage: "Please enter your title tag",
                      inputType: InputType.Text,
                      isValidationRequired: true,
                      onEditingComplete: () {},
                      onValued: (val) {},
                      validator: (value) => _validateFirstName(value, firstNameController.text),
                    ),
                  ],
                );
              } else {
                return Text('Error page');
              }
            }),
            const SizedBox(
              height: 11,
            ),

            ///Save button
            _isVisible
                ? CommonTemplateButton(
                    onPressed: () {
                      _saveFields();
                    },
                    text: "Save",
                    buttonType: ButtonType.fillButton,
                    backgroundColor: AppThemes.appBlueColor,
                    buttonWidth: 59,
                  )
                : SizedBox(),
            _isVisible ? Spacer() : SizedBox(),
            _isVisible
                ? CommonTemplateButton(
                    onPressed: () {
                      showViewAccessDialog(context);
                    },
                    text: "Delete Account",
                    buttonType: ButtonType.fillButton,
                    backgroundColor: AppThemes.alertColor,
                    buttonWidth: 124,
                    hoverBgColor: AppThemes.redHoverColor,
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    EasyLoading.show();
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    if (!mounted) return;
    PicFileResult result = await pickFiles(context: context, projectId: "1038", workspaceId: workSpaceId, uploadType: "branding", isLogo: isLogoUpload);
    if (result.url != null) {
      if (!mounted) return;
      showToastMessage(context, result.status ?? false, result.msg);
      //context.read<FileUploadBloc>().add(LogoUploaded(result.url!));
      logoUrl = result.url;
      setState(() {});
    } else {
      if (!mounted) return;
      showToastMessage(context, result.status ?? false, result.msg);
    }
    EasyLoading.dismiss();
  }

  void _saveFields() {
    String imageUrl;
    imageUrl = (checkEmpty(logoImageUrl) ? (checkEmpty(logoUrl) ? '' : logoUrl) : logoImageUrl!)!;
    if (_formKey.currentState!.validate()) {
      context.read<AccountUpdateBloc>().add(AccountDataUpdateEvent(
        firstNameController.text.trim(),
        imageUrl,
      ));
    }
    _formKey.currentState!.save();
  }
}

void showViewAccessDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        backgroundColor: AppThemes.color2,
        child: Container(
          width: 600,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Close Button
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  borderRadius: BorderRadius.circular(4),
                  child: HoverBuilder(builder: (isHover) {
                    return Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isHover ? AppThemes.color5 : Colors.transparent,
                        borderRadius: BorderRadius.circular(4), // rounded box
                      ),
                      child: RSVGIcon(
                        imageName: 'cross',
                        imagePath: 'svg',
                        height: 12,
                        width: 12,
                        color: isHover ? AppThemes.color9 : AppThemes.color9,
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 8),
              RColumn(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppThemes.color5, // Outer ash circle
                    ),
                    child: Center(
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppThemes.color4, // Inner black circle
                        ),
                        child: Center(
                          child: RSVGIcon(
                            imageName: "alert",
                            imagePath: "svg",
                            height: 20.0,
                            width: 20.0,
                            removeImageColor: true,
                            color: AppThemes.color8,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Title
              CommonTemplateText(
                text: "Delete Your Kuick Studio Account",
                textType: TextType.headingTitle,
              ),
              const SizedBox(height: 16),
              // Description
              CommonTemplateText(
                text: "Once you request deletion, your account will be deactivated for "
                    "30 days. During this period, you can reactivate your account by logging in. "
                    "After 30 days, all your data, projects, and settings will be permanently deleted, "
                    "and this action cannot be undone. Please ensure you’ve backed up any important "
                    "information before proceeding.",
                textType: TextType.headingSubTitle,
              ),

              const SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: HoverBuilder(builder: (isHover) {
                        return RContainer(
                          height: 44,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            color: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                color: isHover ? AppThemes.color9 : AppThemes.color8,
                                width: 1,
                              ),
                            ),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: RText(
                              text: 'Cancel',
                              style: AppThemes.frontStyle14().copyWith(
                                color: isHover ? AppThemes.color9 : AppThemes.color8,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        /* widget.onDeleteTap!();*/
                      },
                      child: HoverBuilder(builder: (isHover) {
                        return RContainer(
                          height: 44,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isHover ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: RText(
                              text: 'Confirm',
                              style: AppThemes.frontStyle14().copyWith(color: AppThemes.fixColor1),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      );
    },
  );
}

String? _validateFirstName(String? value, String controllerText) {
  if (value == null || value.trim().isEmpty) {
    return 'Enter a valid full name (letters and spaces only, max 50 chars).';
  } else if (!RegExp(r'^[a-zA-Z]+(?: [a-zA-Z]+)*$').hasMatch(value.trim())) {
    return 'Enter a valid full name (letters and spaces only, max 50 chars).';
  } else if (value.trim().length > 50) {
    return 'Enter a valid full name (letters and spaces only, max 50 chars).';
  }
  return null;
}
