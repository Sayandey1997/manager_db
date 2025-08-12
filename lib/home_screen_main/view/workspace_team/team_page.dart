import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_popupmenubutton.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace_team/team_resp_model.dart';
import 'package:website_builder/features/select_template/utils/common_header.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace_team/team_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace_team/team_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace_team/team_state.dart';
import 'package:website_builder/features/theme/data.dart';
import '../../../../../core/common/commonwidget/nameBatch.dart';
import '../../../../../core/common/constants/constants.dart';
import '../../../../../core/r_widgets/r_svgicon.dart';
import '../../../../../core/r_widgets/r_text.dart';
import '../../../../editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import '../../../models/get_project_response.dart';
import '../../../template/del_custom_popup.dart';
import '../../shimmer/team_shimmer.dart';

class TeamPage extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName, Project project)? onMenuTapped;
  final String? leftItemClickIndex;

  const TeamPage({
    super.key,
    this.onNewProjectTap,
    this.onMenuTapped,
    required this.leftItemClickIndex,
  });

  @override
  State<TeamPage> createState() => _TeamPageState();
}

class _TeamPageState extends State<TeamPage> {
  @override
  void initState() {
    super.initState();
    context.read<TeamBloc>().add(FetchTeamMembers());
  }

  static const int name = 1;
  static const int projectAccess = 2;
  static const double actionWidth = 57;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.color2,
      body: RColumn(
        width: double.infinity,
        paddingBottom: 30.0,
        paddingTop: 30,
        paddingLeft: 30,
        paddingRight: 30,
        bgColor: AppThemes.color2,
        alignment: Alignment.centerLeft,
        children: [
          CommonHeaderForAll(
            title: 'Workspace Members',
            subTitle: "Create a public profile in Kuick Studio Marketplace to showcase your team's work and get noticed by the Kuick Studio Community",
            buttonTitle: "New Project",
            onNewProjectTap: widget.onNewProjectTap,
            showButton: true,
          ),
          const SizedBox(height: 30),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(4)),
              color: AppThemes.color4,
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 24, right: 20, top: 15, bottom: 15),
              child: Row(
                children: [
                  _buildHeaderCell('Name', name),
                  // _buildHeaderCell('Project Access & Roles', projectAccess),
                  // _buildHeaderCellForAction('Action', actionWidth),
                ],
              ),
            ),
          ),
          const SizedBox(height: 5),
          Expanded(
            child: BlocConsumer<TeamBloc, TeamState>(
              listener: (context, state) {
                if (state is TeamError) {
                  // return Center(child: Text('Warning: ${state.message}'));
                  context.read<TeamBloc>().add(FetchTeamMembers());
                  showToastMessage(context, false, 'Warning: ${state.message}');
                }
              },
              builder: (context, state) {
                if (state is TeamLoading) {
                  return TeamShimmer();
                } else if (state is TeamLoaded) {
                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 30),
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemCount: state.teamMembers.length,
                    itemBuilder: (context, index) {
                      final member = state.teamMembers[index];
                      return _buildDynamicMemberRow(member);
                    },
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String text, int flex) {
    return Expanded(
      flex: flex,
      child: RText(
        text: text,
        style: TextStyleTypography.typoMediumStyle14.copyWith(
          fontWeight: FontWeight.w500,
        ),
        color: AppThemes.color9,
      ),
    );
  }

  Widget _buildHeaderCellForAction(String text, double actionWidth) {
    return RText(
      width: actionWidth,
      text: text,
      style: TextStyleTypography.typoMediumStyle14.copyWith(
        fontWeight: FontWeight.w500,
      ),
      color: AppThemes.color9,
    );
  }

  Widget _buildDynamicMemberRow(TeamData member) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (isListHover) {
        return Container(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 10, bottom: 10),
          margin: const EdgeInsets.only(bottom: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: isListHover ? AppThemes.color7 : AppThemes.color5,
          ),
          child: Row(
            children: [
              _buildUserCell(
                member.loginUserName,
                member.loginUserEmail ?? '',
                !checkEmpty(member.loginUserName) ? _getInitials(member.loginUserName ?? '') : _getInitials(member.loginUserEmail ?? ''),
                1,
              ),
              // _buildDynamicMemberCell(member.projectAccess ?? []),
              // _buildActionCell(() {
              //   showDialog(
              //     context: context,
              //     builder: (context) {
              //       return DelCustomPopup(
              //         title: "Remove Member",
              //         msg: "Do you want to remove the selected member?",
              //         onCancelTap: () {},
              //         onDeleteTap: () {
              //           final userId = member.loginUserId;
              //           final projectAccessList = member.projectAccess;
              //           if (userId != null && projectAccessList != null && projectAccessList.isNotEmpty) {
              //             context.read<TeamBloc>().add(RemoveTeamMember(userId, projectAccessList.map((pa) => pa.cmsProjectId ?? '').toList()));
              //           }
              //         },
              //       );
              //     },
              //   );
              // }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDynamicMemberCell(List<ProjectAccess> projectAccess) {
    return Expanded(
      flex: 2,
      child: Wrap(
        runSpacing: 10,
        children: [
          ...projectAccess.take(3).map((project) {
            return _buildProjectContainer(project.cmsProjectName ?? '', project.role ?? '');
          }).toList(),
          if (projectAccess.length > 3) _buildDynamicOverflowIndicator(projectAccess.sublist(3)),
        ],
      ),
    );
  }

  Widget _buildProjectContainer(String projectName, String role) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppThemes.color6,
      ),
      child: Wrap(
        children: [
          RText(
            text: projectName,
            style: TextStyleTypography.typoMediumStyle14.copyWith(
              fontWeight: FontWeight.w400,
            ),
            color: AppThemes.color9,
          ),
          const SizedBox(width: 4),
          RText(
            text: '($role)',
            style: TextStyleTypography.typoMediumStyle14.copyWith(
              fontWeight: FontWeight.w400,
            ),
            color: AppThemes.color8,
          ),
        ],
      ),
    );
  }

  Widget _buildDynamicOverflowIndicator(List<ProjectAccess> projects) {
    return RPopupMenuButton(
      tooltip: '',
      clipBehavior: Clip.none,
      backgroundColor: AppThemes.color2,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: BorderSide(color: AppThemes.color4, width: 0.8),
      ),
      constraints: const BoxConstraints(
        minWidth: 197,
        minHeight: 38,
        maxHeight: 324,
      ),
      mouseCursor: MouseCursor.defer,
      onTap: List.generate(projects.length, (_) => () {}),
      children: projects.map((project) {
        return HoverBuilder(builder: (isHovered) {
          return Container(
            color: isHovered ? AppThemes.color5 : AppThemes.color2,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                RText(
                  text: project.cmsProjectName ?? '',
                  style: TextStyleTypography.typoMediumStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                  color: AppThemes.color9,
                ),
                const SizedBox(width: 4),
                RText(
                  text: '(${project.role ?? ''})',
                  style: TextStyleTypography.typoMediumStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                  color: AppThemes.color9,
                ),
              ],
            ),
          );
        });
      }).toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: AppThemes.color6,
        ),
        child: RText(
          text: '+${projects.length}',
          style: TextStyleTypography.typoMediumStyle14.copyWith(
            fontWeight: FontWeight.w400,
          ),
          color: AppThemes.color9,
        ),
      ),
    );
  }

  /*Widget _buildUserCell(String text, String email, String batchTitle, int flex) {
    return Expanded(
      flex: flex,
      child: Wrap(
        children: [
          NameBatch(
            fullName: batchTitle,
            height: 32,
            width: 32,
            isBoxShapeCircle: true,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RText(
                  text: text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyleTypography.typoMediumStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppThemes.color9,
                  ),
                ),
                RText(
                  text: email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyleTypography.typoMediumStyle12.copyWith(
                    color: AppThemes.color9,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }*/
  Widget _buildUserCell(String? name, String email, String batchTitle, int flex) {
    return Expanded(
      flex: flex,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center, // This centers vertically
        children: [
          NameBatch(
            fullName: batchTitle,
            height: 32,
            width: 32,
            isBoxShapeCircle: true,
          ),
          const SizedBox(width: 10),
          name?.isNotEmpty ?? false
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RText(
                      text: name ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTypography.typoMediumStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.color9,
                      ),
                    ),
                    RText(
                      text: email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTypography.typoMediumStyle12.copyWith(
                        color: AppThemes.color8,
                      ),
                    ),
                  ],
                )
              : RText(
                  text: email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyleTypography.typoMediumStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppThemes.color9,
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildActionCell(VoidCallback onDelete) {
    return Container(
      width: actionWidth,
      child: HoverBuilder(
        builder: (isDeleteHovered) {
          return InkWell(
            onTap: onDelete,
            child: RSVGIcon(
              color: isDeleteHovered ? AppThemes.redHoverColor : AppThemes.color9,
              imageName: "remove_icon",
              imagePath: "svg",
              height: 20,
              width: 17,
            ),
          );
        },
      ),
    );
  }

  String _getInitials(String name) {
    if (name.isEmpty) return "N/A";
    final parts = name.split(" ");
    return parts.map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();
  }
}
