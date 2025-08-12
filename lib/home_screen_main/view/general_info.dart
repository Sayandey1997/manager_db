// ignore_for_file: use_build_context_synchronously

/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/pic_file.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_widgets/upload_image_container.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';
import 'package:website_builder/features/select_template/utils/button_utils.dart';
import 'package:website_builder/features/select_template/utils/title_utils.dart';
import 'package:website_builder/hive_db_provider.dart';
import '../../../../core/common/constants/constants.dart';
import '../../../../core/r_widgets/r_column.dart';
import '../../../theme/data.dart';
import '../../models/get_project_response.dart';
import '../../utils/Textfield_utils.dart';
import '../../utils/common_header.dart';
import 'custom_switch.dart';
import 'file_upload/bloc/file_upload_event.dart';
import 'workspace/bloc/updated_work_space_bloc.dart';
import 'workspace/updated_workspace_model/new_workspace_model.dart';

class GeneralInfo extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName, Project project)? onMenuTapped;
  final String? leftItemClickIndex;

  const GeneralInfo({
    super.key,
    this.onNewProjectTap,
    this.onMenuTapped,
    required this.leftItemClickIndex,
  });

  @override
  State<GeneralInfo> createState() => _GeneralInfoState();
}

class _GeneralInfoState extends State<GeneralInfo> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  ValueNotifier<bool> isLogoUpload = ValueNotifier(true);
  String workSpaceId = '';
  var isOn = true;
  String? logoUrl;
  String? logoImageUrl;
  bool _isHoverUploadText = false;
  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    getWorkSpaceIdAsync();
    callBLocFunc();
  }

  Future<void> getWorkSpaceIdAsync() async {
    String id = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    setState(() {
      workSpaceId = id;
    });
  }

  void callBLocFunc() {
    if (!mounted) return;
    context.read<FileUploadBloc>().add(FileUploadResetEvent());
    context.read<UpdatedWorkSpaceBloc>().add(UpdatedWorkSpaceGetEvent(
          cmsprojectId: 0,
          cmsWorkspaceId: int.tryParse(workSpaceId) ?? 0,
        ));
  }

  @override
  void dispose() {
    ProjectInfoDataStore().clearData();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdatedWorkSpaceBloc, UpdatedWorkSpaceState>(
      listener: (context, state) {
        if (state is UpdatedWorkSpaceLoadedState && state.newWorkSpaceData.data.isNotEmpty) {
          WorkSpaceData? workspace = state.newWorkSpaceData.data.firstWhere(
            (workspace) => workspace.cmsWorkspaceId == workSpaceId,
            orElse: () => WorkSpaceData(
              cmsWorkspaceId: '',
              cmsWorkspaceName: '',
              cmsWorkspaceType: '',
              cmsWorkspaceWebsite: '',
              projectCount: '0',
              cmsDefaultWorkspace: '',
            ),
          );
          if (workspace.cmsWorkspaceId.isNotEmpty) {
            setState(() {
              _controller.text = workspace.cmsWorkspaceName;
              // isOn = workspace.cmsDefaultWorkspace.toLowerCase() == 'true';
              isOn = workspace.cmsDefaultWorkspace == '1';

              logoUrl = workspace.cmsWorkspaceLogo;
            });
          } else {
            SizedBox();
          }
        }
      },
      builder: (context, state) {
        if (state is UpdatedWorkSpaceLoadingState) {
          return const Center(
            child: Text('Loading...'),
          );
        } else if (state is UpdatedWorkSpaceLoadedState) {
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: Form(
              key: _formKey,
              child: RColumn(
                height: double.infinity,
                width: double.infinity,
                paddingBottom: 30.0,
                paddingTop: 30,
                paddingLeft: 30,
                paddingRight: 30,
                bgColor: AppThemes.color2,
                alignment: Alignment.centerLeft,
                children: [
                  CommonHeaderForAll(
                    title: "Start sharing your team's work on your profile",
                    subTitle:
                        "Create a public profile in Kuick Studio Marketplace to showcase your team's work and get noticed by the Kuick Studio Community",
                  ),
                  const SizedBox(height: 30),
                  CommonTemplateText(text: "Workspace", textType: TextType.headingTitle),
                  const SizedBox(height: 30),
                  CommonTemplateTextField(
                    onChanged: (val) {
                      _hasUserEdited = true;
                    },
                    controller: _controller,
                    height: 51,
                    helperTextString: '',
                    labelText: "Workspace Name",
                    hintText: "e.g, Olivia’s Workspace",
                    errorMessage: "Please Enter your custom Domain",
                    isValidationRequired: true,
                    onEditingComplete: () {},
                    onValued: (val) {},
                    validator: (value) => validateField(value, _controller.text),
                  ),
                  const SizedBox(height: 30),
                  RRow(
                    children: [
                      Expanded(
                        flex: 3,
                        child: RRow(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            getFileUploadUI(
                              label: "Image",
                              logo: logoUrl,
                              labelText: 'Upload your logo here',
                              onUpdateUrls: (logoUrl, favUrl) {
                                setState(() {
                                  logoImageUrl = logoUrl ?? '';
                                });
                              },
                              onTap: () {
                                isLogoUpload.value = true;
                                _onFileUpload(isLogoUpload: true);
                              },
                            ),
                            const SizedBox(width: 10),
                            RColumn(
                              children: [
                                // Upload instruction and text
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: RRow(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RSVGIcon(
                              imageName: "email_notification",
                              imagePath: "svg",
                              color: AppThemes.color9,
                              height: 57,
                              width: 57,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: RColumn(
                                children: [
                                  CommonTemplateText(
                                    text: "Default Workspace",
                                    textType: TextType.title,
                                  ),
                                  CommonTemplateText(
                                    text: "Display this workspace after logging in",
                                    textType: TextType.subtitle,
                                    style: AppThemes.frontStyle12().copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppThemes.color8,
                                      fontFamily: 'Inter',
                                      wordSpacing: 1.67,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            CustomSwitch(
                              value: isOn,
                              onChanged: (val) {
                                setState(() => isOn = val);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  CommonTemplateButton(
                    onPressed: _saveButton,
                    text: 'Save Info',
                    buttonType: ButtonType.fillButton,
                    buttonWidth: 105,
                  ),
                ],
              ),
            ),
          );
        } else {
          return const Center(
            child: Text('Error Page'),
          );
        }
      },
    );
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    EasyLoading.show();
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    PicFileResult result = await pickFiles(
      context: context,
      projectId: "1038",
      workspaceId: workSpaceId,
      uploadType: "branding",
      isLogo: isLogoUpload,
    );
    if (result.url != null) {
      showToastMessage(context, result.status ?? false, result.msg);
      logoUrl = result.url;
      setState(() {});
    } else {
      showToastMessage(context, result.status ?? false, result.msg);
    }
    EasyLoading.dismiss();
  }

  void _saveButton() {
    String x = '0';
    if (isOn) {
      x = '1';
    } else {
      x = '0';
    }

    if (_formKey.currentState!.validate()) {
      context.read<UpdatedWorkSpaceBloc>().add(UpdatedWorkSpacePostEvent(
            cmsWorkspaceId: workSpaceId,
            cmsWorkspaceName: _controller.text,
            cmsWorkspaceLogo: logoImageUrl ?? '',
            setWorkspaceDefault: x,
            cmsWorkspaceType: '',
            cmsWorkspaceWebsite: '',
            cmsWorkspaceAddress: '',
            cmsWorkspaceContactNumber: '',
            cmsWorkspaceEmail: '',
            cmsWorkspaceGstNumber: '',
            cmsWorkspaceNotes: '',
          ));
    }
  }

  String? validateField(String? value, String? controller) {
    if (value == null || value.isEmpty) {
      return "This Field is Empty";
    }
    return null; // valid
  }
}
*/

/*

 void _saveButton() {
    if (_formKey.currentState!.validate()) {
      // final workspaceState = context.read<WorkspaceBloc>().state;
      final fileUploadState = context.read<FileUploadBloc>().state;

      // if (workspaceState.items.isEmpty) return;

      // final currentWorkspace = workspaceState.items.first;
      final String workspaceName = _controller.text.trim();
      final int isDefault = isOn ? 1 : 0;
      /*final String workspaceLogo = logoUrl ?? currentWorkspace.workspaceLogo ?? '';
      print('logoUrl : $logoUrl');*/
      // final String workspaceLogo = fileUploadState.logoUrl ?? logoUrl ?? currentWorkspace.workspaceLogo ?? '';

      // context.read<WorkspaceBloc>().add(
      //       EditWorkspaceEvent(
      //         workspaceId: currentWorkspace.workspaceId ?? 0,
      //         workspaceName: workspaceName,
      //         workspaceLogo: workspaceLogo,
      //         setAsDefault: isDefault,
      //       ),
      //     );

      _hasUserEdited = false;
    }
  }

  */
/*
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/q_editor/helper/hoverbuilder.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/pic_file.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_widgets/upload_image_container.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';
import 'package:website_builder/features/select_template/utils/button_utils.dart';
import 'package:website_builder/features/select_template/utils/title_utils.dart';
import 'package:website_builder/hive_db_provider.dart';
import '../../../../core/common/constants/constants.dart';
import '../../../../core/r_widgets/r_column.dart';
import '../../../theme/data.dart';
import '../../models/get_project_response.dart';
import '../../utils/Textfield_utils.dart';
import '../../utils/common_header.dart';
import 'custom_switch.dart';
import 'file_upload/bloc/file_upload_event.dart';

class GeneralInfo extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName, Project project)? onMenuTapped;
  final String? leftItemClickIndex;

  const GeneralInfo({
    super.key,
    this.onNewProjectTap,
    this.onMenuTapped,
    required this.leftItemClickIndex,
  });

  @override
  State<GeneralInfo> createState() => _GeneralInfoState();
}

class _GeneralInfoState extends State<GeneralInfo> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  ValueNotifier<bool> isLogoUpload = ValueNotifier(true);
  var isOn = true;
  String? logoUrl;
  String? logoImageUrl;
  // Add hover state here
  // bool _isHoverUploadText = false;
  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    context.read<FileUploadBloc>().add(FileUploadResetEvent());
    final state = context.read<WorkspaceBloc>().state;
    if (state.items.isNotEmpty) {
      _controller.text = state.items.first.workspaceName ?? '';
      isOn = (state.items.first.defaultWorkspace == 1) ? true : false;
    }
  }

  @override
  void dispose() {
    //BlocProvider.of<FileUploadBloc>(context).state.copyWith(logoUrl:"",uploadCompleteData: null,logoUpload: null,favIconUpload: null,favUrl: null);
    ProjectInfoDataStore().clearData();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkspaceBloc, WorkspaceState>(builder: (ctx, state) {
      if (!_hasUserEdited && state.items.isNotEmpty) {
        final workspaceName = state.items.first.workspaceName;
        logoUrl = state.items.first.workspaceLogo;

      print('sdf${logoImageUrl}');
        // isOn = state.items.first.workspaceType

        if (_controller.text != workspaceName) {
          _controller.text = workspaceName ?? '';
        }
      }
      final Workspace? data = !checkEmpty(state.items) ? state.items.first : null;
      BlocProvider.of<FileUploadBloc>(context).state.copyWith(logoUrl: data?.workspaceUrl ?? "");
      return BlocBuilder<FileUploadBloc, FileUploadState>(builder: (context, fileUploadState) {
        // final currentLogo = fileUploadState.logoUrl ?? logoUrl;
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Form(
            key: _formKey,
            child: RColumn(
              height: double.infinity,
              width: double.infinity,
              paddingBottom: 30.0,
              paddingTop: 30,
              paddingLeft: 30,
              paddingRight: 30,
              bgColor: AppThemes.color2,
              alignment: Alignment.centerLeft,
              children: [
                CommonHeaderForAll(
                  title: "Start sharing your team's work on your profile",
                  subTitle: "Create a public profile in Kuick Studio Marketplace to showcase your team's work and get noticed by the Kuick Studio Comunity",
                ),
                const SizedBox(
                  height: 30,
                ),
                CommonTemplateText(text: "Workspace", textType: TextType.headingTitle),
                const SizedBox(
                  height: 30,
                ),
                CommonTemplateTextField(
                  onChanged: (val) {
                    _hasUserEdited = true;
                  },
                  controller: _controller,
                  height: 61,
                  helperTextString: '',
                  labelText: "Workspace Name",
                  hintText: "e.g, Olivia’s Workspace",
                  errorMessage: "Please Enter your custom Domain",
                  isValidationRequired: true,
                  onEditingComplete: () {},
                  onValued: (val) {},
                  validator: (value) => validateField(value, _controller.text),
                ),
                const SizedBox(
                  height: 30,
                ),

                RRow(
                  children: [
                    Expanded(
                      flex: 3,
                      child: RRow(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // getFileUploadUI(logoUrl, () {
                          //   _onFileUpload(isLogoUpload: true);
                          // }),
                          getFileUploadUI(
                              label: "Image",
                              logo: logoUrl,
                              labelText: 'Upload your logo here',
                              onUpdateUrls: (logoUrl, favUrl) {
                                setState(() {
                                  logoImageUrl = logoUrl ?? '';
                                  // favIconImageUrl = favUrl ?? '';
                                });
                              },
                              onDeleteTap: () {
                                context.read<FileUploadBloc>().add(FileUploadResetEvent());
                                setState(() {
                                  logoImageUrl = '';
                                  logoUrl = '';
                                });
                              },
                              onTap: () {
                                isLogoUpload.value = true;
                                _onFileUpload.call(isLogoUpload: true);
                              }),
                          const SizedBox(width: 10),
                          RColumn(
                            children: [
                              // Upload instruction and text
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: RRow(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RSVGIcon(
                            imageName: "email_notification",
                            imagePath: "svg",
                            color: AppThemes.color9,
                            height: 57,
                            width: 57,
                          ),
                          const SizedBox(
                            width: 12,
                          ),
                          // CircleAvatar( backgroundColor: Colors.transparent, radius: 25, child: Icon(Icons.mail_outline)),
                          Expanded(
                            child: RColumn(
                              children: [
                                CommonTemplateText(
                                  text: "Default Workspace",
                                  textType: TextType.title,
                                ),
                                CommonTemplateText(
                                  text: "Display this workspace after logging in",
                                  textType: TextType.subtitle,
                                  style: AppThemes.frontStyle12().copyWith(fontWeight: FontWeight.w600, color: AppThemes.color8, fontFamily: 'Inter', wordSpacing: 1.67),
                                ),
                              ],
                            ),
                          ),
                          // const Spacer(),
                          // Switch stays interactive
                          CustomSwitch(
                            value: isOn,
                            onChanged: (val) {
                              setState(() => isOn = val);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),


                const SizedBox(
                  height: 30,
                ),
                CommonTemplateButton(onPressed: () => _saveButton(), text: 'Save Info', buttonType: ButtonType.fillButton, buttonWidth: 105),
              ],
            ),
          ),
        );
      });
    });
  }


Widget getFileUploadUI({
  String? label,
  VoidCallback? onTap,
  String? logo,
  String? fav,
  String? labelText,
  Function(String? logoUrl, String? favUrl)? onUpdateUrls,
  void Function()? onDeleteTap,
}) {
  return BlocBuilder<FileUploadBloc, FileUploadState>(
    builder: (context, state) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (onUpdateUrls != null) {
          onUpdateUrls(state.logoUrl, state.favUrl);
        }
      });
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Align(
          //   alignment: Alignment.centerLeft,
          //   child: RText(
          //     marginBottom: 6,
          //     text: label ?? '',
          //     style: AppThemes.frontStyle14(),
          //   ),
          // ),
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
                    imageUrl: label.toString().toLowerCase() == "favicon" ? state.favUrl ?? fav : state.logoUrl ?? logo,
                    onTap: onDeleteTap,
                  ),
                ),
                Align(
                  child: Container(
                    padding: EdgeInsets.only(top: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        HoverBuilder(builder: (isHover) {
                          return RichText(
                            text: TextSpan(
                              children: <TextSpan>[
                                TextSpan(
                                  text: label.toString().toLowerCase() == "logo"
                                      ? (!checkEmpty(state.logoUrl) || !checkEmpty(logo) ? 'Replace your logo here' : 'Upload your logo here')
                                      : label.toString().toLowerCase() == "favicon"
                                          ? (!checkEmpty(state.favUrl) || !checkEmpty(logo) ? 'Replace your favicon here' : 'Upload your favicon here')
                                          : label.toString().toLowerCase() == "image"
                                              ? (!checkEmpty(state.logoUrl) || !checkEmpty(logo) ? 'Replace your image here' : 'Upload your image here')
                                              : 'Upload your file here',
                                  style: AppThemes.frontStyle14().copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: isHover ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                    decoration: isHover ? TextDecoration.underline : null,
                                    decorationColor: AppThemes.appColor,
                                  ),
                                  recognizer: TapGestureRecognizer()..onTap = onTap,
                                ),
                              ],
                            ),
                          );
                        }),
                        RichText(
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text: '400 x 400 px min, 4MB max',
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
                                text: 'Allowed file type: jpg, jpeg, png',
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

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    EasyLoading.show();
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    PicFileResult result = await pickFiles(context: context, projectId: "1038", workspaceId: workSpaceId, uploadType: "branding", isLogo: isLogoUpload);
    if (result.url != null) {
      showToastMessage(context, result.status ?? false, result.msg);
      //context.read<FileUploadBloc>().add(LogoUploaded(result.url!));
      logoUrl = result.url;
      setState(() {});
    } else {
      showToastMessage(context, result.status ?? false, result.msg);
    }
    EasyLoading.dismiss();
  }

  void _saveButton() {
    if (_formKey.currentState!.validate()) {
      final workspaceState = context.read<WorkspaceBloc>().state;
      final fileUploadState = context.read<FileUploadBloc>().state;

      if (workspaceState.items.isEmpty) return;

      final currentWorkspace = workspaceState.items.first;
      final String workspaceName = _controller.text.trim();
      final int isDefault = isOn ? 1 : 0;
      /*final String workspaceLogo = logoUrl ?? currentWorkspace.workspaceLogo ?? '';
      print('logoUrl : $logoUrl');*/
      final String workspaceLogo = fileUploadState.logoUrl ?? logoUrl ?? currentWorkspace.workspaceLogo ?? '';

      context.read<WorkspaceBloc>().add(
            EditWorkspaceEvent(
              workspaceId: currentWorkspace.workspaceId ?? 0,
              workspaceName: workspaceName,
              workspaceLogo: workspaceLogo,
              setAsDefault: isDefault,
            ),
          );

      _hasUserEdited = false;
    }
  }

  String? validateField(String? value, String? controller) {
    if (value == null || value.trim().isEmpty) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    final trimmedValue = value.trim();

    if (trimmedValue.length < 3 || trimmedValue.length > 50) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    final validRegex = RegExp(r'^[a-zA-Z0-9 ]+$');
    if (!validRegex.hasMatch(trimmedValue)) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    return null; // valid
  }
}
 */
/* working properly
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/q_editor/helper/hoverbuilder.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/pic_file.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';
import 'package:website_builder/features/select_template/utils/button_utils.dart';
import 'package:website_builder/features/select_template/utils/title_utils.dart';
import 'package:website_builder/hive_db_provider.dart';
import '../../../../core/common/constants/constants.dart';
import '../../../../core/r_widgets/r_column.dart';
import '../../../theme/data.dart';
import '../../models/get_project_response.dart';
import '../../utils/Textfield_utils.dart';
import '../../utils/common_header.dart';
import 'custom_switch.dart';
import 'file_upload/bloc/file_upload_event.dart';
import 'workspace/workspace_widgets/upload_image_container.dart';

class GeneralInfo extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName, Project project)? onMenuTapped;
  final String? leftItemClickIndex;

  const GeneralInfo({
    super.key,
    this.onNewProjectTap,
    this.onMenuTapped,
    required this.leftItemClickIndex,
  });

  @override
  State<GeneralInfo> createState() => _GeneralInfoState();
}

class _GeneralInfoState extends State<GeneralInfo> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  final ValueNotifier<bool> isLogoUpload = ValueNotifier(true);
  bool _isDefaultWorkspace = true;
  var isOn = true;
  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    _initializeWorkspaceState();
  }

  void _initializeWorkspaceState() {
    final state = context.read<WorkspaceBloc>().state;
    if (state.items.isNotEmpty) {
      _controller.text = state.items.first.workspaceName ?? '';
      _isDefaultWorkspace = state.items.first.defaultWorkspace == 1;
      final workspaceLogo = state.items.first.workspaceLogo;
      if (workspaceLogo != null && workspaceLogo.isNotEmpty) {
        context.read<FileUploadBloc>().add(UploadFileEvent(url: workspaceLogo, isLogo: true));
      } else {
        context.read<FileUploadBloc>().add(FileUploadResetEvent());
      }
    } else {
      context.read<FileUploadBloc>().add(FileUploadResetEvent());
    }
  }

  @override
  void dispose() {
    ProjectInfoDataStore().clearData();
    _controller.dispose();
    isLogoUpload.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkspaceBloc, WorkspaceState>(
      builder: (context, workspaceState) {
        if (!_hasUserEdited && workspaceState.items.isNotEmpty) {
          _controller.text = workspaceState.items.first.workspaceName ?? '';
          _isDefaultWorkspace =( workspaceState.items.first.defaultWorkspace == 1)? true : false;
          isOn = (workspaceState.items.first.defaultWorkspace == 1) ? true : false;
        }
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Form(
            key: _formKey,
            child: RColumn(
              height: double.infinity,
              width: double.infinity,
              paddingBottom: 30.0,
              paddingTop: 30,
              paddingLeft: 30,
              paddingRight: 30,
              bgColor: AppThemes.color2,
              alignment: Alignment.centerLeft,
              children: [
                CommonHeaderForAll(
                  title: "Start sharing your team's work on your profile",
                  subTitle:
                      "Create a public profile in Kuick Studio Marketplace to showcase your team's work and get noticed by the Kuick Studio Community",
                ),
                const SizedBox(height: 30),
                CommonTemplateText(text: "Workspace", textType: TextType.headingTitle),
                const SizedBox(height: 30),
                CommonTemplateTextField(
                  onChanged: (val) {
                    _hasUserEdited = true;
                  },
                  controller: _controller,
                  height: 61,
                  helperTextString: '',
                  labelText: "Workspace Name",
                  hintText: "e.g, Olivia’s Workspace",
                  errorMessage: "Please Enter your custom Domain",
                  isValidationRequired: true,
                  onEditingComplete: () {},
                  onValued: (val) {},
                  validator: (value) => validateField(value, _controller.text),
                ),
                const SizedBox(height: 30),
                RRow(
                  children: [
                    Expanded(
                      flex: 3,
                      child: FileUploadUI(
                        label: "Image",
                        onTap: () => _onFileUpload(isLogoUpload: true),
                        onDeleteTap: () {
                          context.read<FileUploadBloc>().add(FileUploadResetEvent());
                        },
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: RRow(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RSVGIcon(
                            imageName: "email_notification",
                            imagePath: "svg",
                            color: AppThemes.color9,
                            height: 57,
                            width: 57,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: RColumn(
                              children:
                              [
                                CommonTemplateText(
                                  text: "Default Workspace",
                                  textType: TextType.title,
                                ),
                                CommonTemplateText(
                                  text: "Display this workspace after logging in",
                                  textType: TextType.subtitle,
                                  style: AppThemes.frontStyle12().copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppThemes.color8,
                                    fontFamily: 'Inter',
                                    wordSpacing: 1.67,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          /* CustomSwitch(
                            value: _isDefaultWorkspace,
                            onChanged: (val) {
                              setState(() => _isDefaultWorkspace = val);
                            },
                          ), */
                          CustomSwitch(
                            value: isOn,
                            onChanged: (val) {
                              setState(() => isOn = val);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                CommonTemplateButton(
                  onPressed: _saveButton,
                  text: 'Save Info',
                  buttonType: ButtonType.fillButton,
                  buttonWidth: 105,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    EasyLoading.show();
    final workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    final result = await pickFiles(
      context: context,
      projectId: "1038",
      workspaceId: workSpaceId,
      uploadType: "branding",
      isLogo: isLogoUpload,
    );
    if (result.url != null) {
      showToastMessage(context, result.status ?? false, result.msg);
      context.read<FileUploadBloc>().add(UploadFileEvent(url: result.url!, isLogo: isLogoUpload));
    } else {
      showToastMessage(context, result.status ?? false, result.msg);
    }
    EasyLoading.dismiss();
  }

  void _saveButton() {
    if (_formKey.currentState!.validate()) {
      final workspaceState = context.read<WorkspaceBloc>().state;
      final fileUploadState = context.read<FileUploadBloc>().state;

      if (workspaceState.items.isEmpty) return;

      final currentWorkspace = workspaceState.items.first;
      final workspaceName = _controller.text.trim();
      final isDefault = _isDefaultWorkspace ? 1 : 0;
      final workspaceLogo = fileUploadState.logoUrl ?? currentWorkspace.workspaceLogo ?? '';

      context.read<WorkspaceBloc>().add(
            EditWorkspaceEvent(
              workspaceId: currentWorkspace.workspaceId ?? 0,
              workspaceName: workspaceName,
              workspaceLogo: workspaceLogo,
              setAsDefault: isDefault,
            ),
          );

      _hasUserEdited = false;
    }
  }

  String? validateField(String? value, String? controller) {
    if (value == null || value.trim().isEmpty) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    final trimmedValue = value.trim();

    if (trimmedValue.length < 3 || trimmedValue.length > 50) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    final validRegex = RegExp(r'^[a-zA-Z0-9 ]+$');
    if (!validRegex.hasMatch(trimmedValue)) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    return null;
  }
}

class FileUploadUI extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final VoidCallback? onDeleteTap;

  const FileUploadUI({
    super.key,
    required this.label,
    this.onTap,
    this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<FileUploadBloc, FileUploadState, String?>(
      selector: (state) => state.logoUrl,
      builder: (context, logoUrl) {
        return RContainer(
          height: 78,
          width: 305,
          child: Row(
            spacing: 12,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              InkWell(
                onTap: onTap,
                child: UploadImageContainer(
                  imageUrl: logoUrl,
                  onTap: onDeleteTap,
                ),
              ),
              Align(
                child: Container(
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      HoverBuilder(builder: (isHover) {
                        return RichText(
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text: checkEmpty(logoUrl) ? 'Upload your image here' : 'Replace your image here',
                                style: AppThemes.frontStyle14().copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: isHover ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                  decoration: isHover ? TextDecoration.underline : null,
                                  decorationColor: AppThemes.appColor,
                                ),
                                recognizer: TapGestureRecognizer()..onTap = onTap,
                              ),
                            ],
                          ),
                        );
                      }),
                      RichText(
                        text: TextSpan(
                          children: <TextSpan>[
                            TextSpan(
                              text: '400 x 400 px min, 4MB max',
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
                              text: 'Allowed file type: jpg, jpeg, png',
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
        );
      },
    );
  }
}
 */

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/q_editor/helper/hoverbuilder.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/pic_file.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import 'package:website_builder/features/select_template/utils/button_utils.dart';
import 'package:website_builder/features/select_template/utils/title_utils.dart';
import 'package:website_builder/hive_db_provider.dart';
import '../../../../core/common/constants/constants.dart';
import '../../../../core/r_widgets/r_column.dart';
import '../../../../widgets/upload_progress/upload_progress_widget.dart';
import '../../../theme/data.dart';
import '../../models/get_project_response.dart';
import '../../utils/Textfield_utils.dart';
import '../../utils/common_header.dart';
import '../shimmer/general_info_workspace_shimmer.dart';
import 'custom_switch.dart';
import 'file_upload/bloc/file_upload_event.dart';
import 'workspace/workspace_widgets/upload_image_container.dart';

class GeneralInfo extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName, Project project)? onMenuTapped;
  final String? leftItemClickIndex;

  const GeneralInfo({
    super.key,
    this.onNewProjectTap,
    this.onMenuTapped,
    required this.leftItemClickIndex,
  });

  @override
  State<GeneralInfo> createState() => _GeneralInfoState();
}

class _GeneralInfoState extends State<GeneralInfo> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  final ValueNotifier<bool> isLogoUpload = ValueNotifier(true);
  bool _isDefaultWorkspace = true;
  bool _hasTextFieldEdited = false;
  bool _hasSwitchEdited = false;
  bool _isSaving = false;
  int? _currentWorkspaceId;
  bool _deleteUrlFlag = false;
  bool _isLoading=true;

  @override
  void initState() {
    super.initState();
    _initializeWorkspaceState();
    /* Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _isLoading = false;
      });
    }); */
  }

  void _initializeWorkspaceState() {
    final state = context.read<WorkspaceBloc>().state;
    if (state.items.isNotEmpty) {
      _currentWorkspaceId = state.items.first.workspaceId;
      _controller.text = state.items.first.workspaceName ?? '';
      _isDefaultWorkspace = state.items.first.defaultWorkspace == 1;
      final workspaceLogo = state.items.first.workspaceLogo;
      if (workspaceLogo != null && workspaceLogo.isNotEmpty) {
        context.read<FileUploadBloc>().add(UploadFileEvent(url: workspaceLogo, isLogo: true));
      } else {
        context.read<FileUploadBloc>().add(FileUploadResetEvent());
      }
    } else {
      _currentWorkspaceId = null;
      context.read<FileUploadBloc>().add(FileUploadResetEvent());
    }
  }

  @override
  void dispose() {
    ProjectInfoDataStore().clearData();
    _controller.dispose();
    isLogoUpload.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkspaceBloc, WorkspaceState>(
      builder: (context, workspaceState) {
        if (workspaceState.items.isNotEmpty) {
          final newWorkspaceId = workspaceState.items.first.workspaceId;
          if (newWorkspaceId != _currentWorkspaceId && !_isSaving) {
            // Workspace changed externally, reset flags and update state
            _currentWorkspaceId = newWorkspaceId;
            _hasTextFieldEdited = false;
            _hasSwitchEdited = false;
            _controller.text = workspaceState.items.first.workspaceName ?? '';
            _isDefaultWorkspace = workspaceState.items.first.defaultWorkspace == 1;
            final workspaceLogo = workspaceState.items.first.workspaceLogo;
            if (workspaceLogo != null && workspaceLogo.isNotEmpty) {
              context.read<FileUploadBloc>().add(UploadFileEvent(url: workspaceLogo, isLogo: true));
            } else {
              context.read<FileUploadBloc>().add(FileUploadResetEvent());
            }
          } else if (!_isSaving) {
            // Only update if user hasn't edited and not saving
            if (!_hasTextFieldEdited) {
              _controller.text = workspaceState.items.first.workspaceName ?? '';
            }
            if (!_hasSwitchEdited) {
              _isDefaultWorkspace = workspaceState.items.first.defaultWorkspace == 1;
            }
          }
          // Reset _isSaving if the save operation completed (same workspaceId with updated data)
          if (_isSaving && newWorkspaceId == _currentWorkspaceId) {
            _isSaving = false;
          }
        } else if (_currentWorkspaceId != null && !_isSaving) {
          // Workspace cleared, reset state
          _currentWorkspaceId = null;
          _hasTextFieldEdited = false;
          _hasSwitchEdited = false;
          _controller.text = '';
          _isDefaultWorkspace = true;
          context.read<FileUploadBloc>().add(FileUploadResetEvent());
        }
        return Container(
          color: Colors.transparent,
          child: Form(
            key: _formKey,
            child: RColumn(
              height: double.infinity,
              width: double.infinity,
              paddingBottom: 30.0,
              paddingTop: 30,
              paddingLeft: 30,
              paddingRight: 30,
              bgColor: AppThemes.color2,
              alignment: Alignment.centerLeft,
              children: [
                CommonHeaderForAll(
                  title: "Start sharing your team's work on your profile",
                  subTitle: "Create a public profile in Kuick Studio Marketplace to showcase your team's work and get noticed by the Kuick Studio Community",
                ),
                const SizedBox(height: 30),
                CommonTemplateText(text: "Workspace", textType: TextType.headingTitle),
                const SizedBox(height: 30),
                workspaceState.isLoading
                    ? GeneralInfoWorkspaceShimmer()
                    : Column(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonTemplateTextField(
                            onChanged: (val) {
                              setState(() {
                                _hasTextFieldEdited = true;
                              });
                            },
                            controller: _controller,
                            height: 61,
                            helperTextString: '',
                            labelText: "Workspace Name",
                            hintText: "e.g, Olivia’s Workspace",
                            errorMessage: "Please Enter your custom Domain",
                            isValidationRequired: true,
                            onEditingComplete: () {},
                            onValued: (val) {},
                            validator: (value) => validateField(value, _controller.text),
                          ),
                          const SizedBox(height: 30),
                          RRow(
                            children: [
                              Expanded(
                                flex: 3,
                                child: FileUploadUI(
                                  label: "Image",
                                  onTap: () => _onFileUpload(isLogoUpload: true),
                                  onDeleteTap: () {
                                    _deleteUrlFlag = true;
                                    context.read<FileUploadBloc>().add(FileUploadResetEvent());
                                  },
                                ),
                              ),    
                              Expanded(
                                flex: 2,
                                child: RRow(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    RSVGIcon(
                                      imageName: "email_notification",
                                      imagePath: "svg",
                                      color: AppThemes.color9,
                                      height: 57,
                                      width: 57,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: RColumn(
                                        children: [
                                          CommonTemplateText(
                                            text: "Default Workspace",
                                            textType: TextType.title,
                                          ),
                                          CommonTemplateText(
                                            text: "Display this workspace after logging in",
                                            textType: TextType.subtitle,
                                            style: AppThemes.frontStyle12().copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: AppThemes.color8,
                                              fontFamily: 'Inter',
                                              wordSpacing: 1.67,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    CustomSwitch(
                                      value: _isDefaultWorkspace,
                                      onChanged: (val) {
                                        setState(() {
                                          _isDefaultWorkspace = val;
                                          _hasSwitchEdited = true;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          CommonTemplateButton(
                            onPressed: _saveButton,
                            text: 'Save Info',
                            buttonType: ButtonType.fillButton,
                            buttonWidth: 105,
                          ),
                        ],
                      ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    // EasyLoading.show();
    final workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    final result = await pickFiles(
      context: context,
      projectId: "1038",
      workspaceId: workSpaceId,
      uploadType: "branding",
      isLogo: isLogoUpload,
    );
    if (result.url != null) {
      showToastMessage(context, result.status ?? false, result.msg);
      context.read<FileUploadBloc>().add(UploadFileEvent(url: result.url!, isLogo: isLogoUpload));
    } else {
      showToastMessage(context, result.status ?? false, result.msg);
    }
    // EasyLoading.dismiss();
  }

  void _saveButton() {
    if (_formKey.currentState!.validate()) {
      final workspaceState = context.read<WorkspaceBloc>().state;
      final fileUploadState = context.read<FileUploadBloc>().state;

      if (workspaceState.items.isEmpty) return;

      final currentWorkspace = workspaceState.items.first;
      final workspaceName = _controller.text.trim();
      final isDefault = _isDefaultWorkspace ? 1 : 0;
      if (_deleteUrlFlag) {}
      // final workspaceLogo = fileUploadState.logoUrl ?? currentWorkspace.workspaceLogo ?? '';
      final workspaceLogo = _deleteUrlFlag ? (fileUploadState.logoUrl ?? '') : (fileUploadState.logoUrl ?? currentWorkspace.workspaceLogo ?? '');

      setState(() {
        _isSaving = true;
      });

      context.read<WorkspaceBloc>().add(
            EditWorkspaceEvent(
              workspaceId: currentWorkspace.workspaceId ?? 0,
              workspaceName: workspaceName,
              workspaceLogo: workspaceLogo,
              setAsDefault: isDefault,
            ),
          );
    }
  }

  String? validateField(String? value, String? controller) {
    if (value == null || value.trim().isEmpty) {
      return "3–50 chars; only A–Z, 0–9, _, -, @";
    }

    final trimmedValue = value.trim();

    if (trimmedValue.length < 3 || trimmedValue.length > 50) {
      return "3–50 chars; only A–Z, 0–9, _, -, @";
    }

    // Regex allows only valid characters including single spaces
    final validRegex = RegExp(r'^[a-zA-Z0-9@_\-\s]{3,50}$');

    if (!validRegex.hasMatch(trimmedValue)) {
      return "3–50 chars; only A–Z, 0–9, _, -, @";
    }

    // Reject if multiple consecutive spaces are found
    if (trimmedValue.contains(RegExp(r'\s{2,}'))) {
      return "No multiple spaces allowed.";
    }

    return null;
  }
}

class FileUploadUI extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final VoidCallback? onDeleteTap;

  const FileUploadUI({
    super.key,
    required this.label,
    this.onTap,
    this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<FileUploadBloc, FileUploadState, String?>(
      selector: (state) => state.logoUrl,
      builder: (context, logoUrl) {
        return RContainer(
          height: 78,
          width: 305,
          child: Row(
            spacing: 12,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              InkWell(
                onTap: onTap,
                child: UploadImageContainer(
                  imageUrl: logoUrl,
                  onTap: onDeleteTap,
                ),
              ),
              Align(
                child: Container(
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      HoverBuilder(builder: (isHover) {
                        return RichText(
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text: checkEmpty(logoUrl) ? 'Upload your image here' : 'Replace your image here',
                                style: AppThemes.frontStyle14().copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: isHover ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                  decoration: isHover ? TextDecoration.underline : null,
                                  decorationColor: AppThemes.appColor,
                                ),
                                recognizer: TapGestureRecognizer()..onTap = onTap,
                              ),
                            ],
                          ),
                        );
                      }),
                      RichText(
                        text: TextSpan(
                          children: <TextSpan>[
                            TextSpan(
                              text: '400 x 400 px min, 4MB max',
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
                              text: 'Allowed file type: jpg, jpeg, png',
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
        );
      },
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/bloc/file_upload_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/pic_file.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
import 'package:website_builder/features/select_template/models/get_workspace_response.dart';
import 'package:website_builder/features/select_template/utils/button_utils.dart';
import 'package:website_builder/features/select_template/utils/title_utils.dart';
import 'package:website_builder/hive_db_provider.dart';
import '../../../../core/common/constants/constants.dart';
import '../../../../core/r_widgets/r_column.dart';
import '../../../theme/data.dart';
import '../../models/get_project_response.dart';
import '../../utils/Textfield_utils.dart';
import '../../utils/common_header.dart';
import 'custom_switch.dart';
import 'file_upload/bloc/file_upload_event.dart';
import 'project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'workspace/workspace_widgets/upload_image_container.dart';

// Wrapper widget to fetch WorkspaceBloc data
class GeneralInfoWrapper extends StatelessWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName, Project project)? onMenuTapped;
  final String? leftItemClickIndex;

  const GeneralInfoWrapper({
    super.key,
    this.onNewProjectTap,
    this.onMenuTapped,
    required this.leftItemClickIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<WorkspaceBloc, WorkspaceState, Workspace?>(
      selector: (state) => state.items.isNotEmpty ? state.items.first : null,
      builder: (context, workspace) {
        return GeneralInfo(
          onNewProjectTap: onNewProjectTap,
          onMenuTapped: onMenuTapped,
          leftItemClickIndex: leftItemClickIndex,
          initialWorkspace: workspace,
        );
      },
    );
  }
}

class GeneralInfo extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName, Project project)? onMenuTapped;
  final String? leftItemClickIndex;
  final Workspace? initialWorkspace;
  // final Workspace initialWorkspacez;

  const GeneralInfo({
    super.key,
    this.onNewProjectTap,
    this.onMenuTapped,
    required this.leftItemClickIndex,
    this.initialWorkspace,
    // required this.initialWorkspacez,
  });

  @override
  State<GeneralInfo> createState() => _GeneralInfoState();
}

class _GeneralInfoState extends State<GeneralInfo> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  ValueNotifier<bool> isLogoUpload = ValueNotifier(true);
  late bool isOn;
  String? logoUrl;
  String? logoImageUrl;
  bool _isHoverUploadText = false;
  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    context.read<FileUploadBloc>().add(FileUploadResetEvent());
    if (widget.initialWorkspace != null) {
      _controller.text = widget.initialWorkspace!.workspaceName ?? '';
      isOn = (widget.initialWorkspace!.defaultWorkspace == 1);
      logoUrl = widget.initialWorkspace!.workspaceLogo;
    } else {
      isOn = false;
    }
  }

  @override
  void dispose() {
    ProjectInfoDataStore().clearData();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkspaceBloc, WorkspaceState>(
      builder: (context, state) {

        return BlocBuilder<FileUploadBloc, FileUploadState>(
          builder: (context, fileUploadState) {
            return Scaffold(
              backgroundColor: Colors.transparent,
              body: Form(
                key: _formKey,
                child: RColumn(
                  height: double.infinity,
                  width: double.infinity,
                  paddingBottom: 30.0,
                  paddingTop: 30,
                  paddingLeft: 30,
                  paddingRight: 30,
                  bgColor: AppThemes.color2,
                  alignment: Alignment.centerLeft,
                  children: [
                    CommonHeaderForAll(
                      title: "Start sharing your team's work on your profile",
                      subTitle: "Create a public profile in Kuick Studio Marketplace to showcase your team's work and get noticed by the Kuick Studio Comunity",
                    ),
                    const SizedBox(height: 30),
                    CommonTemplateText(text: "Workspace", textType: TextType.headingTitle),
                    const SizedBox(height: 30),
                    CommonTemplateTextField(
                      onChanged: (val) {
                        _hasUserEdited = true;
                      },
                      controller: _controller,
                      height: 61,
                      helperTextString: '',
                      labelText: "Workspace Name",
                      hintText: "e.g, Olivia’s Workspace",
                      errorMessage: "Please Enter your custom Domain",
                      isValidationRequired: true,
                      onEditingComplete: () {},
                      onValued: (val) {},
                      validator: (value) => validateField(value, _controller.text),
                    ),
                    const SizedBox(height: 30),
                    RRow(
                      children: [
                        Expanded(
                          flex: 3,
                          child: RRow(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              getFileUploadUI(
                                label: "Image",
                                logo: logoUrl,
                                labelText: 'Upload your logo here',
                                onUpdateUrls: (logoUrl, favUrl) {
                                  setState(() {
                                    logoImageUrl = logoUrl ?? '';
                                  });
                                },
                                onDeleteTap: () {
                                  context.read<FileUploadBloc>().add(FileUploadResetEvent());
                                  setState(() {
                                    logoImageUrl = '';
                                    logoUrl = '';
                                  });
                                },
                                onTap: () {
                                  isLogoUpload.value = true;
                                  _onFileUpload.call(isLogoUpload: true);
                                },
                              ),
                              const SizedBox(width: 10),
                              RColumn(
                                children: [
                                  // Upload instruction and text
                                ],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: RRow(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              RSVGIcon(
                                imageName: "email_notification",
                                imagePath: "svg",
                                color: AppThemes.color9,
                                height: 57,
                                width: 57,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: RColumn(
                                  children: [
                                    CommonTemplateText(
                                      text: "Default Workspace",
                                      textType: TextType.title,
                                    ),
                                    CommonTemplateText(
                                      text: "Display this workspace after logging in",
                                      textType: TextType.subtitle,
                                      style: AppThemes.frontStyle12().copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: AppThemes.color8,
                                        fontFamily: 'Inter',
                                        wordSpacing: 1.67,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              CustomSwitch(
                                value: isOn,
                                onChanged: (val) {
                                  setState(() => isOn = val);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    CommonTemplateButton(
                      onPressed: () => _saveButton(),
                      text: 'Save Info',
                      buttonType: ButtonType.fillButton,
                      buttonWidth: 105,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    EasyLoading.show();
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    PicFileResult result = await pickFiles(
      context: context,
      projectId: "1038",
      workspaceId: workSpaceId,
      uploadType: "branding",
      isLogo: isLogoUpload,
    );
    if (result.url != null) {
      showToastMessage(context, result.status ?? false, result.msg);
      logoUrl = result.url;
      setState(() {});
    } else {
      showToastMessage(context, result.status ?? false, result.msg);
    }
    EasyLoading.dismiss();
  }

  void _saveButton() {
    if (_formKey.currentState!.validate()) {
      if (widget.initialWorkspace == null) return;

      final fileUploadState = context.read<FileUploadBloc>().state;
      final String workspaceName = _controller.text.trim();
      final int isDefault = isOn ? 1 : 0;
      final String workspaceLogo = fileUploadState.logoUrl ?? logoUrl ?? widget.initialWorkspace!.workspaceLogo ?? '';

      context.read<WorkspaceBloc>().add(
            EditWorkspaceEvent(
              workspaceId: widget.initialWorkspace!.workspaceId ?? 0,
              workspaceName: workspaceName,
              workspaceLogo: workspaceLogo,
              setAsDefault: isDefault,
            ),
          );

      _hasUserEdited = false;
    }
  }

  String? validateField(String? value, String? controller) {
    if (value == null || value.trim().isEmpty) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    final trimmedValue = value.trim();

    if (trimmedValue.length < 3 || trimmedValue.length > 50) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    final validRegex = RegExp(r'^[a-zA-Z0-9 ]+$');
    if (!validRegex.hasMatch(trimmedValue)) {
      return "Enter a valid workspace name (3 to 50 characters, letters/numbers only).";
    }

    return null; // valid
  }
}
*/
