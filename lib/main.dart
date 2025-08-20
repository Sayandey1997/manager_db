import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'dart:io' show Platform;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/event.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home_screen_main/bloc/editor_view_bloc/bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/account_setting/bloc/account_update_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/account_setting/bloc/notification_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/add_project_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/gen_setup_page_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/invite_member_bloc/invite_member_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/email_preferences/bloc/email_preferences_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/email_preferences/repositories/email_preferences_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/file_upload/bloc/file_upload_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/file_upload/file_upload_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard_bloc/dashboard_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/dashboard_bloc/dashboard_operations_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/widgets/bloc/searchbutton_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_settings_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/repository/page_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/password_security/bloc/password_security_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/password_security/bloc/user_log_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/password_security/repositories/password_security_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/project_head_info/project_head_info_bloc/project_head_info_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/project_head_info/project_head_info_bloc/setup_project_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/analytics_bloc/analytics_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/analytics_bloc/analytics_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/bloc/commonheader_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/bloc/setting_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/members_bloc/member_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/members_bloc/member_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace/bloc/updated_work_space_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace/workspace_project_bloc/workspace_repo.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace_team/team_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace_team/team_repo.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_event.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_bloc.dart';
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

  final PageRepo pageRepository = PageRepo();
  final WorkspaceRepo workspaceRepository = WorkspaceRepo();
  final SetupProjectRepo setupProjectRepository = SetupProjectRepo();
  final ProjectRepo projectRepo = ProjectRepo();
  final FileUploadRepo fileUploadRepo = FileUploadRepo();
  final AnalyticsRepository analyticsRepo = AnalyticsRepository();

  runApp(MyApp(pageRepository: pageRepository,workspaceRepository: workspaceRepository,
    setupProjectRepository: setupProjectRepository,projectRepo: projectRepo,
    fileUploadRepo: fileUploadRepo,analyticsRepo: analyticsRepo,));
}
class MyApp extends StatefulWidget {
  final PageRepo? pageRepository;
  final WorkspaceRepo? workspaceRepository;
  final SetupProjectRepo? setupProjectRepository;
  final ProjectRepo? projectRepo;
  final FileUploadRepo? fileUploadRepo;
  final AnalyticsRepository? analyticsRepo;

  const MyApp({Key? key,required this.pageRepository, this.workspaceRepository, this.setupProjectRepository, this.projectRepo, this.fileUploadRepo, this.analyticsRepo}) : super(key: key);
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

          BlocProvider(create: (context) => SignupBloc()),
          BlocProvider(create: (context) => OTPVerifyBloc()),
          BlocProvider(create: (context) => LoginBloc()),
          BlocProvider(create: (context) => ForgetPasswordBloc()),
          BlocProvider(create: (context) => ChangePasswordBloc()),
          BlocProvider(create: (context) => UpdateUserDetailsBloc()),

          BlocProvider(create: (context) => DashboardBloc()),
          BlocProvider(create: (context) => OnBoardingBloc()),
          BlocProvider(create: (context) => ConnectivityBloc()..add(ConnectivityStarted()),),

          BlocProvider(create: (context) => PageBloc(widget.pageRepository),),
          BlocProvider(
            create: (context) => PageSettingsBloc(widget.pageRepository),
          ),

          BlocProvider(
            create: (context) => GetProjectBloc(widget.projectRepo, widget.setupProjectRepository),
          ),
          BlocProvider(
            create: (context) => FileUploadBloc(widget.fileUploadRepo),
          ),
          BlocProvider(
            create: (context) => InviteMemberBloc(widget.projectRepo),
          ),
          BlocProvider(
            create: (context) => GetSettingBloc(),
          ),
          BlocProvider(
            create: (context) => WorkspaceBloc(),
          ),
          BlocProvider(
            create: (context) =>
                ProjectSetupBloc(widget.setupProjectRepository),
          ),
          BlocProvider(create: (context) =>AnalyticsBloc(widget.analyticsRepo)),
          BlocProvider(create: (context) =>GenSetupPageBloc()),
          BlocProvider(create: (context) =>NotificationBloc()),
          BlocProvider(create: (context) =>UserLogBloc()),
          BlocProvider(create: (context) =>DashboardOperationsBloc()),
          BlocProvider(create: (context) =>AccountUpdateBloc()),
          BlocProvider(create: (context) => EditorViewBloc()),
          BlocProvider(create: (context)=>TeamBloc(repository: TeamRepository.instance)),
          BlocProvider(create: (context)=>EmailPreferencesBloc(repository: EmailPreferencesRepository.instance)),
          BlocProvider(create: (context)=>PasswordSecurityBloc(repository: PasswordSecurityRepository.instance)),
          BlocProvider(create: (context)=>MembersBloc(MembersRepository())),
          BlocProvider(create: (context)=>UpdatedWorkSpaceBloc()),
          BlocProvider(create: (context)=>SearchbuttonBloc()),
          BlocProvider(create: (context) => CommonheaderBloc()),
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
