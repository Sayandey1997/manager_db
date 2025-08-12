import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_common_dialog.dart';
import 'package:website_builder/core/r_widgets/r_dropdown.dart';
import 'package:website_builder/core/r_widgets/r_input_text.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/pic_file.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_widgets/upload_image_container.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';

import '../../../../models/get_workspace_response.dart';
import '../../file_upload/bloc/file_upload_event.dart';

class SetupWorkspace extends StatefulWidget {
  final bool isShowClose;
  final bool isWelcomePopUp;
  final Workspace? item;
  const SetupWorkspace({
    super.key,
    this.isShowClose = false,
    this.isWelcomePopUp = false,
    this.item,
  });

  @override
  State<SetupWorkspace> createState() => _SetupWorkspaceState();
}

class _SetupWorkspaceState extends State<SetupWorkspace> {
  final FocusNode _urlFocusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  final ValueNotifier<String> _urlControllerValue = ValueNotifier("");
  final ValueNotifier<String> _workSpaceType = ValueNotifier("");
  final TextEditingController _urlController = TextEditingController();
  String? workspaceImageLink;
  String? workspaceImageUrl;
  ValueNotifier<bool> isLogoUpload = ValueNotifier(true);
  bool _hasUrlBeenEdited = false;
  List<String> workSpaceType = ["Personal"];
  WorkspaceBloc? workSpaceBloc;

  @override
  void initState() {
    super.initState();

    context.read<FileUploadBloc>().add(FileUploadResetEvent());
    workSpaceBloc = BlocProvider.of<WorkspaceBloc>(context);
    workSpaceBloc?.add(FetchWorkspaceType());
    if (widget.item != null) {
      _controller.text = widget.item!.workspaceName ?? "";
      _urlController.text = widget.item!.workspaceUrl ?? "";
      _workSpaceType.value = widget.item!.workspaceType ?? "";
      workspaceImageLink = widget.item!.workspaceLogo ?? "";
      _hasUrlBeenEdited = true;
      workspaceImageUrl = widget.item?.workspaceLogo ?? '';
    }

    _urlFocusNode.addListener(() {
      // When user taps into Site URL Prefix field, we consider it manually edited
      if (_urlFocusNode.hasFocus) {
        _hasUrlBeenEdited = true;
      }
    });

    _controller.addListener(() {
      // Only update if user hasn't typed in the URL field manually
      if (!_hasUrlBeenEdited) {
        final newText = _controller.text
            .toLowerCase()
            .replaceAll(RegExp(r'\s+'), '-') // convert spaces to dashes
            .replaceAll(RegExp(r'[^a-z0-9\-]'), ''); // remove invalid characters

        _urlController.text = newText;
        _urlControllerValue.value = newText;
      }
    });
  }

  @override
  void dispose() {
    _urlFocusNode.dispose();
    _controller.dispose();
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double middleGap = 30;
    // return BlocBuilder<FileUploadBloc, FileUploadState>(builder: (context, state) {
    /* if (state.isLoading) {
        EasyLoading.show();
      } else {
        // workspaceImageLink = state.uploadCompleteData?.data?.filePath;
        EasyLoading.dismiss();
      } */
    return Center(
      child: Stack(
        children: [
          Form(
              key: _formKey,
              child: Container(
                padding: EdgeInsets.only(left: 50, right: 50, top: 50),
                width: 480,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: AppThemes.color2,
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 50),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RText(text: 'Set up your Workspace', style: AppThemes.frontStyle18(), color: AppThemes.color9),
                      SizedBox(
                        width: 380,
                        child: RText(
                            text: 'The workspace allows you to manage all your sites and projects in one place using the same Kuick Studio account.',
                            style: AppThemes.frontStyle16(),
                            color: AppThemes.color8),
                      ),
                      SizedBox(height: middleGap),
                      HoverBuilder(builder: (isHover) {
                        return authTextField(
                            context: context,
                            labelText: 'Workspace Name*',
                            hintTextString: 'Enter workspace name',
                            fillColor: AppThemes.color3,
                            borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5,
                            controller: _controller,
                            errorMessage: 'Please enter the workspace name',
                            inputType: InputType.Text,
                            isValidationRequired: true,
                            defaultValidator: true,
                            onValued: (val) {},
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Enter a valid workspace name (3 to 50 characters, letters/numbers only, no multiple spaces).';
                              }

                              final trimmedValue = value.trim();

                              if (trimmedValue.length < 3 || trimmedValue.length > 50) {
                                return 'Enter a valid workspace name (3 to 50 characters, letters/numbers only, no multiple spaces).';
                              }

                              final nameRegex = RegExp(r'^(?!.*  )[a-zA-Z0-9 ]+$');

                              if (!nameRegex.hasMatch(trimmedValue)) {
                                return 'Enter a valid workspace name (3 to 50 characters, letters/numbers only, no multiple spaces).';
                              }

                              return null; // valid
                            });
                      }),
                      RText(
                        text: 'Workspace Type*',
                        style: TextStyleTypography.typoNormalStyle14,
                        color: AppThemes.color9,
                        marginBottom: 6,
                      ),
                      BlocBuilder<WorkspaceBloc, WorkspaceState>(builder: (context, state) {
                        /*  if (!checkEmpty(state.workspaceType)) {
                            workSpaceType = state.workspaceType!;
                          } */
                        if (!checkEmpty(state.workspaceType)) {
                          workSpaceType = state.workspaceType!;
                          if (!workSpaceType.contains(_workSpaceType.value)) {
                            _workSpaceType.value = "";
                          }
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            HoverBuilder(builder: (isHover) {
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: isHover ? AppThemes.blueHoverColor : AppThemes.color5, width: 1),
                                  color: AppThemes.color3,
                                ),
                                child: RDropdown<String>(
                                  dropdownMargin: const EdgeInsets.only(top: 5),
                                  itemHoverColor: AppThemes.color7,
                                  menuItemColor: AppThemes.color5,
                                  itemBorderColor: AppThemes.color4,
                                  marginTop: 5,
                                  dropdownPadding: EdgeInsets.only(top: 5, bottom: 5),
                                  isDashboard: true,
                                  showCheckIcon: false,
                                  height: 44,
                                  width: 360,
                                  bgColor: AppThemes.color3,
                                  cornerRadius: 4,
                                  iconWidth: 17,
                                  padding: const EdgeInsets.only(left: 14.0),
                                  margin: 0.0,
                                  hintPadding: const EdgeInsets.only(left: 14.0),
                                  alignment: Alignment.centerLeft,
                                  expandIcon: RSVGIcon(
                                    imageName: "direction_up",
                                    imagePath: "svg",
                                    width: 20,
                                    height: 20,
                                    color: AppThemes.color8,
                                  ),
                                  icon: RSVGIcon(
                                    imageName: "down_arrow",
                                    imagePath: "svg",
                                    width: 20,
                                    height: 20,
                                    color: AppThemes.color8,
                                  ),
                                  borderColor: AppThemes.color5,
                                  activeColor: AppThemes.color4,
                                  items: workSpaceType,
                                  // selectedValue: !checkEmpty(_workSpaceType.value) ? _workSpaceType.value : null,
                                  selectedValue: workSpaceType.contains(_workSpaceType.value) ? _workSpaceType.value : null,

                                  // selectedValue: _workSpaceType.value,
                                  isSelectedEnable: true,
                                  itemAsString: (item) => item,
                                  onChanged: (value) {
                                    _workSpaceType.value = value;
                                  },
                                  style: AppThemes.frontStyle12(color: AppThemes.color8),
                                  hintStyle: AppThemes.frontStyle12(color: AppThemes.color8),
                                  itemTextStyle: AppThemes.frontStyle12(color: AppThemes.color9),
                                  defaultTextColor: AppThemes.color9,
                                  hint: "Select type",
                                ),
                              );
                            }),
                          ],
                        );
                      }),
                      SizedBox(height: middleGap),
                      ValueListenableBuilder(
                          valueListenable: _urlControllerValue,
                          builder: (context, val, child) {
                            return Container(
                              width: 360,
                              color: AppThemes.color5,
                              padding: const EdgeInsets.all(22.0),
                              child: Column(
                                children: [
                                  HoverBuilder(builder: (isHover) {
                                    return authTextField(
                                        maxLength: 50,
                                        lebelColor: AppThemes.color9,
                                        textColor: AppThemes.appColor,
                                        borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5,
                                        context: context,
                                        labelText: 'Site URL Prefix*',
                                        hintTextString: 'E.g.your site name',
                                        fillColor: AppThemes.color3,
                                        controller: _urlController,
                                        focusNode: _urlFocusNode,
                                        errorMessage: 'Please enter the site URL Prefix',
                                        inputType: InputType.Text,
                                        isValidationRequired: true,
                                        defaultValidator: true,
                                        onChange: (value) {
                                          _urlControllerValue.value = value;
                                        },
                                        validator: (value) {
                                          final prefixRegex = RegExp(r'^[a-z][a-z0-9-]{2,29}$');

                                          if (value == null || value.isEmpty) {
                                            return 'Enter a valid site prefix (lowercase letters, numbers, hyphens only, 3–30 chars).';
                                          }

                                          if (!prefixRegex.hasMatch(value)) {
                                            return 'Enter a valid site prefix (lowercase letters, numbers, hyphens only, 3–30 chars).';
                                          }

                                          return null; // valid
                                        });
                                  }),
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    height: 44,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      color: AppThemes.color7,
                                    ),
                                    child: Row(
                                      children: [
                                        RText(
                                          text: 'https://',
                                          style: TextStyleTypography.typoNormalStyle12,
                                          color: AppThemes.color8,
                                        ),
                                        Flexible(
                                            child: RText(
                                          text: val == '' ? 'yoursitename' : val,
                                          style: TextStyleTypography.typoNormalStyle12,
                                          color: AppThemes.color9,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        )),
                                        RText(
                                          text: '.kuickstudio.com',
                                          style: TextStyleTypography.typoNormalStyle12,
                                          color: AppThemes.color8,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                      SizedBox(height: middleGap),
                      widget.item == null
                          ? Container()
                          : getFileUploadUI(
                              label: "Image",
                              logo: workspaceImageLink,
                              labelText: 'Upload your workspace logo here',
                              onUpdateUrls: (logoUrl, favUrl) {
                                setState(() {
                                  workspaceImageUrl = logoUrl ?? '';
                                  // favIconImageUrl = favUrl ?? '';
                                });
                              },
                              onDeleteTap: () {
                                context.read<FileUploadBloc>().add(FileUploadResetEvent());
                                setState(() {
                                  workspaceImageUrl = null;
                                  workspaceImageLink = null;
                                });
                              },
                              onTap: () {
                                isLogoUpload.value = true;
                                _onFileUpload.call(isLogoUpload: true);
                              }),
                      widget.item == null ? Container() : SizedBox(height: middleGap),
                      HoverBuilder(builder: (isHovered) {
                        return CommonButton(
                          width: 360,
                          text: widget.item != null ? "Update Workspace" : "Create Workspace",
                          textColor: AppThemes.fixColor1,
                          color: isHovered ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                          onTap: () {
                            try {
                              if (_formKey.currentState!.validate() && !checkEmpty(_workSpaceType.value)) {
                                String imageUrl;
                                imageUrl = (checkEmpty(workspaceImageUrl) ? (checkEmpty(workspaceImageLink) ? '' : workspaceImageLink) : workspaceImageUrl!)!;
                                widget.item != null
                                    ? workSpaceBloc?.add(UpdateWorkspaceEvent(widget.item!.workspaceId.toString(), _controller.text, _workSpaceType.value, imageUrl, _urlController.text, () {},
                                        needOnBoardingCall: widget.isWelcomePopUp))
                                    : workSpaceBloc?.add(
                                        AddWorkspaceEvent(_controller.text, _workSpaceType.value, workspaceImageLink ?? "", _urlController.text, () {}, needOnBoardingCall: widget.isWelcomePopUp),
                                      );
                              } else if (checkEmpty(_workSpaceType.value)) {
                                showToastMessage(context, false, "Please Select workspace type");
                              }
                            } catch (e) {
                              showToastMessage(context, false, "Oops something went wrong!!! Try again.");
                            }
                          },
                        );
                      }),
                    ],
                  ),
                ),
              )),
          Positioned(
            top: 20,
            right: 20,
            child: Visibility(
              visible: widget.isShowClose,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: RSVGIcon(
                    imageName: 'cross',
                    imagePath: 'svg',
                    height: 12,
                    width: 12,
                    color: AppThemes.color9,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    // });
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    if (!mounted) return;
    PicFileResult result = await pickFiles(context: context, projectId: "1038", workspaceId: widget.item!.workspaceId.toString(), uploadType: "branding", isLogo: isLogoUpload);
    showToastMessage(context, result.status ?? false, result.msg);
    // print("result.url ${result.url}");
    if (result.url != null) {
      setState(() {
        workspaceImageLink = result.url;
        // print("workspaceImageLink $workspaceImageLink");
      });
    }
  }
}

String? validateProjectName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Please enter a project name';
  }

  final trimmedValue = value.trim();

  if (trimmedValue.length < 5) {
    return 'Project name must be at least 5 characters';
  }

  if (trimmedValue.length > 50) {
    return 'Project name must be less than 50 characters';
  }

  if (!RegExp(r'^[a-zA-Z0-9 _-]+$').hasMatch(trimmedValue)) {
    return 'Project name contains invalid characters';
  }

  return null; // valid
}
