import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_common_dialog.dart';
import 'package:website_builder/core/r_widgets/r_input_text.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectEvent.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/create_project_widgets/create_Project_step.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/hive_db_provider.dart';

class CreateProjectDialog extends StatefulWidget {
  final bool? isWelcomePopup;
  const CreateProjectDialog({super.key, this.isWelcomePopup = false});

  @override
  State<CreateProjectDialog> createState() => _CreateProjectDialogState();
}

class _CreateProjectDialogState extends State<CreateProjectDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  bool? isWelcomePopup;
  int projectId = 0;
  @override
  void initState() {
    CreateProjectData? data = ProjectDataStore().getProjectData();
    _controller.text = data?.projectName ?? '';
    _descriptionController.text = data?.decription ?? '';
    projectId = int.tryParse(data?.projectId ?? "0") ?? 0;
    isWelcomePopup = widget.isWelcomePopup ?? data?.isWelcomePopup;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double middleGap = 30;
    return buildStepHeader(
        onClose: isWelcomePopup == true
            ? null
            : () async {
                ProjectDataStore().closePopUp(needClearData: true);
              },
        middleGap: middleGap,
        context: context,
        title: 'Create Project',
        subtitle: 'Initiate and manage a new project efficiently.',
        children: [
          HoverBuilder(builder: (isHover) {
            return Form(
              key: _formKey,
              child: authTextField(
                width: 546,
                maxLength: 50,
                context: context,
                borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5,
                fillColor: AppThemes.color3,
                labelText: "Project Name*",
                controller: _controller,
                hintTextString: 'Enter project name',
                inputType: InputType.Text,
                isValidationRequired: true,
                errorMessage: 'Please enter the project name',
                defaultValidator: true,
                validator: (value) {
                  final trimmed = value?.trim() ?? '';

                  if (trimmed.isEmpty) {
                    return 'Project name is required.';
                  }

                  if (trimmed.length < 3) {
                    return 'Project name must be at least 3 characters.';
                  }

                  if (trimmed.length > 50) {
                    return 'Project name must be at most 50 characters.';
                  }

                  final RegExp validChars = RegExp(r'^[a-zA-Z0-9 _-]+$');
                  if (!validChars.hasMatch(trimmed)) {
                    return 'Only letters, numbers, spaces, - and _ allowed.';
                  }

                  if (trimmed.contains(RegExp(r'\s{2,}'))) {
                    return 'No multiple spaces allowed.';
                  }

                  final RegExp startEnd = RegExp(r'^[a-zA-Z0-9].*[a-zA-Z0-9]$');
                  if (!startEnd.hasMatch(trimmed)) {
                    return 'Cannot start or end with space, - or _.';
                  }

                  return null; // Valid
                },
                onValued: (val) {},
              ),
            );
          }),
          HoverBuilder(builder: (isHover) {
            return RInputText(
              minLines: 6,
              maxLines: 6,
              labelText: "Description",
              cornerRadius: 4,
              controller: _descriptionController,
              height: 170,
              // height: isError ? 48 + 20 : 48,
              width: 546,
              maxLength: 600,
              textColor: AppThemes.color9,
              labelTextSize: 14,
              isSetting: true,
              customize: 1,
              isDropDownShow: false,
              inputTextSuffixShow: false,
              onEditingComplete: () {},
              color: AppThemes.color9, //Theme.of(context).colorScheme.onPrimary,
              borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5, //Theme.of(context).dividerColor,
              borderWidth: 1,
              contentPadding: EdgeInsets.fromLTRB(12, 16, 12, 6),
              enabled: true,
              cursorColor: AppThemes.color9,
              bgColor: AppThemes.color2,
              fillColor: AppThemes.color3, //Theme.of(context).cardColor,
              textFieldDecorationFilled: true,
              focusColor: AppThemes.color9,
              hintTextColor: AppThemes.color8, //Theme.of(context).hintColor,
              hintTextString: 'Type here',
              fontSize: 14,
              borderType: BorderType.Default,
              fontWeight: FontWeight.w400,
              inputType: InputType.Textarea,
              defaultValidator: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please type the project description';
                }
                return null;
              },
              errorMessage: 'Please type the project description',

              onValued: (val) {},
              hintStyle: TextStyle(
                fontSize: 12,
                color: AppThemes.color8,
              ),
            );
          }),
          SizedBox(height: middleGap),
          HoverBuilder(builder: (isHover) {
            return CommonButton(
                color: isHover ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                textColor: AppThemes.fixColor1,
                text: 'Continue',
                width: 546,
                onTap: () async {
                  if (_formKey.currentState!.validate()) {
                    int currentWorkspaceId = int.tryParse(await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0') ?? 0;
                    GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(context);
                    ProjectDataStore().setProjectData(CreateProjectData(
                      isWelcomePopup: isWelcomePopup,
                      projectName: _controller.text,
                      workspaceId: currentWorkspaceId.toString(),
                      decription: _descriptionController.text,
                    ));
                    projectBloc
                        .add(AddProject(projectId: projectId, workspaceId: currentWorkspaceId, projectName: _controller.text, projectDec: _descriptionController.text, isWelcomePopup: isWelcomePopup));
                  }
                });
          })
        ],
        whichStep: 1);
  }

  @override
  void dispose() {
    _controller.dispose();
    _descriptionController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
}
