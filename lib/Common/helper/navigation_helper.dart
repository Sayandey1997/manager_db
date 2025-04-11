import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sql_manager/auth/change_password.dart';
import 'package:sql_manager/auth/forget_password.dart';
import 'package:sql_manager/auth/login.dart';
import 'package:sql_manager/auth/otp_page.dart';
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
    var routerConfigVal = loginPath;
    if (token.isEmpty) {
      routerConfigVal = loginPath;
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
          path: '${CustomNavigationHelper.diagramEditorPath}',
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
