import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/Common/helper/navigation_helper.dart';
import 'package:sql_manager/auth/bloc/auth_bloc.dart';
import 'package:sql_manager/common_all/commonwidgetclass/NoDataFound.dart';
import 'package:sql_manager/login/login_Screen.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';
import 'package:sql_manager/modules/home/theme/bloc/bloc.dart';
import 'package:sql_manager/modules/home/theme/bloc/event.dart';
import 'package:sql_manager/modules/home/theme/bloc/state.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_bloc.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_event.dart';
import 'package:sql_manager/modules/project_dashboard/diagram_dashboard.dart';
import 'package:sql_manager/providers_all/common_functionality_providers.dart';
import 'package:sql_manager/util/shared_prefernces_storedata.dart';
import 'package:sql_manager/util/utility.dart';
import 'package:sql_manager/workspace/bloc/work_space_bloc.dart';
import 'dart:io' show Platform;
import 'modules/home/editor_dashboard/new_dashboard.dart';

//final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
String staticConfig = "";
Future<void> main() async {
  await CustomNavigationHelper.initialize();
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  }

  await HiveDBService().open();
  /*if(Platform.isAndroid||Platform.isIOS) {
     SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
   }*/
  //runApp( Phoenix(child: ProviderScope(child: MyApp())) );
  runApp( ProviderScope(child: MyApp()));
}

class MyApp extends HookConsumerWidget {

    MyApp({super.key});
  bool isLoginApiSuccess=false;
  bool isLoading=true;

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final isInitial = useState(true);
    useEffect(() {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        beginFun() async{
          final _userPreferenceService=UserPreferences();
          UserDetails ud=await _userPreferenceService.getUserData();
          if(!Utility.checkEmpty(ud.localhost)) {
            //print("ud.localhost: ${ud.localhost}");
            //print("ud.username: ${ud.username}");
            //print("ud.password: ${ud.password}");
           if(await _userPreferenceService.getIsLogin()) {
             var resp = await ref.read(serviceProvider).Login(
                 ud.localhost, ud.username, ud.password);

           // print("object::::::::$resp");
            if(resp['status']=="success"){
              isLoginApiSuccess=true;
            }else{
               isLoginApiSuccess=false;
            }}
            isLoading=false;
            isInitial.value=!isInitial.value;
          }else{
            isLoading=false;
            isInitial.value=!isInitial.value;
          }

        }
        beginFun();
      });
      return;
    }, []);
    return MultiBlocProvider(
      providers: [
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
      ],
      child:  BlocBuilder<ThemeBloc,ThemeState>(
        builder: (context,state) {
          return MaterialApp.router(
            builder: (context, child) {
              child = EasyLoading.init()(context, child);
              return child;
            },
            debugShowCheckedModeBanner: false,
            title: 'Kuick Studio',
            theme: state.themeData,
            routerConfig: CustomNavigationHelper.router,
          );


            /*MaterialApp(
            debugShowCheckedModeBanner: false,
            navigatorKey: rootNavigatorKey,
            title: 'SQL manager',
            theme: state.themeData,
            *//*theme: ThemeData(
                primarySwatch:Colors.grey,
                primaryColor: black87,
                appBarTheme: AppBarTheme(backgroundColor: black87,foregroundColor:white),
                elevatedButtonTheme: ElevatedButtonThemeData(
                    style: ElevatedButton.styleFrom(backgroundColor:black,foregroundColor: white)
                ),
                textButtonTheme: TextButtonThemeData(style:TextButton.styleFrom(foregroundColor:black))
            ),*//*
            //home:isLoading? const LoadingScreen():isLoginApiSuccess?const DashbordScreen(): const LoginScreen(),
            //home:isLoading? const LoadingScreen():isLoginApiSuccess?const NewDashboard(): const LoginScreen(),
            //home:isLoading? const LoadingScreen():isLoginApiSuccess?const DiagramDashboard(): const LoginScreen(),
            home:isLoading? const LoadingScreen():isLoginApiSuccess?const DiagramDashboard(): const DiagramDashboard(),
          );*/
        }
      )
    );
  }
}
