import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/extensions/extensions.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/search_invite_member.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/create_project_widgets/create_Project_step.dart';
import 'package:kuick_diagram/r_widget/r_common_dialog.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';
import '../../main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import '../bloc/projectEvent.dart';
import '../invite_member_bloc/invite_member_bloc.dart';
import '../invite_member_bloc/invite_member_event.dart';

/// create Project Dialog Domain step 3

class AddDomainDialog extends StatefulWidget {
  final bool? isWelcomePopup;

  final int workspaceId;
  final int projectId;
  final String projectName;
  final String? projectDec;

  final ValueNotifier<List<SearchUser>>? invitedMemberList;

  const AddDomainDialog({super.key, this.isWelcomePopup = false, required this.workspaceId, required this.projectId, required this.projectName, this.projectDec, this.invitedMemberList});

  @override
  State<AddDomainDialog> createState() => _AddDomainDialogState();
}

class _AddDomainDialogState extends State<AddDomainDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _domainController = TextEditingController();
  ValueNotifier<bool> isDomainAdd = ValueNotifier(false);
  bool? isWelcomePopup;
  int _projectId = 0;
  InviteMemberBloc? inviteMember;

  void initState() {
    callBloc();
    CreateProjectData? data = ProjectDataStore().getProjectData();
    _domainController.text = data?.domainName ?? '';
    if (!checkEmpty(_domainController.text)) {
      isDomainAdd.value = true;
    }
    isWelcomePopup = widget.isWelcomePopup ?? data?.isWelcomePopup ?? false;
    super.initState();
  }

  callBloc() async {
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    if (!mounted) return;
    context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(workSpaceId.toInt ?? 0));
    context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workSpaceId) ?? 0));
  }

  @override
  void dispose() {
    _domainController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double middleGap = 30;
    return ValueListenableBuilder(
        valueListenable: isDomainAdd,
        builder: (context, value, child) {
          return buildStepHeader(
              onClose: isWelcomePopup == true
                  ? null
                  : () async {
                      ProjectDataStore().closePopUp(needClearData: true);
                    },
              middleGap: middleGap,
              context: context,
              title: 'Domain',
              subtitle: 'Define the specific area or industry of your project.',
              onSkip: () async {
                if (widget.invitedMemberList != null && widget.invitedMemberList!.value.isNotEmpty) {
                  context.read<InviteMemberBloc>().add(AddProjectInviteMemberEvent(widget.projectId.toString(), widget.invitedMemberList?.value, isWelcomePopup));
                }
                String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
                if (!mounted) return;
                context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(workSpaceId.toInt ?? 0));
                context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workSpaceId) ?? 0));
                ProjectDataStore().closePopUp(needClearData: true);
              },
              children: [
                HoverBuilder(builder: (isHover) {
                  return Form(
                    key: _formKey,
                    child: authTextField(
                      context: context,
                      labelText: "Domain Name",
                      controller: _domainController,
                      width: 546,
                      hintTextString: 'e.g., yourdomain.com',
                      borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5,
                      inputType: InputType.Text,
                      fillColor: AppThemes.color3,
                      defaultValidator: true,
                      onChange: (v) {
                        if (!checkEmpty(v)) {
                          isDomainAdd.value = true;
                        } else {
                          isDomainAdd.value = false;
                        }
                      },
                      validator: (value) {
                        // Regex for domain validation
                        final RegExp validDomain = RegExp(
                          r'^(?!-)(?:[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?\.)+[a-zA-Z]{2,63}$',
                          caseSensitive: false,
                        );

                        // Allow null or empty input
                        if (value == null || value.trim().isEmpty) {
                          return null; // Empty is allowed
                        }

                        final trimmedValue = value.trim().toLowerCase();

                        // Check for valid domain format
                        if (!validDomain.hasMatch(trimmedValue)) {
                          return 'Please enter a valid domain (e.g., yourdomain.com).';
                        }

                        // Check for consecutive dots or hyphens
                        if (trimmedValue.contains('..') || trimmedValue.contains('--')) {
                          return 'Please enter a valid domain (e.g., yourdomain.com).';
                        }

                        // Check for maximum domain length (255 characters, per RFC 1035)
                        if (trimmedValue.length > 255) {
                          return 'Please enter a valid domain (e.g., yourdomain.com).';
                        }

                        // Check for valid TLD length (2-63 characters)
                        final tld = trimmedValue.split('.').last;
                        if (tld.length < 2 || tld.length > 63) {
                          return 'Please enter a valid domain (e.g., yourdomain.com).';
                        }

                        return null; // Valid
                      },
                      onValued: (val) {},
                    ),
                  );
                }),
                SizedBox(height: middleGap),
                RRow(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  HoverBuilder(builder: (isHover) {
                    return CommonButton(
                      width: 270,
                      color: Colors.transparent,
                      textColor: isHover ? AppThemes.color9 : AppThemes.color8,
                      borderColor: isHover ? AppThemes.color9 : AppThemes.color8,
                      buttonType: ButtonType.outline,
                      text: 'Back',
                      onTap: () async {
                        await Future.delayed(Duration.zero, () async {
                          GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(context);
                          ProjectDataStore().setProjectData(CreateProjectData(
                            isWelcomePopup: isWelcomePopup,
                            domainName: _domainController.text,
                            projectId: projectBloc.state.currentProjectId,
                            workspaceId: projectBloc.state.currentWorkSpace,
                          ));
                          ProjectDataStore().closePopUp(needClearData: false);
                          await ProjectDataStore().navigateProjectStep(
                              createProjectStep: 2,
                              isWelcomePopup: isWelcomePopup,
                              workspaceId: widget.workspaceId,
                              projectId: widget.projectId,
                              projectName: widget.projectName,
                              projectDec: widget.projectDec,
                              invitedMemberList: widget.invitedMemberList);
                        });
                      },
                    );
                  }),
                  SizedBox(width: 10),
                  BlocConsumer<DashboardOperationsBloc, DashboardOperationsState>(
                    listener: (context, state) {
                      // if (state is DashboardOperationAllProjects) {
                        setState(() {
                          _projectId = state.allProjectList.first.cmsProjectId ?? 0;
                        });
                      // }
                    },
                    builder: (context, state) {
                      return HoverBuilder(builder: (isHover) {
                        return CommonButton(
                            width: 270,
                            text: isDomainAdd.value == false ? 'Skip and Finish' : 'Finish',
                            color: isHover ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                            textColor: AppThemes.fixColor1,
                            onTap: () async {
                              if (isDomainAdd.value == false) {
                                if (widget.invitedMemberList != null && widget.invitedMemberList!.value.isNotEmpty) {
                                  context.read<InviteMemberBloc>().add(AddProjectInviteMemberEvent(widget.projectId.toString(), widget.invitedMemberList?.value, isWelcomePopup));
                                }
                                String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
                                if (!mounted) return;
                                context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(workSpaceId.toInt ?? 0));
                                context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workSpaceId) ?? 0));
                                ProjectDataStore().closePopUp(needClearData: true);
                                return;
                              } else {
                               /*  if (widget.invitedMemberList != null && widget.invitedMemberList!.value.isNotEmpty) {

                                  inviteMember?.add(AddProjectInviteMemberEvent(widget.projectId.toString(), widget.invitedMemberList?.value, isWelcomePopup));
                                } */
                                if (widget.invitedMemberList != null && widget.invitedMemberList!.value.isNotEmpty) {
                                  context.read<InviteMemberBloc>().add(AddProjectInviteMemberEvent(widget.projectId.toString(), widget.invitedMemberList?.value, isWelcomePopup));
                                }
                                GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(context);
                                ProjectDataStore().setProjectData(CreateProjectData(
                                  isWelcomePopup: isWelcomePopup,
                                  domainName: _domainController.text,
                                  projectId: projectBloc.state.currentProjectId,
                                  workspaceId: projectBloc.state.currentWorkSpace,
                                ));
                                if (_formKey.currentState!.validate()) {
                                  projectBloc.add(AddDomain(
                                      projectId: widget.projectId.toString(), workspaceId: widget.workspaceId.toString(), domainName: _domainController.text, isWelcomePopup: isWelcomePopup));
                                }
                              }
                            });
                      });
                    },
                  )
                ])
              ],
              whichStep: 3);
        });
  }
}
