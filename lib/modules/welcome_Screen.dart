
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/common_all/commonwidget/common_Alertdilog.dart';
import 'package:sql_manager/common_all/commonwidget/common_text.dart';
import 'package:sql_manager/common_all/commonwidget/commonelevatedbutton.dart';
import 'package:sql_manager/common_all/commonwidgetclass/NoDataFound.dart';
import 'package:sql_manager/common_all/flutter_tost.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/providers_all/common_functionality_providers.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/shared_prefernces_storedata.dart';
import 'package:sql_manager/util/utility.dart';

class WelcomeScreen extends HookConsumerWidget {
  WelcomeScreen({
    Key? key,
  }) : super(key: key);
  TextEditingController addDatabaseCon=TextEditingController();
  TextEditingController uploadQueryCon=TextEditingController();
  FToast fToast = FToast();
  @override
  Widget build(BuildContext context,ref) {

    double mHeights=MediaQuery.of(context).size.height;
    double mWidth=MediaQuery.of(context).size.width;
    var dataBaseName= ref.watch(dataServiceProvider).dataBaseName;
    fToast.init(context);
    return  resetApp?RestartApp():Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/welcome_sql.png',/*height: ResponsiveLayout.isMobile(context)?mWidth*0.5:mWidth*0.2,*/width: ResponsiveLayout.isMobile(context)?mWidth*0.5:mWidth*0.15,fit: BoxFit.fill,),
            SizedBox(
              height: 10,
            ),
            commonText(data: "Welcome To SQL",fontSize: 18,fontWeight: FontWeight.w600),
            SizedBox(
              height: 10,
            )
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        height: 45,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: CircleAvatar(
                radius: 50,
                child: IconButton(onPressed: () async {
                  commonAlertDialog(context: context,content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      commonText(
                          data: 'Upload Query',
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
                            maxLines: 5,
                            minLines: 5,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'Type in or Paste the Query Map here'),
                            controller: uploadQueryCon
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
                              uploadQueryCon.clear();
                            },
                            child: Text("Cancel")),
                        CommonElevatedButton(
                            onPressed:() async {
                              if(uploadQueryCon.text.isEmpty){
                                showCustomToast(
                                    fToast, false, 'Please enter query text');
                              }else {
                              var text=uploadQueryCon.text;
                              try {
                                  Map<String, dynamic> queryList = {};
                                  // print(json.decode(text!));
                                  queryList = json.decode(text!);
                                  final _userPreferenceService = UserPreferences();
                                  String savedQuery = await _userPreferenceService.getQueryList();
                                  if (savedQuery.isNotEmpty) {
                                    Map<String, dynamic> dara = json.decode(savedQuery);
                                    queryList.addAll(dara);
                                  }
                                  String data = json.encode(queryList);
                                  _userPreferenceService.saveQueryList(data);
                                  showCustomToast(fToast, true, 'Custom Query added!!');

                                  Navigator.pop(context);
                                  uploadQueryCon.clear();
                                } catch(e) {
                              // print(e);
                              showCustomToast(fToast, false, 'Input text format error');
                              }
                              }
                            },
                            child: Text('Submit'))
                      ]
                  );
                  // FilePickerResult? result = await FilePicker.platform.pickFiles();
                  // // print(result!.files.single.path);
                  // if (result != null) {
                  //   var file_path = result!.files.single.path;
                  //   var text = await _read(file_path!);
                  //   try {
                  //     Map<String, dynamic> queryList = {};
                  //     // print(json.decode(text!));
                  //     queryList = json.decode(text!);
                  //     final _userPreferenceService = UserPreferences();
                  //     String savedQuery = await _userPreferenceService.getQueryList();
                  //     if (savedQuery.isNotEmpty) {
                  //       Map<String, dynamic> dara = json.decode(savedQuery);
                  //       queryList.addAll(dara);
                  //     }
                  //     String data = json.encode(queryList);
                  //     _userPreferenceService.saveQueryList(data);
                  //     showCustomToast(fToast, true, 'Custom Query added!!');
                  //   } catch(e) {
                  //     print(e);
                  //     showCustomToast(fToast, false, 'Input text format error');
                  //   }
                  // } else {
                  //  // print('file ot selected !!');
                  //   showCustomToast(fToast, false, 'Select a File to upload !');
                  // }
                },icon: Icon(Icons.upload)),
              ),
            ),
            /*CircleAvatar(
              radius: 50,
              child: IconButton(onPressed: () async{},icon: Icon(Icons.download)),
            ),*/
            SizedBox(
              height: 45,
              child: commonElevatedButtonIcon(
                onPressed: () {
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
                                  fToast, false, ' Please enter Database name');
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
                                            await ref .read(dataServiceProvider)
                                                .getDataBase();
                                            var currentDataBaseList =
                                                dataBaseName;
                                            ref.read(dataServiceProvider).dataBaseName =currentDataBaseList;
                                            Navigator.pop(context);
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
                                          //Navigator.pop(context);
                                        }
                            }
                          },
                          child: Text('Create'))
                    ]
                );
              },

                child: commonText(
                  data: 'Create Database'),  icon: Icon(Icons.add)),
            ),
          ],
        ),

      )
    //   InkWell(
    //     onTap: ()
    // {
    //       commonAlertDialog(context: context,content: Column(
    //         mainAxisSize: MainAxisSize.min,
    //         crossAxisAlignment:
    //         CrossAxisAlignment.start,
    //         children: [
    //           commonText(
    //               data: 'Create database',
    //               fontWeight: FontWeight.w600),
    //           SizedBox(height: 10),
    //           // commonText(
    //           //     data:
    //           //     'This label helps to find queries',
    //           //     fontSize: 14),
    //           // SizedBox(height: 10),
    //           Container(
    //             // width: 180,
    //             child: TextFormField(
    //                 decoration: InputDecoration(
    //                     contentPadding:
    //                     EdgeInsets.symmetric(
    //                         horizontal: 10),
    //                     border: OutlineInputBorder(),
    //                     hintText: 'Database name'),
    //                 controller: addDatabaseCon
    //             ),
    //           ),
    //         ],
    //       ),
    //           actions: [
    //             CommonElevatedButton(
    //                 backgroundColor: white,
    //                 foregroundColor: black,
    //                 onPressed: () {
    //                   Navigator.pop(context);
    //                   addDatabaseCon.clear();
    //                 },
    //                 child: Text("Cancel")),
    //             CommonElevatedButton(
    //                 onPressed:() async {
    //                   if(addDatabaseCon.text.isEmpty){
    //                     showCustomToast(
    //                         fToast, false, ' Please Enter Database name');
    //                   }else
    //                   {
    //                     Map<String, dynamic> responce= await ref.read(serviceProvider).createDB(addDatabaseCon.text);
    //                     showCustomToast(fToast,responce['status']=='Success'?true:false,responce['msg']);
    //                     if(responce['status']=='Success'){
    //                       await ref.read(dataServiceProvider).getDataBase();
    //                       var   currentDataBaseList= dataBaseName;
    //                       ref.read(dataServiceProvider).dataBaseName= currentDataBaseList;
    //                       print(currentDataBaseList);
    //                     }
    //                     Navigator.pop(context);
    //                   }
    //                 },
    //                 child: Text('Create'))
    //           ]
    //       );
    //     },
    //     child: CircleAvatar(
    //       //radius: 50,
    //         backgroundColor: blueGrey100,
    //         child: Icon(Icons.add)),
    //   ),
    );
     /*Container(
     // height: MediaQuery.of(context).size.height,width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/welcome_sql.png'))),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12,right: 12,left: 12),
        child: Align(
          alignment: Alignment.bottomRight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: (){
       commonAlertDialog(context: context,content: Column(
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
                 );
                },
                child: CircleAvatar(
                 //radius: 50,
                    backgroundColor: blueGrey100,
                    child: Icon(Icons.update)),
              ),
              InkWell(
                onTap: (){
                 commonAlertDialog(context: context,content: Column(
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
                 );
                },
                child: CircleAvatar(
                 //radius: 50,
                    backgroundColor: blueGrey100,
                    child: Icon(Icons.add)),
              ),
            ],
          ),
        ),
      ),
      );*/
  }
//   Future<String?> _read(String filePath) async {
//     String? texts;
//     try {
//       // final Directory directory = await getApplicationDocumentsDirectory();
//       final File file = File(filePath);
//       texts = await file.readAsString();
//     } catch (e) {
//       print("Couldn't read file");
//     }
//     return texts;
//   }
 }