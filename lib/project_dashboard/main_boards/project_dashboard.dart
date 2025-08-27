import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';


class ProjectDashboard extends StatefulWidget {
  final String? createProjectValue;
  final void Function()? onNewProjectTap;
  final void Function(String menuName)? onMenuTapped;
  final void Function()? onNewConnectionTap;
  final void Function(ConnectionData)? onEditConnectionTap;
  final String? leftItemClickIndex;
  final void Function(String)? onSearch;

  const ProjectDashboard(
      {super.key,
      this.createProjectValue,
      this.onNewProjectTap,
      this.onMenuTapped,
      required this.leftItemClickIndex,
      this.onSearch,
      this.onNewConnectionTap,
      this.onEditConnectionTap});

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
    checkToken();
    return Scaffold(
      body: BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
          return RContainer(
            bgColor: AppThemes.color2,
            height: double.infinity,
            width: double.infinity,
            child: RColumn(
              children: [

                Expanded(
                  child: DashboardTemplateView(
                    onNewConnectionTap: (){
                      if(widget.onNewConnectionTap!=null){
                        widget.onNewConnectionTap!();
                      }
                    },
                    onEditConnectionTap: (connection){
                      if(widget.onEditConnectionTap!=null){
                        widget.onEditConnectionTap!(connection!);
                      }
                    },
                    onNewProjectTap: () {
                      widget.onNewProjectTap!();
                    },
                    onMenuTapped: (value) {
                      widget.onMenuTapped!(value);
                    },
                  ),
                ),
              ],
            ),
          );
        }
      ),
    );
  }

  Future<void> checkToken() async {
    final loggedInUserId = await HiveDBService().hiveGetString(HiveConstants.userId);
    final workspaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId);

    if (loggedInUserId == null || loggedInUserId.isEmpty || workspaceId == null || workspaceId.isEmpty) {
      doLogout(ctx!, "Invalid Token!", "2");
    }

  }
}

