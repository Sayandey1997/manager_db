

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/common/helper/navigation_helper.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/api_constants.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/q_editor/preview/viewer_page.dart';
import 'package:website_builder/core/r_widgets/r_button.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_popupmenubutton.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/editor/bloc/editor_view_bloc/bloc.dart';
import 'package:website_builder/features/editor/bloc/editor_view_bloc/event.dart';
import 'package:website_builder/features/editor/view/left_sidebar/create_section/model/popup_list.dart';
import 'package:website_builder/features/editor/view/left_sidebar/pages/bloc/page_settings_bloc.dart';
import 'package:website_builder/features/editor/view/left_sidebar/pages/bloc/page_settings_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectEvent.dart';

import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/template_card_widget.dart';
import 'package:website_builder/features/select_template/models/get_project_response.dart';
import 'package:website_builder/features/select_template/template/custom_popup_project.dart';
import 'package:website_builder/features/select_template/template/trash_custom_popup.dart';
import 'package:website_builder/hive_db_provider.dart';
import 'package:website_builder/main.dart';
import 'package:website_builder/features/theme/data.dart';

class ProjectOverviewTemplateView extends StatefulWidget {

  final void Function()? onOpenQuickStudioTap;

  const ProjectOverviewTemplateView({
    super.key,
    this.onOpenQuickStudioTap,
  });

  @override
  State<ProjectOverviewTemplateView> createState() => _ProjectOverviewTemplateViewState();
}

class _ProjectOverviewTemplateViewState extends State<ProjectOverviewTemplateView> {
  var controller = TextEditingController();
  var pageSettingsBloc;
  var flag = 0;

  @override
  void initState() {
    super.initState();
    pageSettingsBloc = BlocProvider.of<PageSettingsBloc>(context);
  }

  @override
  Widget build(BuildContext context) {
    widgetNodes = null;
    // rowCell="4";
    // columnCell = "4";
    // header_Height = "90";
    // cellColor = "#FFFFFFF";
    // headerColor="#FFF2F2F2";
    context.read<EditorViewBloc>().add(UpdateEditorViewEvent(
      selectedChildOption: '1920x1080',
      selectedParentOption: 'Desktop',
    ));
    final GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(context);
    final int rowItemCount = (MediaQuery.sizeOf(context).width - 260) < 550
        ? 1
        : (MediaQuery.sizeOf(context).width - 260) < 850
            ? 2
            : 3;
           
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 30.0, left: 51.0, right: 51.0),
        child: Visibility(
          visible: projectBloc.state.items.isNotEmpty,
          replacement: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 17.0,
                ),
                Text(
                  'Dashboard > Project Name',
                  style: TextStyle(
                    color: Color(0xFF949494),
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                    height: 1.14,
                  ),
                ),
                SizedBox(
                  height: 24.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: RContainer(
                        bgColor: AppThemes.getCardColor(),
                        child: CachedNetworkImage(
                          imageUrl:
                              "https://images.pexels.com/photos/64221/flower-sunflower-karnataka-india-64221.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2",
                          height: 39,
                          width: 39,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ), 
                    SizedBox(
                      width: 12,
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "Projects Name",
                            style:
                                AppThemes.frontStyle18().copyWith(
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                          RText(
                            text:
                                "Your Real-Time Project Insights and Progress Tracking",
                            style: AppThemes.frontStyle12().copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppThemes.getTabTextColor(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: RButton(
                        onPressed: () {
                          widget.onOpenQuickStudioTap!();
                        },
                        text: "Open Kuick Studio",
                        height: 44,
                        bgColor: ColorConstants.information0,
                        color: ColorConstants.white,
                        borderRadius: 4,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 24.0,
                ),
                SizedBox(
                  // height: (MediaQuery.sizeOf(context).height - 260)
                  //     .clamp(0.0, double.infinity),
                  child: GridView.builder(
                    shrinkWrap: true,
                    itemCount: projectBloc.state.items.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: rowItemCount,
                      crossAxisSpacing: 30,
                      mainAxisSpacing: 30,
                      childAspectRatio: 0.947,
                    ),
                    itemBuilder: (context, index) => templateCardWidget(
                        context,
                        project: projectBloc.state.items[index],
                        index: index,
                        projectList:projectBloc.state.items,
                        projectBloc: projectBloc,
                        popUpMenuButton: _buildPopupMenuButton(
                          context,
                          projectBloc.state.items[index],
                          index,
                          projectBloc,
                        ),
                        onTap: () async {},
                      ),
                    ),
                ),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10.0,
              ),
              Text(
                'Dashboard > Project Name',
                style: TextStyle(
                  color: Color(0xFF949494),
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  height: 1.14,
                ),
              ),
              SizedBox(
                height: 24.0,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipOval(
                    child: RContainer(
                      bgColor: ColorConstants.information5,
                      child: RSVGIcon(
                        imageName: "project_image",
                        imagePath: "svg",
                        height: 50,
                        width: 50,
                        boxFit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RText(
                          text: "Projects Name",
                          style: TextStyleTypography.typoNormalStyle18.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                        RText(
                          text:
                              "Your Real-Time Project Insights and Progress Tracking",
                          style: AppThemes.frontStyle14().copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppThemes.getTextIconColor(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: RButton(
                      onPressed: () {
                        widget.onOpenQuickStudioTap!();
                      },
                      text: "Open Kuick Studio",
                      height: 44,
                      bgColor: ColorConstants.information0,
                      color: ColorConstants.white,
                      borderRadius: 4,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 24.0,
              ),
              Wrap(
                spacing: 15,
                runSpacing: 15, 
                children: List.generate(
                  projectBloc.state.items.length,
                  (index) => templateCardWidget(
                    context,
                    project:projectBloc.state.items[index],
                    index: index,
                    projectList:projectBloc.state.items,
                    projectBloc: projectBloc,
                    popUpMenuButton: _buildPopupMenuButton(
                      context,
                      projectBloc.state.items[index],
                      index,
                      projectBloc,
                    ),
                    onTap: () async {},
                  ),
                ),
              ),
           
            ],
          ),
        ),
      ),
    );
  }



  Future<void> _onMyDesignTemplateClick(Project project, BuildContext context) async {
    var token = await HiveDBService().hiveGetString("token");
    var usrId = await HiveDBService().hiveGetString("userId");
    var userConfig = await HiveDBService().hiveGetString("config");
    Map<String, String> myMap = {};
    myMap['content-type'] = 'application/json';
    myMap['uuid'] = '';
    myMap['appname'] = 'cms';
    myMap['scheme'] = 'https';
    myMap['token'] = '$token';
    myMap['userId'] = '$usrId';
    myMap['prj'] = project.cmsProjectId.toString();
    myMap['config'] = staticConfig;// '$userConfig';
    ApiHeaders.headers = myMap;
    await HiveDBService().hiveSetObject("headers", ApiHeaders.headers);
    await HiveDBService().hiveSetString("prj", project.cmsProjectId.toString());
    await HiveDBService().hiveSetString(HiveConstants.projectId, project.cmsProjectId.toString());
    await HiveDBService().hiveSetString(HiveConstants.pageId, project.defaultPage.toString());
    await HiveDBService().hiveSetString(HiveConstants.pageName, project.defaultPageName.toString());
    await HiveDBService().hiveSetString(HiveConstants.projectName, project.cmsProjectName.toString());
    ApiConstants.projectId = (await HiveDBService().hiveGetString(HiveConstants.projectId))!;
    ApiConstants.projectName = (await HiveDBService().hiveGetString(HiveConstants.projectName)) ?? "";
    ApiConstants.pageName = (await HiveDBService().hiveGetString(HiveConstants.pageName)) ?? "";

    await HiveDBService().hiveSetString(HiveConstants.pageId, project.defaultPage.toString());
    ApiConstants.pageId = (await HiveDBService().hiveGetString(HiveConstants.pageId)) ?? project.defaultPage.toString();
    //print("ApiConstants::: ${ApiConstants.pageId}");
    CustomNavigationHelper.router.push('${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}', extra: {
      'id': ApiConstants.projectId,
      'pageId': ApiConstants.pageId
    });

    // BlocProvider
    //     .of<QNodeBloc>(context)
    //     .state
    //     .widgetNodeCanvasList = [];
    // BlocProvider
    //     .of<QNodeBloc>(context)
    //     .state
    //     .selectedNode = null;
  }

  Widget _buildPopupMenuButton(BuildContext context, Project project, int index, GetProjectBloc projectBloc) {
    return RPopupMenuButton(
      backgroundColor: AppThemes.getCardColor(),
      tooltip: "",
      clipBehavior: Clip.none,
      child: const RSVGIcon(
        imageName: 'horizontal_menu',
        imagePath: 'svg',
        width: 24,
        height: 6,
      ),
      onTap: [
        for (int i = 0; i <= NewProjectPopupList.popupList.length; i++)
              () {
            if (i == 6) {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return CustomPopup(
                    controller: controller..text = project.cmsProjectName!,
                    onTap: (value) {
                      projectBloc.add(EditItemEvent(project.cmsProjectId!, controller.text, index));
                    },
                  );
                },
              );
            } else if (i == 7) {
              pageSettingsBloc.add(FetchPageSettingsDataEvent("0", project.cmsProjectId.toString()));
              Future.delayed(const Duration(milliseconds: 50)).then((value) {
                openPageSettings(context, true, project.cmsProjectId, "0");
              });
            } else if (i == 8) {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return TrashCustomPopup(
                    onCancelTap: () {
                      CustomNavigationHelper.router.pop();
                    },
                    onDeleteTap: () {
                      CustomNavigationHelper.router.pop();
                      projectBloc.add(DeleteItemEvent(project.cmsProjectId!, index, "d"));
                    },
                    itemId: project.cmsProjectId!,
                    index: index,

                  );
                },
              );
            }
            // print("check $i");
          },
      ],
      children: [
        for (int i = 0; i < NewProjectPopupList.popupList.length; i++) ...[
          RContainer(
            paddingLeft: 15.0,
            paddingTop: 5.0,
            paddingRight: 15.0,
            child: Row(
              children: [
                /*RSVGIcon(
                  imageName: NewProjectPopupList.popupList[i]["icon"],
                  imagePath: NewProjectPopupList.popupList[i]["path"],
                  width: NewProjectPopupList.popupList[i]["width"],
                  height: NewProjectPopupList.popupList[i]["height"],
                  color: Colors.white,
                ),
                const SizedBox(
                  width: 7.0,
                ),*/
                RText(
                  maxLines: 1,
                  text: NewProjectPopupList.popupList[i]["name"],
                  style: AppThemes.frontStyle12().copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          )
        ],
        // QText(text: "Item $i", padding: 10),
      ],
    );
  }


}

///End