
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sql_manager/common_all/commonwidget/appUpdateDilog.dart';
import 'package:sql_manager/common_all/commonwidget/common_Alertdilog.dart';
import 'package:sql_manager/common_all/commonwidget/common_text.dart';
import 'package:sql_manager/common_all/commonwidget/commonelevatedbutton.dart';
import 'package:sql_manager/common_all/commonwidget/easyloding.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/commonwidgetclass/NoDataFound.dart';
import 'package:sql_manager/common_all/flutter_tost.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/login/login_Screen.dart';
import 'package:sql_manager/modules/create_tables.dart';
import 'package:sql_manager/modules/detailsScreen.dart';
import 'package:sql_manager/modules/edit_table_screen.dart';
import 'package:sql_manager/modules/tableList_Screen.dart';
import 'package:sql_manager/modules/welcome_Screen.dart';
import 'package:sql_manager/providers_all/common_functionality_providers.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/apiCallVersionCheck/versionCheckViewModel.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/globals.dart';
import 'package:sql_manager/util/shared_prefernces_storedata.dart';
import 'package:sql_manager/util/utility.dart';
import 'package:url_launcher/url_launcher.dart';
import '../common_all/commonwidget/customEcpansionTile.dart';

class DashbordScreen extends StatefulHookConsumerWidget {
  const DashbordScreen({super.key});

  _DashbordScreenState createState() => _DashbordScreenState();
}

class _DashbordScreenState extends ConsumerState<DashbordScreen> {
  final userPreferenceService=UserPreferences();
  List dataBasename = [];
  List getDataList = [];
  Map<String, dynamic>? responces;
  var appVersion;
  TextEditingController addDatabaseCon=TextEditingController();
  FToast fToast = FToast();

  @override
  Widget build(BuildContext context) {
    useEffect(() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      beginFunction() async {
        Map<String,dynamic> formData={
          "inputData": {
            "appname": "DBAPP",
            "appos":Platform.isAndroid? "Android":'IOS'
          }
        };
       await ref.read(versionCheckerProvider).getPlatformVersion(formData);
      }
      beginFunction();
    });});

     ref.listen<VersionCheckerViewModel>(versionCheckerProvider, (previous, next)
    async {
      var appVersionDataModel= next.appVersionDataModel;
      if(appVersionDataModel!=null){
        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        String buildNumber = packageInfo.buildNumber;
        if (appVersionDataModel.versionData != null) {
          if (packageInfo.packageName == Globals.packageName) {
if (Platform.isAndroid) {
              //print(packageInfo.packageName);
              if (int.parse(buildNumber) >= int.parse(appVersionDataModel.versionData!.versionCode!)) {
                // continue...
              } else {
                var skippedVersion=await userPreferenceService.getSkippedVersion();
                // print("skippedVersion: ${skippedVersion}");
                // print("skippedVersion2: ${appVersionDataModel.versionData!.versionName}");
                // print("skippedVersion3: ${appVersionDataModel.versionData!.versionName !=skippedVersion}");

                if(appVersionDataModel.versionData!.versionName !=skippedVersion) {

                  showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (ctx) {
                        return WillPopScope(
                          onWillPop: () async => false,
                          child: AppUpdateDialog(
                              onTapFunction: () {
                                ///print
                                openDineOrderCCAppMarketPlace();
                                // Navigator.pop(context);
                              },
                              skippedVersion: appVersionDataModel.versionData!.versionName!,
                              isSkipable: appVersionDataModel.versionData!.isForce==0?false:true
                          ),
                        );
                      });
                }
                // open the update full screen modal.
                // no skip option id _appVersionData.currentVersions!.android!.force == true
              }
            }
            else if (Platform.isIOS) {
              if (int.parse(buildNumber) >= int.parse(appVersionDataModel.versionData!.versionCode!.toString())) {
                // continue...
              } else {
                // open the update full screen modal.
                // no skip option id _appVersionData.currentVersions!.android!.force == true
               // var skippedVersion = await HiveDbService().hiveGetString(SKIPPED_VERSION) ?? "";
                var skippedVersion=await userPreferenceService.getSkippedVersion();
                if (appVersionDataModel.versionData!.versionCode!.toString() != skippedVersion) {
                  showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (ctx) {
                        return WillPopScope(
                          onWillPop: () async => false,
                          child: AppUpdateDialog(
                              onTapFunction: () {
                                ///print
                                openDineOrderCCAppMarketPlace();
                                // Navigator.pop(context);
                              },
                              skippedVersion: appVersionDataModel.versionData!.versionName!.toString(),
                              isSkipable: appVersionDataModel.versionData!.isForce==0?false:true
                          ),
                        );
                      });
                }
              }
            }
            else {
              // continue...
            }
          }
        } else {
          // continue...
        }
      }
    });
    fToast.init(context);
    appVersion=useState("");
   _getAppVersion().then((value) {
     appVersion.value=value.version;
   });
    String commonDatabaseNames = ref.read(commonDatabaseName.state).state;
    int dataShow = ref.watch(mydatashow.state).state;
    int editShowId = ref.watch(editRowId.state).state;
    String detailsScreenPage = ref.watch(screenShow.state).state;
    useEffect(() {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        beginFunction() async {
          ///====
          final _userPreferenceService = UserPreferences();
          // await _userPreferenceService.saveState(1);
          var state = await _userPreferenceService.getState();

          await _userPreferenceService.getStateQuery();

          ///===
          await ref.read(dataServiceProvider).getDataBase();
          dataBasename = ref.read(dataServiceProvider).dataBaseName;
          // dataBasename.forEach((element) { dbNameSelected.add(false);});
          if (state > 1) {
            var dbname = await _userPreferenceService.getStateDbname();
            ref.read(commonDatabaseName.state).state = dbname;

            ///state 2
            await ref.read(dataServiceProvider).myTableData(dbname);
            ref.read(screenShow.state).state = "";
            ref.read(mydatashow.state).state = dataBasename.indexOf(dbname);
            //await _userPreferenceService.saveState(2);
            if (state > 2) {
              ref.read(screenShow.state).state =
                  await _userPreferenceService.getStateTableName();
            }
          } else {
            await _userPreferenceService.saveState(1);
          }
        }

        beginFunction();
      });
      return;
    }, []);
    getDataList= ref.watch(dataServiceProvider).dataList;
 String appbarTitles=ref.watch(appbarTitle.state).state;
    String scheenshow= appbarTitles==''? ref.watch(screenShow.state).state:appbarTitles;
    String? appbarName=dataShow == -1?'SQL Manager':detailsScreenPage == ""?commonDatabaseNames:detailsScreenPage == "Create Tables"?'Create Tables':editShowId == -1?scheenshow:isEdits?'Edit':'Insert';
  if(appbarName!=null){
    appbarName=appbarName.replaceAll('_', ' ');
  }
   int backButton=dataShow == -1?0:detailsScreenPage == ""?1:editShowId == -1?2:3;

    return ResponsiveLayout(
      mobileBody: dashBordMobileView(context, commonDatabaseNames, dataShow,
          detailsScreenPage, editShowId,appbarName, backButton),
      tabletBody: dashBordDesktopView(context, commonDatabaseNames, dataShow,
          detailsScreenPage, editShowId),
      desktopBody: dashBordDesktopView(context, commonDatabaseNames, dataShow,
          detailsScreenPage, editShowId),
    );
  }

  Widget dashBordDesktopView(BuildContext context, String commonDatabaseNames,
      int dataShow, String detailsScreenPage, int editShowId) {
    return SafeArea(
      child: Scaffold(
        body: Container(
            color: white,
            child: Row(
              children: [
                showDatabasesList(context, commonDatabaseNames, dataShow),
                Expanded(
                    child: dahsbordBody(dataShow, detailsScreenPage, editShowId,
                        commonDatabaseNames)),
              ],
            )),
      ),
    );
  }

  Widget dashBordMobileView(BuildContext context, String commonDatabaseNames,
      int dataShow, String detailsScreenPage, int editShowId,String appbarName,int backButton) {

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(appbarName),
          leading:backButton==0 ? null:backButton==1?
            IconButton( onPressed: () async {
        ref.read(mydatashow.state).state = -1;
        ref.read(commonDatabaseName.state).state = "";
        }, icon: Icon(Icons.arrow_back_ios)):backButton==2? IconButton(onPressed: ()async{
            final _userPreferenceService=UserPreferences();
            await _userPreferenceService.saveState(2);
            ref.read(screenShow.state).state="";

          }, icon: Icon(Icons.arrow_back_ios)):backButton==3?IconButton(onPressed: (){
            ref.read(editRowId.state).state=-1;
          }, icon: Icon(Icons.arrow_back_ios)):null,
        ),
        endDrawer: Drawer(
          child: showDatabasesList(context, commonDatabaseNames, dataShow),
        ),
        body: Container(
          color: white,
          child: dahsbordBody(
              dataShow, detailsScreenPage, editShowId, commonDatabaseNames),
        ),
      ),
    );
  }

  Container dahsbordBody(int dataShow, String detailsScreenPage, int editShowId,
      String commonDatabaseNames) {
    return Container(
        child: dataShow == -1
            ? WelcomeScreen()
            : detailsScreenPage == ""
                ? TableListScreen(
                    dataBasename: dataBasename,
                    mydataview: dataShow,
                    getDataList: getDataList,
                  ):detailsScreenPage == "Create Tables"?CreateTable()
                : editShowId == -1
                    ? DetailsScreen(
                        pageName: detailsScreenPage,
                        dbname: commonDatabaseNames,
                      )
                    : EditTable(dbName: commonDatabaseNames,));
  }

  showDatabasesList(
      BuildContext context, String commonDatabaseNames, int mydataview) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          height: 55,
          width: ResponsiveLayout.isMobile(context)
              ? null
              : MediaQuery.of(context).size.width / 5,
          color: grey300,
          child: Row(
            mainAxisAlignment: ResponsiveLayout.isMobile(context)
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 35,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 8)),
                  onPressed: () async {
                    if (ResponsiveLayout.isMobile(context)) {
                      Navigator.pop(context);
                    }
                    // final userDataclear =
                    //     await UserPreferences().userDetailsClear();
                    ref.read(mydatashow.state).state = -1;
                    ref.read(commonDatabaseName.state).state = "";

                  },
                  label: Text("Home"),
                  icon: Icon(Icons.home),
                ),
              ),
              SizedBox(width: 10),
              SizedBox(
                height: 35,
                child: ElevatedButton.icon(
                 style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 8)
                    ),
                  onPressed: () {
                    commonAlertDialog(
                        context: context,
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Are you sure?',
                                style: TextStyle(fontSize: 18)),
                            SizedBox(height: 10),
                            Text('You will be logged out!',
                                style: TextStyle(fontSize: 16)),
                            SizedBox(height: 10),
                            Divider(),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                SizedBox(
                                  width: 100,
                                  height: 35,
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: white,
                                          foregroundColor: black),
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text('Cancel')),
                                ),
                                SizedBox(
                                  width: 100,
                                  height: 35,
                                  child: ElevatedButton(
                                      onPressed: () async {
                                        final userDataclear =
                                            await UserPreferences()
                                                .userDetailsClear();
                                        ref.read(mydatashow.state).state = -1;
                                        ref.read(commonDatabaseName.state).state = "";
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  LoginScreen(),
                                            ));
                                      },
                                      child: Text('Yes')),
                                ),
                              ],
                            )
                          ],
                        ));
                  },
                  label: Text("Logout"),
                  icon: Icon(Icons.logout),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            width: ResponsiveLayout.isMobile(context) ? double.infinity : null,
            color: Color(0xffe8e8e8),
            child:   ScrollConfiguration(
              behavior:customScrollConfigBeh(context),
              child: SingleChildScrollView(
                controller: ScrollController(),
                child: CustomExpansionTile(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Databases",
                          style: TextStyle(color: black),
                        ),
                       IconButton(onPressed: ()async{
                           await ref.read(dataServiceProvider).getDataBase();
                            dataBasename=  ref.watch(dataServiceProvider).dataBaseName;
                       }, icon:  Icon(Icons.refresh,color: black87,))
                      ],
                    ),
                    width: MediaQuery.of(context).size.width / 5,
                    //decoration: const BoxDecoration(border: Border(right: BorderSide(color:Colors.black,width: 3))),
                    children:[


                      InkWell(
                        child: Container(
                          padding: EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                              border:
                              Border(left: BorderSide(color: black, width: 1)),
                            ),
                          margin: EdgeInsets.only(left: 20),
                          // child: InkWell(
                          child: Row(
                            children: [
                              Container(width: 15, height: 1, color: black),
                              SizedBox(width: 10),
                              Text("new +"),
                            ],
                          ),
                          ),
                        onTap: (){
                          if(ResponsiveLayout.isMobile(context)){
                          Navigator.pop(context);}
                          commonAlertDialog(context: context,content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              commonText(
                                  data: 'Create Database',
                                  fontWeight: FontWeight.w600),
                              SizedBox(height: 10),
                              // commonText(
                              //     data:
                              //     'This label helps to find queries',
                              //     fontSize: 14),
                              // SizedBox(height: 10),
                              Container(
                                // width: 180,
                                child: TextFormField(
                                    decoration: InputDecoration(
                                        contentPadding:
                                        EdgeInsets.symmetric(
                                            horizontal: 10),
                                        border: OutlineInputBorder(),
                                        hintText: 'Database name'),
                                    controller: addDatabaseCon
                                ),
                              ),
                            ],
                          ),
                              actions: [
                                CommonElevatedButton(
                                    backgroundColor: white,
                                    foregroundColor: black,
                                    onPressed: () {
                                      Navigator.pop(context);
                                      addDatabaseCon.clear();
                                    },
                                    child: Text("Cancel")),
                                CommonElevatedButton(
                                    onPressed:() async {
                                      if(addDatabaseCon.text.isEmpty){
                                        showCustomToast(
                                            fToast, false, ' Please Enter Database name');
                                      }else
                                      {
                                        Map<String, dynamic> responce= await ref.read(serviceProvider).createDB(addDatabaseCon.text);
                                        if(!Utility.checkEmpty(responce)) {
                                          /* showCustomToast(
                                            fToast,
                                            responce['status'] == 'Success'
                                                ? true
                                                : false,
                                            responce['msg']);*/
                                          if (responce['status'] == 'Success') {
                                            showCustomToast(
                                                fToast, true,
                                                responce['msg']);
                                            await ref.read(dataServiceProvider).getDataBase();
                                            /*await ref .read(dataServiceProvider)
                                                .getDataBase();
                                            var currentDataBaseList =
                                                dataBaseName;
                                            ref.read(dataServiceProvider).dataBaseName =currentDataBaseList;*/
                                            // print(currentDataBaseList);
                                            Navigator.pop(context);
                                            addDatabaseCon.clear();
                                          }else{
                                            String erMsgResponce = responce['msg'].toString();
                                            if(erMsgResponce.contains(':')&&erMsgResponce.contains(';')){
                                              var data=erMsgResponce.split(':');
                                              var finalRes= data[1].split(';');
                                              showCustomToast(
                                                  fToast,
                                                  false,
                                                  finalRes[0]);
                                            }else{
                                              showCustomToast(
                                                  fToast,
                                                  false,
                                                  erMsgResponce);
                                            }
                                          }

                                        }
                                      /*  showCustomToast(fToast,responce['status']=='Success'?true:false,responce['msg']);
                                        if(responce['status']=='Success'){
                                          await ref.read(dataServiceProvider).getDataBase();
                                         // var   currentDataBaseList= dataBaseName;
                                          //ref.read(dataServiceProvider).dataBaseName= currentDataBaseList;
                                         // print(currentDataBaseList);
                                        }

                                        Navigator.pop(context);
                                        addDatabaseCon.clear();*/
                                      }
                                    },
                                    child: Text('Create'))
                              ]
                          );
                        },
                      ),


                       for(int index=0;index<dataBasename.length;index++)
                         InkWell(
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          decoration: BoxDecoration(
                              border:
                                  Border(left: BorderSide(color: black, width: 1)),
                              color: commonDatabaseNames == dataBasename[index]
                                  ? white
                                  : transparent /*dbNameSelected[index]?white:transparent*/),
                          margin: EdgeInsets.only(left: 20),
                          // child: InkWell(
                              child: Row(
                                children: [
                                  Container(width: 15, height: 1, color: black),
                                  SizedBox(width: 10),
                                  Text("${dataBasename[index]}"),
                                ],
                              ),
                               ),
                          onTap: () async {
                            showLoadingDialog(context);
                            await ref .read(dataServiceProvider).myTableData(dataBasename[index]);
                            ref.read(screenShow.state).state = "";
                            ref.read(editRowId.state).state = -1;
                            ref.read(commonDatabaseName.state).state =
                            dataBasename[index];
                            ref.read(mydatashow.state).state = index;
                            final _userPreferenceService = UserPreferences();
                            await _userPreferenceService.saveState(2);
                            await _userPreferenceService.getState();
                            await _userPreferenceService
                                .saveStateDbname(dataBasename[index]);
                            hideLoding(context);
                            if (ResponsiveLayout.isMobile(context)) {
                              Navigator.pop(context);
                            }
                          }),
                    ]
                 ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: commonText(data: "App Version: ${appVersion.value}"),
        )
      ],
    );
  }
  Future<PackageInfo> _getAppVersion()async {
    return await PackageInfo.fromPlatform();
  }
  void openDineOrderCCAppMarketPlace() {
    if (Platform.isAndroid || Platform.isIOS) {
      final appId = Platform.isAndroid ? 'com.sql.manager.app' : 'com.sql.manager.app';
      final url = Uri.parse(
        Platform.isAndroid
            ? "market://details?id=$appId"
            : "https://apps.apple.com/app/id$appId",
      );
      launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }
}
