import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'dart:io' show Platform;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/event.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_event.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_bloc.dart';
import 'package:kuick_diagram/workspace/bloc/work_space_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

//final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
String staticConfig = "";
Future<void> main() async {
  usePathUrlStrategy(); // for # remove
  await CustomNavigationHelper.initialize();

  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  }

  await HiveDBService().open();
  var token = (await HiveDBService().hiveGetString("X-DB-Credentials")) ?? '';
  Constants.connectionToken=token;
  isBottomPanel.value=false;
  Map<String, String> myMap = {};
  myMap['content-type'] = 'application/json;charset=UTF-8';
  myMap['uuid'] = '';
  myMap['appname'] = 'cms';
  myMap['scheme'] = 'https';
  myMap['prj'] = "";
  myMap['config'] =staticConfig;
  myMap['X-DB-Credentials'] = token??"";
  ApiHeaders.headers = myMap;

  runApp(MyApp());
}
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLoginApiSuccess=false;
  bool isLoading=true;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ProjectBloc(),
          ),
          BlocProvider(
            create: (context) => HomeBloc(),
          ),
          BlocProvider(
            create: (context) =>
            ConnectivityBloc()..add(ConnectivityStarted()),
          ),
          BlocProvider(
            create: (context) => ThemeBloc()..add(GetThemeEvent()),
          ),
          BlocProvider(
            create: (context) => WorkSpaceBloc(),
          ),

          BlocProvider(
            create: (context) => SignupBloc(),
          ),
          BlocProvider(
            create: (context) => OTPVerifyBloc(),
          ),
          BlocProvider(
            create: (context) => LoginBloc(),
          ),
          BlocProvider(
            create: (context) => ForgetPasswordBloc(),
          ),
          BlocProvider(
            create: (context) => ChangePasswordBloc(),
          ),
          BlocProvider(
            create: (context) => OnBoardingBloc(),
          ),
        ],
        child:  BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            return MaterialApp.router(
              title: "Kuick Diagram",
              debugShowCheckedModeBanner: false,
              routerConfig: CustomNavigationHelper.router,
              theme: themeState.themeData,
              darkTheme: ThemeData.dark(),
              themeMode: themeState.themeMode,
              builder: (context, child) {
                final easyLoadingBuilder = EasyLoading.init();
                return easyLoadingBuilder(context, child);
              },
            );
          },
        ),

    );
  }
}
