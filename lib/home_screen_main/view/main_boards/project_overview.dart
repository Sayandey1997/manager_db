import 'package:flutter/material.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/project_overview_templateview.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/new_home/new_home_appbar_panel.dart';
import 'package:website_builder/features/select_template/models/get_project_response.dart';
import 'package:website_builder/features/theme/data.dart';



class ProjectOverview extends StatefulWidget {
  final List<Project>? projects;
  final void Function()? onOpenQuickStudioTap;
  final String? leftItemClickIndex;
  final void Function()? onNewProjectTap;
  final void Function(String)? onSearch;

  const ProjectOverview(
      {
    super.key,
    this.projects,
      required this.onNewProjectTap,
    this.onOpenQuickStudioTap,
      required this.leftItemClickIndex,
      this.onSearch
  });

  @override
  State<ProjectOverview> createState() => _ProjectOverviewState();
}

class _ProjectOverviewState extends State<ProjectOverview>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  int activeIndex = 0;
  double appbarSize = 75.0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: RContainer(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: ColorConstants.black19),
          ),
        ),
        color: AppThemes.getCardColor(),
        height: double.infinity,
        width: double.infinity,
        child: RColumn(
          children: [
            Expanded(
              child: RContainer(
                bgColor: AppThemes.getCardColor(),
                child: ProjectOverviewTemplateView(
                  onOpenQuickStudioTap: () {
                    widget.onOpenQuickStudioTap!();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }
}
