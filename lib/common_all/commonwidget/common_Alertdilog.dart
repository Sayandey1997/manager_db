import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';

commonAlertDialog({required BuildContext context,bool? isScrollable,List<Widget>? actions,Widget? content,Widget? title}){
  return  showDialog(context: context, builder: (context) {
    return Container(
      child: AlertDialog(
        scrollable:isScrollable??true,
        title: title,
        content: Container(
          constraints: BoxConstraints(// minimum width
            maxHeight: MediaQuery.of(context).size.height/3,
            maxWidth: MediaQuery.of(context).size.width/3,
            minWidth:ResponsiveLayout.isMobile(context)?0.0:MediaQuery.of(context).size.width/4,
           // minHeight: ResponsiveLayout.isMobile(context)?0.0:150,
          ),
          child:content ,
        ),
            // ??Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisSize: MainAxisSize.min,
            // children:[
            //  Text('Are you sure to delete the data for ${tableName}?',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
            //   SizedBox(height: 10)
            // ] ),
        actions: actions,
        actionsPadding: EdgeInsets.only(bottom: 18,left: 12,right: 12),

        //     [
        //   ElevatedButton(
        //       onPressed: (){
        //
        //         Navigator.pop(context);
        //       }, child: Text("Cancel"),style: ElevatedButton.styleFrom(backgroundColor: Colors.white,foregroundColor: Colors.black)),
        //   ElevatedButton(onPressed: ()async{
        //
        //     var deleteresponce=await ref.read(serviceProvider).deleteDataByTbleID(db, "${tableName}",idlist);
        //     Map<String,dynamic> cFilter = {"date": picdaterange??"", "id": searchconr.text??"","take":dropdownvalue,"skip": ((currentPage-1) * int.parse(dropdownvalue))};
        //     Map pqrsponce = preaperQuery(tb: tableName??"",filter: cFilter,currentQry: dataController.text);
        //     var query = pqrsponce['qry'];
        //     var queryFilter = pqrsponce['fqry'];
        //     var deleteresponcedata= await ref.read(rowByTableDataServiceProvider).getDataRowByTable(tableName: tableName, filter:cFilter,dbNAme: db,query: "$query",fquery: queryFilter);
        //     if(!Utility.checkEmpty(deleteresponcedata)) tableBodyChange(deleteresponcedata);
        //     Navigator.pop(context);
        //   }, child: Text("Delete")),
        // ],
      ),
    );
  },) ;
     }