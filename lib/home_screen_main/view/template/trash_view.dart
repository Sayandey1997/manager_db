import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/extensions/extensions.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/shimmer/trash_shimmer.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard_project_card.dart';
import 'package:kuick_diagram/home_screen_main/view/template/del_custom_popup.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:kuick_diagram/project_dashboard/popup_list.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class TrashView extends StatefulWidget {
  final void Function(String menuName, Project project)? onMenuTapped;
  const TrashView({super.key, this.onMenuTapped});

  @override
  State<TrashView> createState() => _TrashViewState();
}

class _TrashViewState extends State<TrashView> {
  TextEditingController controller = TextEditingController();
  int getCrossAxisCount(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    if (width < 575) return 1; // Mobile
    if (width < 1200) return 2; // Small Tablet
    if (width < 1300) return 3; // Large Tablet
    if (width < 1920) return 4; // Desktop
    return 5; // Ultra-wide Desktop
  }

  @override
  void initState() {
    callBlocFunc();
    super.initState();
  }

  void callBlocFunc() async {
    String? workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId);
    if (!mounted) return;
    // context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workSpaceId ?? '0') ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardOperationsBloc, DashboardOperationsState>(
      builder: (context, state) {
        if (state.trashLoading) {
          return
            Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 60),
                    child: RText(
                        text:
                        '*Please note that items moved to the Trash will be automatically deleted after 10 days. Ensure you retrieve any necessary files or projects before this period ends, as recovery will not be possible once the deletion occurs.',
                        style: AppThemes.frontStyle14(),
                        color: AppThemes.errorColor
                    ),
                  ),
                  SizedBox(height: 20,),
                  Expanded(child: TrashShimmer()
                  ),
                ]
            );
        } else if (state.trashProjectList.isNotEmpty)
        {
          return
            (state.trashProjectList.isNotEmpty)
              ? SingleChildScrollView(
                  padding: const EdgeInsets.only(left: 30, right: 30),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.only(left: 30, right: 30),
                        margin: const EdgeInsets.only(bottom: 20.0),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: RText(
                              text:
                                  '*Please note that items moved to the Trash will be automatically deleted after 10 days. Ensure you retrieve any necessary files or projects before this period ends, as recovery will not be possible once the deletion occurs.',
                              style: AppThemes.frontStyle14(),
                              color: AppThemes.errorColor /*ColorConstants.redFF0A0A*/),
                        ),
                      ),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final double width = constraints.maxWidth;
                          final int rowItemCount = getCrossAxisCount(context);
                          final double paddingHorizontal = 30;
                          final double spacing = 30;
                          final double totalSpacing = (rowItemCount - 1) * spacing;
                          final double cardWidth = (width - totalSpacing - (paddingHorizontal * 2)) / rowItemCount;
                          final double cardHeight = cardWidth / 1.11;
                          return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: state.trashProjectList.length,
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: getCrossAxisCount(context), crossAxisSpacing: 12, mainAxisSpacing: 15, childAspectRatio: 0.77),
                              itemBuilder: (context, index) {
                                 bool firstInRow = index % getCrossAxisCount(context) == 0;
                                Project project = state.trashProjectList[index];
                                return SizedBox(
                                  width: cardWidth,
                                  height: cardHeight,
                                  child: DashboardProjectCard(
                                    projectCardWidth: cardWidth,
                                    projectCardHeight: cardHeight,
                                    project: project,
                                    index: index,
                                    isTrash: true,
                                    projectList: state.trashProjectList,
                                     popupMenuXposition: firstInRow? 90 : 0,
                                    onTap: null,
                                    onPopMenuTap: [
                                      for (int i = 0; i <= TrashMenuList.trashMenuList.length; i++)
                                        () {
                                          if (TrashMenuList.trashMenuList[i]['id'].toString() == "0") {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return DelCustomPopup(
                                                  title: "Restore Project?",
                                                  msg: "Do you want to restore the selected file?",
                                                  onCancelTap: () {},
                                                  onDeleteTap: () async {
                                                    // context.read<GetProjectBloc>().add(RestoreTrashItemEvent(
                                                    //       _onSearch(state)[index].cmsProjectId!,
                                                    //       index,
                                                    //     ));
                                                    final bloc = context.read<DashboardOperationsBloc>();

                                                    final cmsProjectId = state.trashProjectList[index].cmsProjectId;

                                                    String workSpaceId =
                                                        await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
                                                    if (!mounted) return;
                                                    bloc.add(RestoreProjectEvent(cmsProjectId ?? 0, index, workSpaceId.toInt ?? 0));
                                                  },
                                                );
                                              },
                                            );
                                          } else if (TrashMenuList.trashMenuList[i]['id'].toString() == "1") {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return DelCustomPopup(
                                                  onCancelTap: () {},
                                                  onDeleteTap: () async {
                                                    /*  final bloc = context.read<GetProjectBloc>();
                                               final cmsProjectId = state.trashProjects?[index].cmsProjectId ?? 0;
                                              String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
                                              // context.read<GetProjectBloc>().add(DeleteTrashItemEvent(_onSearch(state)[index].cmsProjectId!, index, "dp"));
                                               
                                              bloc.add(DeleteTrashItemEvent(cmsProjectId, index, 'dp', workSpaceId)); */
                                                    final bloc = context.read<DashboardOperationsBloc>();
                                                    final cmsProjectId = state.trashProjectList[index].cmsProjectId;
                                                    String workSpaceId =
                                                        await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';

                                                    bloc.add(DeleteFromTrashProjectEvent(cmsProjectId ?? 0, index, 'dp', workSpaceId));
                                                  },
                                                );
                                              },
                                            );
                                          }
                                        },
                                    ],
                                    onPopMenu: [
                                      for (int i = 0; i < TrashMenuList.trashMenuList.length; i++) ...[
                                        RContainer(
                                          paddingLeft: 5.0,
                                          paddingTop: 5.0,
                                          paddingBottom: 5.0,
                                          paddingRight: 30.0,
                                          child: Row(
                                            children: [
                                              RSVGIcon(
                                                imageName: TrashMenuList.trashMenuList[i]["icon"],
                                                imagePath: TrashMenuList.trashMenuList[i]["path"],
                                                width: TrashMenuList.trashMenuList[i]["width"],
                                                height: TrashMenuList.trashMenuList[i]["height"],
                                                color: AppThemes.color9,
                                              ),
                                              const SizedBox(
                                                width: 7.0,
                                              ),
                                              RText(
                                                maxLines: 1,
                                                text: TrashMenuList.trashMenuList[i]["name"],
                                                style: AppThemes.frontStyle12().copyWith(
                                                  color: AppThemes.color9,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                      // QText(text: "Item $i", padding: 10),
                                    ],
                                  ),
                                  // ) : const Center(child: NoDataFounds());
                                );
                              });
                        },
                      ),
                    ],
                  ),
                )
              : Center(child: NoDataFounds());
        } else {
          return const Center(child: NoDataFounds());
        }

/*
        if (state.isLoading) {
          return SizedBox();
        }
        return Visibility(
          visible: !checkEmpty(_onSearch(state)),
          replacement: const Center(child: NoDataFounds()),
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(left: 30, right: 30),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 30, right: 30),
                  margin: const EdgeInsets.only(bottom: 20.0),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: RText(
                        text:
                            '*Please note that items moved to the Trash will be automatically deleted after 10 days. Ensure you retrieve any necessary files or projects before this period ends, as recovery will not be possible once the deletion occurs.',
                        style: AppThemes.frontStyle14(),
                        color: ColorConstants.redFF0A0A),
                  ),
                ),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final double width = constraints.maxWidth;
                    final int rowItemCount = getCrossAxisCount(context);
                    final double paddingHorizontal = 30;
                    final double spacing = 30;
                    final double totalSpacing = (rowItemCount - 1) * spacing;
                    final double cardWidth = (width - totalSpacing - (paddingHorizontal * 2)) / rowItemCount;
                    final double cardHeight = cardWidth / 1.11;
                    return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _onSearch(state).length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: getCrossAxisCount(context), crossAxisSpacing: 12, mainAxisSpacing: 15, childAspectRatio: 0.77),
                        itemBuilder: (context, index) {
                          Project? project = _onSearch(state)[index];
                          return SizedBox(
                            width: cardWidth,
                            height: cardHeight,
                            child: DashboardProjectCard(
                              projectCardWidth: cardWidth,
                              projectCardHeight: cardHeight,
                              project: project,
                              index: index,
                              projectList: _onSearch(state),
                              onTap: null,
                              onPopMenuTap: [
                                for (int i = 0; i <= TrashMenuList.trashMenuList.length; i++)
                                  () {
                                    if (TrashMenuList.trashMenuList[i]['id'].toString() == "0") {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return DelCustomPopup(
                                            title: "Restore Project?",
                                            msg: "Do you want to restore the selected file?",
                                            onCancelTap: () {},
                                            onDeleteTap: () {
                                              context.read<GetProjectBloc>().add(RestoreTrashItemEvent(
                                                    _onSearch(state)[index].cmsProjectId!,
                                                    index,
                                                  ));
                                            },
                                          );
                                        },
                                      );
                                    } else if (TrashMenuList.trashMenuList[i]['id'].toString() == "1") {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return DelCustomPopup(
                                            onCancelTap: () {},
                                            onDeleteTap: () {
                                              context.read<GetProjectBloc>().add(DeleteTrashItemEvent(_onSearch(state)[index].cmsProjectId!, index, "dp"));
                                            },
                                          );
                                        },
                                      );
                                    }
                                  },
                              ],
                              onPopMenu: [
                                for (int i = 0; i < TrashMenuList.trashMenuList.length; i++) ...[
                                  RContainer(
                                    paddingLeft: 5.0,
                                    paddingTop: 5.0,
                                    paddingBottom: 5.0,
                                    paddingRight: 30.0,
                                    child: Row(
                                      children: [
                                        RSVGIcon(
                                          imageName: TrashMenuList.trashMenuList[i]["icon"],
                                          imagePath: TrashMenuList.trashMenuList[i]["path"],
                                          width: TrashMenuList.trashMenuList[i]["width"],
                                          height: TrashMenuList.trashMenuList[i]["height"],
                                          color: AppThemes.color9,
                                        ),
                                        const SizedBox(
                                          width: 7.0,
                                        ),
                                        RText(
                                          maxLines: 1,
                                          text: TrashMenuList.trashMenuList[i]["name"],
                                          style: AppThemes.frontStyle12().copyWith(
                                            color: AppThemes.color9,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                                // QText(text: "Item $i", padding: 10),
                              ],
                            ),
                          );
                        });
                  },
                )
              ],
            ),
          ),
        );
    */
      },
    );
  }

  /* List<Project> _onSearch(ProjectState state) {
    final query = state.searchQuery?.toLowerCase().trim();
    if (query != null && query.isNotEmpty) {
      return state.trashItems.where((item) => item.cmsProjectName?.toLowerCase().contains(query) ?? false).toList();
    }
    return state.trashItems;
  } */
}

///End
