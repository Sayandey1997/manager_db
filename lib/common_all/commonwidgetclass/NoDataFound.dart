
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/common_all/commonwidget/common_Alertdilog.dart';
import 'package:sql_manager/common_all/commonwidget/common_text.dart';
import 'package:sql_manager/common_all/commonwidget/commonelevatedbutton.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/flutter_tost.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/main.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';


class LoadingScreen extends StatefulWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {

@override

  @override
  Widget build(BuildContext context) {
  //Timer(Duration(seconds: 10), ()=>RestartApp());
  return  Center(
      child:CircularProgressIndicator());
  }
}



class NoDataFound extends HookConsumerWidget {
   NoDataFound({
   this.isActiveAddBtn,  Key? key,}) : super(key: key);
  bool? isActiveAddBtn=false;
  @override
  Widget build(BuildContext context,ref) {
    double mHeights=MediaQuery.of(context).size.height;
    double mWidth=MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: ScrollConfiguration(
            behavior:customScrollConfigBeh(context),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/no_results.png',/*height: ResponsiveLayout.isMobile(context)?mWidth*0.5:mWidth*0.2,*/width: ResponsiveLayout.isMobile(context)?mWidth*0.5:mWidth*0.15,fit: BoxFit.fill,),
                  commonText(data: "No Result Found",fontSize: 18,fontWeight: FontWeight.w600),
                  SizedBox(
                    height: 10,
                  )
                ],
              ),
            ),
          ),
        ),
          floatingActionButton:isActiveAddBtn==true?InkWell(
            onTap: (){
              ref.read(screenShow.state).state='Create Tables';
            },
            child: CircleAvatar(

              backgroundColor: blueGrey100,
              child: Icon(Icons.add)),
          ):SizedBox(),

       /* floatingActionButton:isActiveAddBtn==true?InkWell(
          onTap: ()async{

           // ref.read(mydatashow.state).state = -1;
            ref.read(screenShow.state).state='Create Tables';
         */
        /*   commonAlertDialog(context: context,content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                commonText(
                    data: 'Create database',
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
                          showCustomToast(fToast,responce['status']=='Success'?true:false,responce['msg']);
                          if(responce['status']=='Success'){
                            await ref.read(dataServiceProvider).getDataBase();
                            var   currentDataBaseList= dataBaseName;
                            ref.read(dataServiceProvider).dataBaseName= currentDataBaseList;
                            print(currentDataBaseList);
                          }
                          Navigator.pop(context);
                        }
                      },
                      child: Text('Create'))
                ]
            );*/
        /*
          },
          child: CircleAvatar(
            //radius: 50,
              backgroundColor: blueGrey100,
              child: Icon(Icons.add)),
        ):SizedBox(),*/
      ),
    );
  }
}

class RestartApp extends HookConsumerWidget {
   RestartApp({
    Key? key,
  }) : super(key: key);
  void restartApp() {

    if (Platform.isAndroid) {
      SystemChannels.platform.invokeMethod<void>('SystemNavigator.pop');
    } else if (Platform.isIOS) {
      exit(0);
    }
   // runApp( ProviderScope(child: MyApp()));
  }

  @override
  Widget build(BuildContext context,ref) {
    return SafeArea(
      child: Scaffold(
        body:SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*0.3,horizontal:  MediaQuery.of(context).size.width*0.1),
            child: Card(
              child: Center(
                child:Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error,size: 60,),
                    SizedBox(height: 20),
                    commonText(data: ' Oops! something went wrong',fontSize: 18,),
                    SizedBox(height: 20),
                    commonText(data: ' Please close the app and restart'),
                    SizedBox(height: 20),
                    CommonElevatedButton(onPressed: () {
                      restartApp();
                    }, child: Text('Close App')),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}