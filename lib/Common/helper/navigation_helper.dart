import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quick_diagram/auth/change_password.dart';
import 'package:quick_diagram/auth/forget_password.dart';
import 'package:quick_diagram/auth/login.dart';
import 'package:quick_diagram/auth/otp_page.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/project_dashboard/diagram_dashboard.dart';



class CustomNavigationHelper {
  static final CustomNavigationHelper _instance =
      CustomNavigationHelper._internal();

  static CustomNavigationHelper get instance => _instance;
  static late final GoRouter router;

  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static const String loginPath = '/signin';
  static const String signupPath = '/signup';
  static const String otpPath = '/otp';
  static const String forgotPasswordPath = '/forgotpassword';
  static const String changePasswordPath = '/changepassword';
  static const String diagramDashboardPath = '/diagramdashboard';
  static const String diagramEditorPath = '/diagrameditor';



  factory CustomNavigationHelper() {
    return _instance;
  }

  CustomNavigationHelper._internal();
  Future<String> getToken() async {
    String token = (await HiveDBService().hiveGetString('token')) ?? '';
    return token;
  }
  static Future<void> initialize() async {
    var token = await _instance.getToken();
    //print('token in helper:::: $token +++++ ${token.length}');
    //var routerConfigVal = loginPath;
    var routerConfigVal = diagramDashboardPath;
    if (token.isEmpty) {
      //routerConfigVal = loginPath;
      routerConfigVal = diagramDashboardPath;
    } else {
      routerConfigVal = diagramDashboardPath;
    }
    router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: routerConfigVal,
      debugLogDiagnostics: true,
      routes: <RouteBase>[
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: changePasswordPath,
          pageBuilder: (context, state) {
            final bool? isSignup = state.extra as bool?;
            return getPage(
              child: ChangePasswordPage(isSignup:isSignup??true,),
              state: state,
            );
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: otpPath,
          pageBuilder: (context, state) {
            bool? isSignup;
            if(state.extra != null&& state.extra is bool){
              isSignup= state.extra as bool;
            }
            return getPage(
              child: OTPPage(
                isSignup: isSignup??true,
              ),
              state: state,
            );

          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: signupPath,
          pageBuilder: (context, state) {
            final bool? isLogin = state.extra as bool?;
            return getPage(
              child: LoginPage(isLogin: isLogin ?? false),
              state: state,
            );
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: forgotPasswordPath,
          pageBuilder: (context, state) {
            if (state.extra != null) {
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              return getPage(
                child: ForgetPasswordPage(
                  email: params['emailId'] ?? '',
                ),
                state: state,
              );
            } else {
              return getPage(
                child: ForgetPasswordPage(
                  email: '',
                ),
                state: state,
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: loginPath,
          pageBuilder: (context, state) {
            final bool? isLogin = state.extra as bool?;
            return getPage(
              child: LoginPage(isLogin: isLogin ?? true),
              state: state,
            );
          },
        ),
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
          path: '/connection/:connectionSlug',
          pageBuilder: (context, state) {
            return getPage(
              child: NewDashboard(),
              state: state,
            );
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/table',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            if (state.extra != null) {
              print("state.extra>>>> ${state.extra}");
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              print("dbName:${params['dbName']}");
              print("tableName:${params['tableName']}");
              print("tableId:${params['tableId']}");
              print("isBottomPanel:${params['isBottomPanel']}");
              print("isCreateTable:${params['isCreateTable']}");
              print("activeIndex:${params['activeIndex']}");
              print("active_index_label:${params['active_index_label']}");
              return getPage(
                child: NewDashboard(
                  isBottomPanel: isBottomPanel,
                  routeType: "table",
                  isCreateTable: true,
                  activeIndex: activeIndex,
                  active_index_label: active_index_label,
                ),
                state: state,
              );
            }
            else {
              print("state.extra:>>>11 ${state.extra}");
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";

              return getPage(
                child: NewDashboard(
                  dbName: db,
                  dbId: dbId,
                  isBottomPanel: true,
                  isCreateTable: true,
                  activeIndex: 0,
                  active_index_label: "CreateTable",
                  routeType: "table",
                ),
                state: state,
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/browser',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            if (state.extra != null) {
              print("state.extra>>>> ${state.extra}");
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              print("dbName:${params['dbName']}");
              print("tableName:${params['tableName']}");
              print("tableId:${params['tableId']}");
              print("isBottomPanel:${params['isBottomPanel']}");
              print("isCreateTable:${params['isCreateTable']}");
              print("activeIndex:${params['activeIndex']}");
              print("active_index_label:${params['active_index_label']}");
              return getPage(
                child: NewDashboard(
                  isBottomPanel: isBottomPanel,
                  routeType: "browser",
                  activeIndex: activeIndex,
                  active_index_label: active_index_label,
                ),
                state: state,
              );
            }
            else {
              print("state.extra:>>>11 ${state.extra}");
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";
              String? table = uri.queryParameters['table'];
              var tableId = uri.queryParameters['tableId']??"db:$db-table:$table";
              print('db: $db');
              print('table: $table');
              return getPage(
                child: NewDashboard(
                  dbName: db,
                  dbId: dbId,
                  tableName: table,
                  tableId: tableId,
                  isBottomPanel: true,
                  isCreateTable: false,
                  activeIndex: 0,
                  active_index_label: "",
                  routeType: "browser",
                ),
                state: state,
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/structure',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            if (state.extra != null) {
              print("state.extra>>>> ${state.extra}");
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              print("dbName:${params['dbName']}");
              print("tableName:${params['tableName']}");
              print("tableId:${params['tableId']}");
              print("isBottomPanel:${params['isBottomPanel']}");
              print("isCreateTable:${params['isCreateTable']}");
              print("activeIndex:${params['activeIndex']}");
              print("active_index_label:${params['active_index_label']}");
              return getPage(
                child: NewDashboard(
                  isBottomPanel: isBottomPanel,
                  routeType: "structure",
                  activeIndex: activeIndex,
                  active_index_label: active_index_label,
                ),
                state: state,
              );
            }
            else {
              print("state.extra:>>>11 ${state.extra}");
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";
              String? table = uri.queryParameters['table'];
              var tableId = uri.queryParameters['tableId']??"db:$db-table:$table";
              print('db: $db');
              print('table: $table');
              return getPage(
                child: NewDashboard(
                  dbName: db,
                  dbId: dbId,
                  tableName: table,
                  tableId: tableId,
                  isBottomPanel: true,
                  isCreateTable: false,
                  activeIndex: 1,
                  active_index_label: "",
                  routeType: "structure",
                ),
                state: state,
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/sql',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            if (state.extra != null) {
              print("state.extra>>>> ${state.extra}");
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              print("dbName:${params['dbName']}");
              print("tableName:${params['tableName']}");
              print("tableId:${params['tableId']}");
              print("isBottomPanel:${params['isBottomPanel']}");
              print("isCreateTable:${params['isCreateTable']}");
              print("activeIndex:${params['activeIndex']}");
              print("active_index_label:${params['active_index_label']}");
              return getPage(
                child: NewDashboard(
                  isBottomPanel: isBottomPanel,
                  routeType: "sql",
                  activeIndex: activeIndex,
                  active_index_label: active_index_label,
                ),
                state: state,
              );
            }
            else {
              print("state.extra:>>>11 ${state.extra}");
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";
              String? table = uri.queryParameters['table'];
              var tableId = uri.queryParameters['tableId']??"db:$db-table:$table";
              print('db: $db');
              print('table: $table');
              return getPage(
                child: NewDashboard(
                  dbName: db,
                  dbId: dbId,
                  tableName: table,
                  tableId: tableId,
                  isBottomPanel: true,
                  isCreateTable: false,
                  activeIndex: 2,
                  active_index_label: "",
                  routeType: "sql",
                ),
                state: state,
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/search',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            if (state.extra != null) {
              print("state.extra>>>> ${state.extra}");
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              print("dbName:${params['dbName']}");
              print("tableName:${params['tableName']}");
              print("tableId:${params['tableId']}");
              print("isBottomPanel:${params['isBottomPanel']}");
              print("isCreateTable:${params['isCreateTable']}");
              print("activeIndex:${params['activeIndex']}");
              print("active_index_label:${params['active_index_label']}");
              return getPage(
                child: NewDashboard(
                  isBottomPanel: isBottomPanel,
                  routeType: "search",
                  activeIndex: activeIndex,
                  active_index_label: active_index_label,
                ),
                state: state,
              );
            }
            else {
              print("state.extra:>>>11 ${state.extra}");
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";
              String? table = uri.queryParameters['table'];
              var tableId = uri.queryParameters['tableId']??"db:$db-table:$table";
              print('db: $db');
              print('table: $table');
              return getPage(
                child: NewDashboard(
                  dbName: db,
                  dbId: dbId,
                  tableName: table,
                  tableId: tableId,
                  isBottomPanel: true,
                  isCreateTable: false,
                  activeIndex: 3,
                  active_index_label: "",
                  routeType: "search",
                ),
                state: state,
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/insert',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            if (state.extra != null) {
              print("state.extra>>>> ${state.extra}");
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              print("dbName:${params['dbName']}");
              print("tableName:${params['tableName']}");
              print("tableId:${params['tableId']}");
              print("isBottomPanel:${params['isBottomPanel']}");
              print("isCreateTable:${params['isCreateTable']}");
              print("activeIndex:${params['activeIndex']}");
              print("active_index_label:${params['active_index_label']}");
              return getPage(
                child: NewDashboard(
                  isBottomPanel: isBottomPanel,
                  routeType: "insert",
                  activeIndex: activeIndex,
                  active_index_label: active_index_label,
                ),
                state: state,
              );
            }
            else {
              print("state.extra:>>>11 ${state.extra}");
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";
              String? table = uri.queryParameters['table'];
              var tableId = uri.queryParameters['tableId']??"db:$db-table:$table";
              print('db: $db');
              print('table: $table');
              return getPage(
                child: NewDashboard(
                  dbName: db,
                  dbId: dbId,
                  tableName: table,
                  tableId: tableId,
                  isBottomPanel: true,
                  isCreateTable: false,
                  activeIndex: 4,
                  active_index_label: "",
                  routeType: "insert",
                ),
                state: state,
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/export',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            if (state.extra != null) {
              print("state.extra>>>> ${state.extra}");
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              print("dbName:${params['dbName']}");
              print("tableName:${params['tableName']}");
              print("tableId:${params['tableId']}");
              print("isBottomPanel:${params['isBottomPanel']}");
              print("isCreateTable:${params['isCreateTable']}");
              print("activeIndex:${params['activeIndex']}");
              print("active_index_label:${params['active_index_label']}");
              return getPage(
                child: NewDashboard(
                  isBottomPanel: isBottomPanel,
                  routeType: "export",
                  activeIndex: activeIndex,
                  active_index_label: active_index_label,
                ),
                state: state,
              );
            }
            else {
              print("state.extra:>>>11 ${state.extra}");
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";
              String? table = uri.queryParameters['table'];
              var tableId = uri.queryParameters['tableId']??"db:$db-table:$table";
              print('db: $db');
              print('table: $table');
              return getPage(
                child: NewDashboard(
                  dbName: db,
                  dbId: dbId,
                  tableName: table,
                  tableId: tableId,
                  isBottomPanel: true,
                  isCreateTable: false,
                  activeIndex: 5,
                  active_index_label: "",
                  routeType: "export",
                ),
                state: state,
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/import',
          pageBuilder: (context, state) {
            print("state.extra: ${state.extra}");
            if (state.extra != null) {
              print("state.extra>>>> ${state.extra}");
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              print("dbName:${params['dbName']}");
              print("tableName:${params['tableName']}");
              print("tableId:${params['tableId']}");
              print("isBottomPanel:${params['isBottomPanel']}");
              print("isCreateTable:${params['isCreateTable']}");
              print("activeIndex:${params['activeIndex']}");
              print("active_index_label:${params['active_index_label']}");
              return getPage(
                child: NewDashboard(
                  isBottomPanel: isBottomPanel,
                  routeType: "import",
                  activeIndex: activeIndex,
                  active_index_label: active_index_label,
                ),
                state: state,
              );
            }
            else {
              print("state.extra:>>>11 ${state.extra}");
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";
              String? table = uri.queryParameters['table'];
              var tableId = uri.queryParameters['tableId']??"db:$db-table:$table";
              print('db: $db');
              print('table: $table');
              return getPage(
                child: NewDashboard(
                  dbName: db,
                  dbId: dbId,
                  tableName: table,
                  tableId: tableId,
                  isBottomPanel: true,
                  isCreateTable: false,
                  activeIndex: 6,
                  active_index_label: "",
                  routeType: "import",
                ),
                state: state,
              );
            }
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
