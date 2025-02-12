import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/custom_textfromfild.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/utility.dart';

class SqlQueryScreeen extends StatefulHookConsumerWidget{
  String?pageName;
 SqlQueryScreeen({super.key,this.pageName});
_SqlQueryScreeenState createState() => _SqlQueryScreeenState();
}
class _SqlQueryScreeenState extends ConsumerState<SqlQueryScreeen>{
  TextEditingController dataController=TextEditingController(/*text: "select* from login_user"*/);
  // bool viewdata=false;
  var sqlQueryresponce;
  List Sqlresponceresultlist=[];
  List<Map> valuelist = [];
  bool isEdit=false;

  final ScrollController controller = ScrollController();
  final ScrollController controller2 = ScrollController();
  @override
  void initState() {
    super.initState();
    if(widget.pageName!=null){
      ref.read(dataServiceProvider).getSqlinsertdata(dbname: ref.read(commonDatabaseName.state).state,tableName:widget.pageName??ref.read(commonDatabaseName.state).state);
      ref.read(dataServiceProvider).getSqlupdatedata(dbname: ref.read(commonDatabaseName.state).state,tableName:widget.pageName??ref.read(commonDatabaseName.state).state);

    }
  }
  @override
  Widget build(BuildContext context) {
    var insertData= ref.watch(dataServiceProvider).sqlInsertData;
    var updateData= ref.read(dataServiceProvider).sqlUpdateData;
    var sqlQueryresponceResult = [];
    if(!Utility.checkEmpty(sqlQueryresponce)){
    if(!Utility.checkEmpty(sqlQueryresponce['result'])){

      sqlQueryresponceResult = sqlQueryresponce!['result'];
      sqlQueryresponceResult.length>0?isEdit=true:isEdit=false;
      Sqlresponceresultlist.clear();

    for (var i in sqlQueryresponce!['result'][0].entries) {
         Sqlresponceresultlist.add(i.key);
       }
   tableBodyres(sqlQueryresponceResult);
    }

    }

    return  ScrollConfiguration(
        behavior:customScrollConfigBeh(context),
      child: SingleChildScrollView(
        controller: ScrollController(),
        child: Container(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              !isEdit?Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
             Container(
               height: MediaQuery.of(context).size.height/2.5,
               padding: EdgeInsets.all(10),
               decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(cBorderRadius),
                   border: Border.all(color: black12 )
               ),
               child: TextFormField(
                 controller: dataController,
                 autofocus: true,
                 decoration: InputDecoration(
                     border: InputBorder.none,
                     focusedBorder: InputBorder.none,
                     enabledBorder: InputBorder.none,
                     errorBorder: InputBorder.none,
                     disabledBorder: InputBorder.none,
                     // border: OutlineInputBorder(),
                     hintText: 'Enter Search Query'),
                 maxLines: null,
                 expands: true,
               ),
             ),
             SizedBox(
                 height: 15
             ),
             Row(
               children: [
                /* widget.pageName==null?SizedBox(): SizedBox(
                   height: 50,
                   width: 100,
                   child: ElevatedButton(

                       onPressed: (){
                         dataController.text="$insertData";
                       }, child: Text("Insert".toUpperCase())),
                 ),
                 widget.pageName==null?SizedBox(): SizedBox(width: 10),
                 widget.pageName==null?SizedBox(): SizedBox(
                   height: 50,
                   width: 100,
                   child: ElevatedButton(
                       onPressed: (){
                         dataController.text="$updateData";
                       }, child: Text("Update".toUpperCase())),
                 ),
                 widget.pageName==null?SizedBox(): SizedBox(width: 10),*/
                 SizedBox(
                   height: 50,
                   width: 100,
                   child: ElevatedButton(

                       onPressed: (){
                         dataController.text="";
                         sqlQueryresponce=null;
                         setState(() {

                         });
                       }, child: Text("Clear")),
                 ),
                 Spacer(),
                 SizedBox(
                   height: 50,
                   width: 100,
                   child: ElevatedButton(

                       onPressed:()async{
                         sqlQueryresponce=null;
                         if(!Utility.checkEmpty(dataController.text)) {
                           var res =await ref.read(dataServiceProvider).getsqlBuilderExquisite(dbname: ref.read(commonDatabaseName.state).state,query: dataController.text);
                           sqlQueryresponce=res;
                           setState(() {

                           });
//print("____________sqlQueryresponce $sqlQueryresponce");
                         }
                       }, child: Text("Go".toUpperCase())),
                 ),
               ],
             ),
           ],):SizedBox(),

              sqlQueryresponce==null?SizedBox(): SizedBox(
                  height: 15
              ),
              sqlQueryresponce==null? SizedBox():Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color:sqlQueryresponce!['status']!="Success"?red50??Colors.red[50]:green50??Colors.green[50],
                      border:Border.all(color: black12),
                  borderRadius: BorderRadius.circular(cBorderRadius),

                    ),
                    //margin: EdgeInsets.all(8),
                    padding: EdgeInsets.all(12),
                    width: MediaQuery.of(context).size.width,
                    //color:sqlQueryresponce!['status']!="sucess"? Colors.redAccent.shade100:Colors.greenAccent.shade100,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("${sqlQueryresponce!['status']}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16)),
                            ElevatedButton(onPressed: (){
                              setState(() {
                                isEdit=false;
                              });
                            }, child: Text("Edit"))
                          ],
                        ),
                         Divider(color:sqlQueryresponce!['status']!="Success"? red:green,thickness: 2),
                        // Text("Static analysis:",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16)),
                        // SizedBox(height: 5),
                        // Text("${sqlQueryresponce!['msg']}"),
                        // SizedBox(height: 20),
                       // Text("SQL Query:",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16)),
                        SizedBox(height: 5),
                        Text("${sqlQueryresponce!['query']}"),



                      ],
                    ),),
                  SizedBox(height: 20),
               Utility.checkEmpty(sqlQueryresponce['result'])?SizedBox():Scrollbar(
                 controller: controller2,
                 thumbVisibility: true,
                 child:  ScrollConfiguration(
                     behavior:customScrollConfigBeh(context),
                   child: SingleChildScrollView(
                     controller: controller2,
                     scrollDirection: Axis.horizontal,
                     child:   ScrollConfiguration(
                       behavior:customScrollConfigBeh(context),
                       child: SingleChildScrollView(
                           controller: controller,
                           child: DataTable(
                            // border:TableBorder(borderRadius: BorderRadius.circular(cBorderRadius) ) ,
                             decoration: BoxDecoration(
                               border:Border.all(color: black12,width: 2),
                               borderRadius: BorderRadius.circular(cBorderRadius),
                             ),
                             horizontalMargin: 20,
                             headingRowColor: MaterialStateProperty.all(Colors.blueGrey[100]),
                             columns: <DataColumn>[
                               DataColumn(label: Text("#")),
                            for ( int j=0 ; j < Sqlresponceresultlist.length; j++)
                             DataColumn(label: Text("${Sqlresponceresultlist[j]}"))
                             //   for ( int j=0 ; j < Sqlresponceresultlist.length; j++)
                             // DataColumn(label: Text("${Sqlresponceresultlist[j]}"))
                             ],
                             rows: List<DataRow>.generate(
                            valuelist.length,
                                   (int index) => DataRow(
                                 color: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                                   // All rows will have the same selected color.
                                   if (states.contains(MaterialState.selected)) {
                                     return Theme.of(context).colorScheme.primary.withOpacity(0.08);
                                   }
                                   // Even rows will have a grey color.
                                   if (index.isEven) {
                                     return Colors.grey.withOpacity(0.3);
                                   }
                                   return null; // Use default value for other states and odd rows.
                                 }),
                                 cells: <DataCell>[
                                   DataCell(Text(" ${index + 1}")),
                                   for (var data in valuelist[index].entries)
                                     DataCell(Text(data.value.toString())),
                                 ],
                               ),
                             ),
                           )),
                     ),
                   ),
                 ),
               ),
                ],
              )



          ],),
        ),
      ),
    );
  }
  void tableBodyres(myresponce) {
    valuelist.clear();
    if (!Utility.checkEmpty(myresponce)) {
      if (!Utility.checkEmpty(myresponce)) {
        for (Map entries in myresponce) {
           valuelist.add(entries);
        }
      }
    }
  }
}
