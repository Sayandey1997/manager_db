import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/common_all/commonwidget/common_text.dart';
import 'package:sql_manager/common_all/commonwidget/commonelevatedbutton.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/custom_textfromfild.dart';
import 'package:sql_manager/common_all/flutter_tost.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/providers_all/common_functionality_providers.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/shared_prefernces_storedata.dart';
import 'package:sql_manager/util/utility.dart';
final showErrorMegProvider=StateProvider<bool>((ref) => false);
class CreateTable extends HookConsumerWidget {
  TextEditingController dataController=TextEditingController();
  FToast fToast=FToast();
  var myResponce;
   CreateTable({super.key});
  @override
  Widget build(BuildContext context,ref) {
    bool  showErrorMsg= ref.watch(showErrorMegProvider);

   String dbName= ref.read(commonDatabaseName.notifier).state;
   fToast.init(context);
    return ResponsiveLayout(
      mobileBody:SafeArea(
        child: Scaffold(
          body: _createTableBody(context, showErrorMsg, ref, dbName),
        ),
      ),
      tabletBody:createTableWeb(context, showErrorMsg, ref, dbName),
      desktopBody: createTableWeb(context, showErrorMsg, ref, dbName)
    );
  }
  Widget createTableWeb(context, showErrorMsg, ref, dbName) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () async {
                final _userPreferenceService = UserPreferences();
                await _userPreferenceService.saveState(2);
                ref.read(screenShow.state).state = "";
              },
              icon: Icon(Icons.arrow_back_ios)),
          title: Text("Create Tables"),
        ),
        body:
        /*Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(children: [
            customTextFromFild(hinttext: 'Table Name',controller: dataController),
            SizedBox(height:5),
            SizedBox(
              width: double.infinity,
                height: 45,
                child: commonElevatedButtonIcon(onPressed: (){},child:Text('Columns') ,icon:Icon(Icons.add) ,)),
            SizedBox(height:5),
            SizedBox(
              width: double.infinity,

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('ID'),Text('int')
                        ],),
                    Row(
                      children: [
                        Icon(Icons.key),
                        Text('AI')
                      ],
                    ),
                  ],),
                  Divider()
                ],)),
          ],),
        ),
          bottomNavigationBar:Container(
            height: 69,
            padding: const EdgeInsets.all(12.0),
            child: CommonElevatedButton(onPressed: (){}, child: Text('Create Table')),
          ) ,*/
       _createTableBody(context,showErrorMsg,ref,dbName)
      ),
    );
  }

  ScrollConfiguration _createTableBody(BuildContext context, bool showErrorMsg, WidgetRef ref, String dbName) {
    return ScrollConfiguration(
        behavior: customScrollConfigBeh(context),
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                showErrorMsg==true &&myResponce!=null? Container(
                  margin: EdgeInsets.only(bottom: 10),
                  constraints: BoxConstraints(maxHeight: 180),
                  decoration: BoxDecoration(
                    color: red50,
                    border: Border.all(color: black12),
                    borderRadius: BorderRadius.circular(cBorderRadius),
                  ),
                  padding: EdgeInsets.all(12),
                  // height: 180,
                  child: ScrollConfiguration(
                    behavior: customScrollConfigBeh(context),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                        Text("${myResponce['status']}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        Divider(color: red),
                        Text("${myResponce['msg']}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                      ],),
                    ),
                  ),
                ):SizedBox(),
                _queryTextField(dataController),
                SizedBox(height: 10),
                SizedBox(
                    width:100,height: 45,
                    child: CommonElevatedButton(
                        backgroundColor: green52,
                        foregroundColor:black,
                        onPressed:()async{
                          myResponce=null;
                           myResponce=await ref.read(serviceProvider).createTableOld(dbName, dataController.text);
                        if(!Utility.checkEmpty(myResponce)){
                          if(myResponce['status']=='Success'){
                           // print("myResponce::::::::============$myResponce");
                            ref.read(showErrorMegProvider.notifier).state= false;
                          showCustomToast(fToast,true, myResponce['msg']);
                            if(dataController.text.contains('DROP DATABASE')){
                              ref.read(mydatashow.state).state = -1;
                              ref.read(commonDatabaseName.state).state = "";
                            }else {
                              final _userPreferenceService = UserPreferences();
                              await _userPreferenceService.saveState(2);
                              ref
                                  .read(screenShow.state)
                                  .state = "";
                              ref.read(dataServiceProvider).myTableData(dbName);
                            }
                          }else{
                            ref.read(showErrorMegProvider.notifier).state= false;
                            ref.read(showErrorMegProvider.notifier).state= true;
                          }
                        }
                           }, child: commonText(data: 'Go',fontSize: 18))
                         ),
              ],),
          ),
        ),
      );
  }



  Widget _queryTextField(dataController) {
    return Container(
      height:/*ResponsiveLayout.isMobile(context)?100: */180,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(cBorderRadius),
          border: Border.all(color: black12)),
      child: TextFormField(
        controller: dataController,
        autofocus: true,
        decoration: InputDecoration(
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            hintText: 'Enter create table query'),
        maxLines: null,
        expands: true,
      ),
    );
  }

  Widget _goButton(ref) {
    return  SizedBox(
        width:100,height: 45,
        child: CommonElevatedButton(
            backgroundColor: green52,
            foregroundColor:black,
            onPressed:()async{
             // ref.read(serviceProvider).;
            }, child: commonText(data: 'Go',fontSize: 18)));
  }

}
