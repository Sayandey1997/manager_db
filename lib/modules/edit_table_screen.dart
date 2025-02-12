import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/common_all/commonwidget/common_text.dart';
import 'package:sql_manager/common_all/commonwidget/commonelevatedbutton.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/commonwidgetclass/NoDataFound.dart';
import 'package:sql_manager/common_all/custom_textfromfild.dart';
import 'package:sql_manager/common_all/flutter_tost.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/modules/datamodel/commonObjects.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/utility.dart';

class EditTable extends StatefulHookConsumerWidget {
final String dbName;
  const EditTable( {Key? key, required this.dbName,}) : super(key: key);

  @override
  _EditTableState createState() => _EditTableState();
}

class _EditTableState extends ConsumerState<EditTable> {
  Map<String,dynamic>? tableUpdateRes={};
  List headerList=['Column','Type','Value'];
  final ScrollController controller = ScrollController();
  final ScrollController controller1 = ScrollController();
  final ScrollController controller2 = ScrollController();
  //text editing controller for text field
  DateTime dateTimes=DateTime.now();
  FToast fToast=FToast();
  bool showError=false;
  @override
  Widget build(BuildContext context) {
    fToast.init(context);
    List<EditableObject> editableObjs=ref.watch(editableObj.state).state;
    bool isInsert=ref.read(editRowId.state).state==-2?true:false;
    String? tableName=ref.read(commonTableName.state).state;
    String? databaseName=ref.read(commonDatabaseName.state).state;
//print('showError status:::::::::$showError');
//    for( int i=0;i<editableObjs.length;i++)
//    print("line 43 ${editableObjs[i].extra}");
    return ResponsiveLayout(
        mobileBody:  SafeArea(
          child: Scaffold(
              body: resetApp?RestartApp(): createUpdateView(context, editableObjs, isInsert, databaseName, tableName)
          ),
        ),
      tabletBody:  Scaffold(
          appBar: AppBar(
            leading:  IconButton(onPressed: (){
              ref.read(editRowId.state).state=-1;
            }, icon: Icon(Icons.arrow_back_ios)),
            title: Text(isInsert?'Insert':'Edit'),),
          body: resetApp?RestartApp(): createUpdateView(context, editableObjs, isInsert, databaseName, tableName)
      ),
      desktopBody:  Scaffold(
          appBar: AppBar(
            leading:  IconButton(onPressed: (){
              ref.read(editRowId.state).state=-1;
            }, icon: Icon(Icons.arrow_back_ios)),
            title: Text(isInsert?'Insert':'Edit'),),
          body:resetApp?RestartApp():  createUpdateView(context, editableObjs, isInsert, databaseName, tableName)
      ),
    );
  }

  Container createUpdateView(BuildContext context, List<EditableObject> editableObjs, bool isInsert, String databaseName, String tableName)  {
    // for( int i=0;i<editableObjs.length;i++)
    // print("createUpdateView   ${editableObjs[i].extra}");
    return Container(
   //   padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(showError==true&&!Utility.checkEmpty(tableUpdateRes))Container(
            constraints: BoxConstraints(
                maxHeight: 150),

            decoration: BoxDecoration(
              color:red50,
              border:Border.all(color:black12),
              borderRadius: BorderRadius.circular(cBorderRadius),
            ),
            //margin: EdgeInsets.all(8),
            padding: EdgeInsets.all(12),
            width: MediaQuery.of(context).size.width,
            //color:sqlQueryresponce!['status']!="sucess"? Colors.redAccent.shade100:Colors.greenAccent.shade100,
            child:   ScrollConfiguration(
              behavior:customScrollConfigBeh(context),
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                controller:controller1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Status : ${tableUpdateRes!['status']}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16)),
                    Divider(color:red,thickness: 2),
                    SizedBox(height: 5),
                    Text("${tableUpdateRes!['msg']}"),
                  ],
                ),
              ),
            ),),

          Expanded(
            child: Scrollbar(
              controller: controller,
              child:  ScrollConfiguration(
                behavior:customScrollConfigBeh(context),
                child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    controller: controller2,
                    //padding: EdgeInsets.all(12),
                    child:  ScrollConfiguration(
                      behavior:customScrollConfigBeh(context),
                      child: SingleChildScrollView(
                        physics: AlwaysScrollableScrollPhysics(),
                        controller: controller,
                        child: Container(
                         // width: MediaQuery.of(context).size.width,
                          // decoration: BoxDecoration(border: Border.all()),
                          child:Column(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(vertical: 15,horizontal: 10),
                                color: blueGrey100,
                                child:  ScrollConfiguration(
                                  behavior:customScrollConfigBeh(context),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    controller: controller2,
                                    child: Row(
                                        children: [
                                          SizedBox(
                                              width: 200,
                                              child:commonText(data:headerList[0])),
                                          SizedBox(width: 20),
                                          SizedBox(
                                              width: 100,
                                              child: commonText(data:headerList[1])),
                                          SizedBox(width: 10),
                                          SizedBox(
                                              width: 600,
                                              child:commonText(data:headerList[2])),
                                        ]),
                                  ),
                                ),
                              ),

                              if(isInsert)...[
                                for(int i=0;i<editableObjs.length;i++)
                                editableObjs[i].pKey=='PRI' && editableObjs[i].extra=='auto_increment'?SizedBox():insertUpdateList(i, editableObjs)
                              ],
                            if(!isInsert)...[
                              for(int i=0;i<editableObjs.length;i++)
                              editableObjs[i].pKey=='PRI'?SizedBox():insertUpdateList(i, editableObjs)
                            ],
                            //   isInsert?editableObjs[i].pKey=='PRI' && editableObjs[i].extra=='auto_increment':editableObjs[i].pKey=='PRI'? SizedBox():Container(
                            // color: i.isEven?Colors.grey.withOpacity(0.3):transparent,
                            //   padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                            //   child: Row(
                            //     children: [
                            //       SizedBox(
                            //         width: 200,
                            //           child: commonText(data:editableObjs[i].keys)),
                            //       SizedBox(width: 20),
                            //       SizedBox(
                            //         width: 100,
                            //           child: commonText(data:editableObjs[i].type)),
                            //       SizedBox(width: 10),
                            //       SizedBox(
                            //         width: 600,
                            //         child: Row(
                            //           children: [
                            //             SizedBox(
                            //               width: editableObjs[i].type.toString().contains('int')?150:350,
                            //               child: TextFormField(
                            //                 onTap: editableObjs[i].type.toString().contains('datetime')|| editableObjs[i].type.toString().contains('timestamp')?()async{
                            //                  await picDateTime(editableObjs[i].controler);
                            //                 }:null,
                            //                // readOnly:/*isInsert?false:*/editableObjs[i].type.toString().contains('datetime')|| editableObjs[i].type.toString().contains('timestamp')||editableObjs[i].pKey=='PRI'?true:false,
                            //                 minLines: 1,
                            //                 maxLines: 3,
                            //                // enabled: editableObjs[i].pKey=='PRI'?false:true,
                            //                 decoration: InputDecoration(
                            //                   contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                            //                   filled: true,
                            //                   fillColor: white,
                            //                   focusedBorder: OutlineInputBorder(
                            //                     //borderSide: BorderSide( width: 1.0),
                            //                   ),
                            //                   enabledBorder: OutlineInputBorder(
                            //                    // borderSide: BorderSide( width: 1.0),
                            //                   ),
                            //                 ),
                            //                 controller:editableObjs[i].controler ,
                            //
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       )
                            //   ],),
                            // ),



                              Container(
                                //width: MediaQuery.of(context).size.width,
                               color: blueGrey100,
                                padding: EdgeInsets.symmetric(vertical: 15,horizontal: 5),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width:100,height: 45,
                                        child: CommonElevatedButton(
                                            backgroundColor: green52,
                                            foregroundColor:black,
                                            onPressed:isInsert?
                                                ()async{
                                              String pkey='';
                                              bool autoIncrement=false;
                                          Map<String,String>finalData={};
                                          editableObjs.forEach((element) {
                                            if(element.type=='tinyint(1)'){
                                              element.controler.text=='true'?element.controler.text='1':element.controler.text='0';
                                            }
                                            if(element.controler.text.toLowerCase()=='null'){
                                              element.controler.text='';
                                            }
                                            if(element.type=='datetime'||element.type=='timestamp'){
                                              element.controler.text==''?element.controler.text='0000-00-00 00:00:00':element.controler.text;
                                            }
                                            finalData[element.keys]=element.controler.text;
                                            if(element.pKey=='PRI'){
                                            pkey=element.keys;}
                                            if(element.extra=='auto_increment'){
                                              autoIncrement=true;
                                            }

                                          });
                                       var tableUpdateResponce= await ref.read(dataServiceProvider).gettableAddUpdate(dbname: databaseName, tableName:tableName,columName: pkey ,primaryKey:'', tbObj: finalData, type: 'new',autoIncrement:autoIncrement );
                                          if(!Utility.checkEmpty(tableUpdateResponce['status'])&&tableUpdateResponce['status']=='Success'){
                                          // setState(() {
                                            tableUpdateRes=tableUpdateResponce;
                                            showError=false;
                                          // });
                                            showCustomToast(fToast, true, tableUpdateResponce['msg']);
                                         // await ref.read(dataServiceProvider).myTableData(databaseName);
                                         var res=ref.read(rowByTableDataServiceProvider).getDataRowByTableRes;
                                          ref.read(editRowId.state).state=-1;
                                          //  setState(() {
                                              pageRefresh=true;
                                         //   });

                                          }else{
                                            setState(() {
                                              tableUpdateRes={};
                                              tableUpdateRes=tableUpdateResponce;
                                            //  print(':::::::::::::$tableUpdateRes');
                                              showError=true;
                                            });

                                          }
                                        }:
                                                ()async{
                                          Map<String,String>finalData={};
                                          editableObjs.forEach((element) {
                                        /* if(element.){}*/
                                           if(element.type=='tinyint(1)'){
                                          element.controler.text=='true'?element.controler.text='1':element.controler.text='0';
                                           }

                                           if(element.controler.text.toLowerCase()=='null'){
                                             element.controler.text='';
                                           }
                                           if(element.type=='datetime'||element.type=='timestamp'){
                                             element.controler.text==''?element.controler.text='0000-00-00 00:00:00':element.controler.text;
                                           }
                                           finalData[element.keys]=element.controler.text;
                                          });

                                          EditableObject data=editableObjs.firstWhere((element) => element.pKey=='PRI');
                                          String primaryValue=data.value.toString();
                                       var tableUpdateResponce=  await ref.read(dataServiceProvider).gettableAddUpdate(dbname: databaseName, tableName:tableName, columName: data.keys,primaryKey:primaryValue, tbObj: finalData, type: 'edit',autoIncrement: false);
                                          if(!Utility.checkEmpty(tableUpdateResponce['status'])&&tableUpdateResponce['status']=='Success'){
                                            showCustomToast(fToast, true, tableUpdateResponce['msg']);
                                           // setState(() {
                                              tableUpdateRes=tableUpdateResponce;
                                              showError=false;
                                          //  });
                                            //
                                            var res=ref.read(rowByTableDataServiceProvider).getDataRowByTableRes;
                                            ref.read(editRowId.state).state=-1;
                                            //setState(() {
                                              pageRefresh=true;
                                           // });

                                            // final _userPreferenceService = UserPreferences();
                                            // var query= await _userPreferenceService.getStateQuery();
                                            // var tablename= await _userPreferenceService.getStateTableName();
                                            //  //var query='Select * from ${widget.tableName} LIMIT $dropDownValue OFFSET ${(0 * int.parse(dropDownValue))}';
                                            //  var queryFilter ="";
                                            // var rest=await ref.read(rowByTableDataServiceProvider).getDataRowByTable(tableName:tablename,filter:{"take":dropDownValue, "skip": (0 * int.parse(dropDownValue))},dbNAme:widget.dbName,query: query,fquery: queryFilter);
                                            //  print(rest);

                                          }else{
                                            setState(() {
                                              tableUpdateRes={};
                                              tableUpdateRes=tableUpdateResponce;
                                              showError=true;
                                            });

                                          }
                                        }, child: commonText(data: 'Go',fontSize: 18))),
                                    SizedBox(width: 840),
                                  ],
                                ),
                              ),

                          ])

                        ),
                      ),
                    )),
              ),
            ),
          ),

        ],
      ),

    );
  }

  Container insertUpdateList(int i, List<EditableObject> editableObjs) {
    return Container(
                                color: i.isEven?Colors.grey.withOpacity(0.3):transparent,
                                padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                                child: Row(
                                  children: [
                                    SizedBox(
                                        width: 200,
                                        child: commonText(data:editableObjs[i].keys)),
                                    SizedBox(width: 20),
                                    SizedBox(
                                        width: 100,
                                        child: commonText(data:editableObjs[i].type)),
                                    SizedBox(width: 10),
                                    SizedBox(
                                      width: 600,
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: editableObjs[i].type.toString().contains('int')?150:350,
                                            child: TextFormField(
                                              onTap: editableObjs[i].type.toString().contains('datetime')|| editableObjs[i].type.toString().contains('timestamp')?()async{
                                                await picDateTime(editableObjs[i].controler);
                                              }:null,
                                              // readOnly:/*isInsert?false:*/editableObjs[i].type.toString().contains('datetime')|| editableObjs[i].type.toString().contains('timestamp')||editableObjs[i].pKey=='PRI'?true:false,
                                              minLines: 1,
                                              maxLines: 3,
                                              // enabled: editableObjs[i].pKey=='PRI'?false:true,
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                                                filled: true,
                                                fillColor: white,
                                                focusedBorder: OutlineInputBorder(
                                                  //borderSide: BorderSide( width: 1.0),
                                                ),
                                                enabledBorder: OutlineInputBorder(
                                                  // borderSide: BorderSide( width: 1.0),
                                                ),
                                              ),
                                              controller:editableObjs[i].controler ,

                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],),
                              );
  }

   Future picDateTime(TextEditingController dateController)async{
    DateTime? date=await picDate();
    if(date==null){return;}
    TimeOfDay? time=await picTime();
    if(time==null){return;}
    final dateTime=DateTime(
      date.year,date.month,date.day,time.hour,time.minute
    );
    setState(() => this.dateTimes=dateTime
   );
    // print(dateTime);
    dateController!.text=dateTime.toString();
  }
Future<DateTime?> picDate()=>showDatePicker(context: context, initialDate: dateTimes, firstDate: DateTime(2000), lastDate: DateTime(DateTime.now().year+1));
Future<TimeOfDay?> picTime()=>showTimePicker(context: context, initialTime: TimeOfDay(hour: dateTimes.hour, minute: dateTimes.minute));
}
