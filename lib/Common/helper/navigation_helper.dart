import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sql_manager/modules/home/editor_dashboard/new_dashboard.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';
import 'package:sql_manager/modules/project_dashboard/diagram_dashboard.dart';
import 'package:sql_manager/modules/project_dashboard/main_boards/project_dashboard.dart';


class CustomNavigationHelper {
  static final CustomNavigationHelper _instance =
      CustomNavigationHelper._internal();

  static CustomNavigationHelper get instance => _instance;
  static late final GoRouter router;

  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();


  static const String diagramDashboardPath = '/diagramdashboard';
  static const String diagramEditorPath = '/diagrameditor';


  factory CustomNavigationHelper() {
    return _instance;
  }

  CustomNavigationHelper._internal();

  static Future<void> initialize() async {
    var routerConfigVal = diagramDashboardPath;
    router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: routerConfigVal,
      debugLogDiagnostics: true,
      routes: <RouteBase>[
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: diagramDashboardPath,
          pageBuilder: (context, state) {
            return getPage(
              child:DiagramDashboard(),
              state: state,
            );
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '${CustomNavigationHelper.diagramEditorPath}/:id',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            return getPage(
              child:NewDashboard(),
              state: state,
            );
          },
        ),



      ],
    );
  }


  static Page getPage({
    required Widget child,
    required GoRouterState state,
  }) {
    return MaterialPage(
      key: state.pageKey,
      child: child,
    );
  }
}
