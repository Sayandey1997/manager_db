import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sql_manager/modules/datamodel/commonObjects.dart';
import 'package:sql_manager/providers_all/common_functionality_providers.dart';
import 'package:sql_manager/util/utility.dart';


bool resetApp = false;
bool isEdits=true;
bool pageRefresh=false;
final commonDatabaseName=StateProvider<String>((ref) => "");
final commonTableName=StateProvider<String>((ref) => "");
final appbarTitle=StateProvider<String>((ref) => "");
final mydatashow=StateProvider<int>((ref) => -1);
final editRowId=StateProvider<int>((ref) => -1);
final screenShow=StateProvider<String>((ref) => "");
final isAllChecked=StateProvider<bool>((ref) => false);
final isQueryEdit=StateProvider<bool>((ref) => false);
final isButtonTap=StateProvider<bool>((ref) => false);

final  editableObj=StateProvider<List<EditableObject>>((ref) => []);

final dataServiceProvider = ChangeNotifierProvider<MyDataProvider>((ref) {
  return MyDataProvider(ref: ref);
});


class MyDataProvider extends ChangeNotifier{
  Ref ref;
  List dataList=[];
  List dataBaseName=[];
  String? sqlInsertData;
  String? sqlUpdateData;

  Map<String,dynamic>? getsqlqueryresponce;
  Map<String,dynamic>? getdeletealertresponce;
  // Map<String,dynamic> getDataRowByTableRes={};
  MyDataProvider({required this.ref});
 Future  getDataBase()async{
   try{

     dataBaseName=await ref.read(serviceProvider).getAllDbList();
    // print(';;;;;;;;;;;;;;;;;  $dataBaseName');
   }catch(e){
     dataBaseName=[];
     // print(e);
     return [];
   }finally{
     notifyListeners();
   }
   
  }
  Future  myTableData(dbname)async{
   try{
     var result=await ref.read(serviceProvider).getTableList(dbname);
     var tblKey = '';
     if (!Utility.checkEmpty(dbname)) {
       tblKey = 'Tables_in_' + dbname ;
     }
     dataList=Utility.objToPluckArray(result, tblKey);

   }catch(e){
     dataList=[];
     // print(e);
     return [];
   }finally{
     notifyListeners();
   }
  }
  Future <String> getSqlinsertdata({String? dbname, String? tableName})async{
    try{
      var sqlInsertresponce =await ref.read(serviceProvider).insertStatmentGenarater(dbname, tableName);
      sqlInsertData=sqlInsertresponce;
      return sqlInsertresponce;
    }catch(e){
      // print("this is Error:$e");
      return sqlInsertData="";
    }finally{
      notifyListeners();
    }

  }
  Future <String> getSqlupdatedata({String? dbname, String? tableName})async{
    try{
      var sqlUpdatetresponce =await ref.read(serviceProvider).updateStatmentGenarater(dbname, tableName);
      sqlUpdateData=sqlUpdatetresponce;
      return sqlUpdatetresponce;
    }catch(e){
      // print("this is Error:$e");
      return sqlUpdateData="";
    }finally{
      notifyListeners();
    }
  }
  Future <Map<String,dynamic>> getsqlBuilderExquisite({String? dbname, String? query})async{
    try{
      var getsqlqueryres =await ref.read(serviceProvider).sqlBuilderExquisite(dbname, query);
      getsqlqueryresponce=getsqlqueryres;
      return getsqlqueryres;
    }catch(e){
      // print("this is Error:$e");
      return {};
    }finally{
      notifyListeners();
    }
  }
  Future <Map<String,dynamic>> getdeletealert({required String dbname, required String tableName})async{
    try{
    Map<String,dynamic> getdeleteres =await ref.read(serviceProvider).getTblForeignKeys(dbname, tableName);
      getdeletealertresponce=getdeleteres;
      return getdeleteres;
    }catch(e){
      // print("this is Error:$e");
      return {};
    }finally{
      notifyListeners();
    }
  }
  Future <Map<String,dynamic>> gettableAddUpdate({required String dbname, required String tableName,required String primaryKey,required String columName,required Map tbObj,required String type, required bool autoIncrement})async{
    try{
    Map<String,dynamic> gettableAddUpdateres =await ref.read(serviceProvider).addUpdateTbl(dbname, tableName, primaryKey, columName,tbObj, type,autoIncrement: autoIncrement);
    // db, tb, tbId, columName, tbObj, type
    // print(':::::::::::::$dbname,  $tableName, $primaryKey, $type, $tbObj');
      return gettableAddUpdateres;
    }catch(e){
      // print("this is Error:$e");

      return {};
    }finally{
      notifyListeners();
    }
  }

}

final rowByTableDataServiceProvider = ChangeNotifierProvider<Rowdataget>((ref) {
  return Rowdataget(ref: ref);
});
class Rowdataget extends ChangeNotifier{
  Ref ref;
  Map<String,dynamic>? getDataRowByTableRes={};
  DataProvider? dbRepo;
  Rowdataget({required this.ref}){
    dbRepo = ref.read(serviceProvider);
  }

  Future  <Map<String,dynamic>?> getDataRowByTable({String?tableName, Map<String,dynamic>?filter,String?dbNAme, required String query,required String fquery })async{
    try{
      var result=await dbRepo!.getRowsByTable(dbNAme, tableName??"", filter??{},query,fquery);
      // print("result--------$filter");
     //  print("result--------$result");
      //if(result['status']=='Success'){
        getDataRowByTableRes=result;

      //}
      return result;
    }catch(e){
      getDataRowByTableRes={};
      // print("error getDataRowByTable ${e}");
      return {};
    }finally{
      notifyListeners();
    }

  }

  Future <Map<String,dynamic>> getsqlBuilderExquisite({String? dbname, String? query})async{
    try{
      var getsqlqueryres =await ref.read(serviceProvider).sqlBuilderExquisite(dbname, query);
      // print("-----------------------------");
      // print("getsqlqueryres $getsqlqueryres");
      //getDataRowByTableRes=getsqlqueryres;
      //notifyListeners();
      return getsqlqueryres;
    }catch(e){
      // print("this is Error:$e");
      return {};
    }finally{
     // notifyListeners();
    }
  }


}