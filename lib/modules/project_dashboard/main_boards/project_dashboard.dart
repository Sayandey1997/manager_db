import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/modules/project_dashboard/diagram_dashboard_appbar.dart';
import 'package:sql_manager/modules/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:sql_manager/r_widget/r_column.dart';
import 'package:sql_manager/r_widget/r_container.dart';

class ProjectDashboard extends StatefulWidget {
  final String? createProjectValue;
  final void Function()? onNewProjectTap;
  final void Function(String menuName)? onMenuTapped;

  final String? leftItemClickIndex;
  final void Function(String)? onSearch;

  const ProjectDashboard(
      {super.key,
      this.createProjectValue,
      this.onNewProjectTap,
      this.onMenuTapped,
      required this.leftItemClickIndex,
      this.onSearch});

  @override
  State<ProjectDashboard> createState() => _ProjectDashboardState();
}

class _ProjectDashboardState extends State<ProjectDashboard>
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
        color: AppThemes.getCardColor(),
        height: double.infinity,
        width: double.infinity,
        child: RColumn(
          children: [
            Expanded(
              child: RContainer(
                bgColor: AppThemes.getCardColor(),
                child: DashboardTemplateView(
                  onNewProjectTap: () {
                    widget.onNewProjectTap!();
                  },
                  onMenuTapped: (value) {
                    widget.onMenuTapped!(value);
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

