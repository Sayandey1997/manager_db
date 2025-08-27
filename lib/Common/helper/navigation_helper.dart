import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/auth/change_password.dart';
import 'package:kuick_diagram/home/auth/forget_password.dart';
import 'package:kuick_diagram/home/auth/login.dart';
import 'package:kuick_diagram/home/auth/otp_page.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home_screen_main/view/home_screen_main.dart' show HomeScreenMain;
import 'package:kuick_diagram/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:kuick_diagram/project_dashboard/diagram_dashboard.dart';



class CustomNavigationHelper {
  static final CustomNavigationHelper _instance =
      CustomNavigationHelper._internal();

  static CustomNavigationHelper get instance => _instance;
  static late final GoRouter router;

  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();



  static const String signupPath = '/signup';
  static const String otpPath = '/otp';
  static const String changePasswordPath = '/changepassword';
  static const String loginPath = '/signin';
  static const String forgotPasswordPath = '/forgotpassword';
  static const String diagramDashboardPath = '/diagramdashboard';
  static const String diagramEditorPath = '/diagrameditor';
  static const String editorViewPath = '/dashboard';
  static const String dashboardPath = '/dashboard';


  factory CustomNavigationHelper() {
    return _instance;
  }

  CustomNavigationHelper._internal();
  Future<String> getToken() async {
    String token = (await HiveDBService().hiveGetString('token')) ?? '';
    return token;
  }
  Future<String> getISLogin() async {
    String isLogin = (await HiveDBService().hiveGetString(HiveConstants.isLogin)) ?? '';
    //print("isLogin::: $isLogin");
    return isLogin;
  }
  static Future<void> initialize() async {
    print("initialize route");
    var token = await _instance.getToken();
    var isLogin = await _instance.getISLogin();
    // print('token in helper:::: $token +++++ ${token.length}');
    var routerConfigVal = loginPath;
    if (isLogin.isNotEmpty&&token.isNotEmpty) {
      routerConfigVal = dashboardPath;
      //routerConfigVal = diagramDashboardPath;
    } else {
      routerConfigVal = loginPath;
    }
    router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: routerConfigVal,
      debugLogDiagnostics: true,
      routes: <RouteBase>[
        /*GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '${CustomNavigationHelper.editorViewPath}/:id/:pageId',
          pageBuilder: (context, state) {
            ProjectInfoDataStore().setProjectInfoData(ProjectInfoData(projectId:  ApiConstants.projectId,projectName: ApiConstants.projectName));
            if(!checkEmpty(ApiConstants.usrId)){
              ProjectInfoDataStore().setProjectInfoData(ProjectInfoData(userId:ApiConstants.usrId.toString()));
            }
            return getPage(
              child: EditorView(
                productId: ApiConstants.projectId,
                pageId: ApiConstants.pageId,
              ),
              state: state,
            );
          },
        ),*/
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: dashboardPath,
          pageBuilder: (context, state) {
            authEmailId.value =  "";
            bool isLoadedData=false;
            if(state.extra != null&& state.extra is bool){
              isLoadedData= state.extra as bool;
            }
            return getPage(
              canPop: false,
              child:  HomeScreenMain(isLoaded: isLoadedData),
              state: state,
            );
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '${CustomNavigationHelper.editorViewPath}/:id/:pageId',
          pageBuilder: (context, state) {
            ProjectInfoDataStore().setProjectInfoData(ProjectInfoData(projectId:  ApiConstants.projectId,projectName: ApiConstants.projectName));
            if(!checkEmpty(ApiConstants.usrId)){
              ProjectInfoDataStore().setProjectInfoData(ProjectInfoData(userId:ApiConstants.usrId.toString()));
            }
            return getPage(
              child: DiagramDashboard(),
              state: state,
            );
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
              final Map<String, dynamic> params =
              state.extra as Map<String, dynamic>;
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
          path: changePasswordPath,
          pageBuilder: (context, state) {
            final bool? isSignup = state.extra as bool?;
            return getPage(
              canPop: false,
              child: ChangePasswordPage(isSignup:isSignup??true,),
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
          builder: (context, state) {
            if (state.extra != null) {
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              return NewDashboard(
                isBottomPanel: isBottomPanel,
                routeType: "table",
                isCreateTable: true,
                activeIndex: activeIndex,
                active_index_label: active_index_label,
              );
            }
            else {
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";

              return NewDashboard(
                dbName: db,
                dbId: dbId,
                isBottomPanel: true,
                isCreateTable: true,
                activeIndex: 0,
                active_index_label: "CreateTable",
                routeType: "table",
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/browser',
          builder: (context, state) {
            if (state.extra != null) {
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];
              return NewDashboard(
                isBottomPanel: isBottomPanel,
                routeType: "browser",
                activeIndex: activeIndex,
                active_index_label: active_index_label,
              );
            }
            else {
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
              return NewDashboard(
                dbName: db,
                dbId: dbId,
                tableName: table,
                tableId: tableId,
                isBottomPanel: true,
                isCreateTable: false,
                activeIndex: 0,
                active_index_label: "",
                routeType: "browser",
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/structure',
          builder: (context, state) {
            if (state.extra != null) {
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              return NewDashboard(
                isBottomPanel: isBottomPanel,
                routeType: "structure",
                activeIndex: activeIndex,
                active_index_label: active_index_label,
              );
            }
            else {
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
              return NewDashboard(
                dbName: db,
                dbId: dbId,
                tableName: table,
                tableId: tableId,
                isBottomPanel: true,
                isCreateTable: false,
                activeIndex: 1,
                active_index_label: "",
                routeType: "structure",
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/sql',
          builder: (context, state) {
            if (state.extra != null) {
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              return NewDashboard(
                isBottomPanel: isBottomPanel,
                routeType: "sql",
                activeIndex: activeIndex,
                active_index_label: active_index_label,
              );
            }
            else {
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
              return NewDashboard(
                dbName: db,
                dbId: dbId,
                tableName: table,
                tableId: tableId,
                isBottomPanel: true,
                isCreateTable: false,
                activeIndex: 2,
                active_index_label: "",
                routeType: "sql",
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/search',
          builder: (context, state) {
            if (state.extra != null) {
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              return NewDashboard(
                isBottomPanel: isBottomPanel,
                routeType: "search",
                activeIndex: activeIndex,
                active_index_label: active_index_label,
              );
            }
            else {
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
              return NewDashboard(
                dbName: db,
                dbId: dbId,
                tableName: table,
                tableId: tableId,
                isBottomPanel: true,
                isCreateTable: false,
                activeIndex: 3,
                active_index_label: "",
                routeType: "search",
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/insert',
          builder: (context, state) {
            if (state.extra != null) {
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              return  NewDashboard(
                isBottomPanel: isBottomPanel,
                routeType: "insert",
                activeIndex: activeIndex,
                active_index_label: active_index_label,
              );
            }
            else {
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
              return NewDashboard(
                dbName: db,
                dbId: dbId,
                tableName: table,
                tableId: tableId,
                isBottomPanel: true,
                isCreateTable: false,
                activeIndex: 4,
                active_index_label: "",
                routeType: "insert",
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/export',
          builder: (context, state) {
            if (state.extra != null) {
              final Map<String, dynamic> params = state.extra as Map<String, dynamic>;
              var dbName = params['dbName'];
              var dbId = params['dbId'];
              var tableName = params['tableName'];
              var tableId = params['tableId'];
              var isBottomPanel = params['isBottomPanel'];
              var isCreateTable = params['isCreateTable'];
              var activeIndex = params['activeIndex'];
              var active_index_label = params['active_index_label'];

              return  NewDashboard(
                isBottomPanel: isBottomPanel,
                routeType: "export",
                activeIndex: activeIndex,
                active_index_label: active_index_label,
              );
            }
            else {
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
              return NewDashboard(
                dbName: db,
                dbId: dbId,
                tableName: table,
                tableId: tableId,
                isBottomPanel: true,
                isCreateTable: false,
                activeIndex: 5,
                active_index_label: "",
                routeType: "export",
              );
            }
          },
        ),
        GoRoute(
          parentNavigatorKey: rootNavigatorKey,
          path: '/connection/:connectionSlug/import',
          builder: (context, state) {
            if (state.extra != null) {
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
              return NewDashboard(
                isBottomPanel: isBottomPanel,
                routeType: "import",
                activeIndex: activeIndex,
                active_index_label: active_index_label,
              );
            }
            else {
              var baseUri = Uri.base.toString();
              // Parse the Uri
              Uri uri = Uri.parse(baseUri);
              // Get the query parameters
              String? db = uri.queryParameters['db'];
              var dbId = uri.queryParameters['dbId']??"db:$db";
              String? table = uri.queryParameters['table'];
              var tableId = uri.queryParameters['tableId']??"db:$db-table:$table";
              return NewDashboard(
                dbName: db,
                dbId: dbId,
                tableName: table,
                tableId: tableId,
                isBottomPanel: true,
                isCreateTable: false,
                activeIndex: 6,
                active_index_label: "",
                routeType: "import",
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
    bool? canPop,
  }) {
    return MaterialPage(
      onPopInvoked: (didPop, result) => canPop,
      canPop: canPop??true,
      key: state.pageKey,
      child: child,
    );
  }
}
