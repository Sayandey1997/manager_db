import 'dart:math';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mysql_client/mysql_client.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/globals.dart';
import 'package:sql_manager/util/utility.dart';
import 'dart:convert';

import 'cryptojs_aes_encryption_helper.dart';
Map<String, dynamic> cloum_config_response = {
  "database_name": "test",
  "table_name":"test",
  "columns": [
    {
      "name": "id",
      "datatype": "INT",
      "datatype_length": "",
      "default_value": "None",
      "custom_default_value": "",
      "attribute":"None",
      "index":"PRIMARY",
      "null_check": false,
      "auto_increment": true
    },
    {
      "name": "name",
      "datatype": "VARCHAR",
      "datatype_length": "10",
      "default_value": "None",
      "custom_default_value": "",
      "attribute":"None",
      "index":"None",
      "null_check": false,
      "auto_increment": false
    },
    {
      "name": "age",
      "datatype": "INT",
      "datatype_length": "",
      "default_value": "NULL",
      "custom_default_value": "",
      "attribute":"None",
      "index":"None",
      "null_check": false,
      "auto_increment": false
    },
    {
      "name": "number",
      "datatype": "VARCHAR",
      "datatype_length": "10",
      "default_value": "By definition",
      "custom_default_value": "0000000000",
      "attribute":"None",
      "index":"None",
      "null_check": false,
      "auto_increment": false
    }
  ]
};
Map<String, dynamic> dbcons = {};
final serviceProvider = Provider<DataProvider>((ref) {
  return DataProvider(ref: ref);
});
class DataProvider{
  Ref ref;
  DataProvider({required this.ref});

  MySQLConnection? _conn;
  String connectionErrorMsg="";

  Future<MySQLConnection?> getConnection() async {
    if (_conn != null) {
      await isConnect();
      return _conn;
    } else {
      try {
        var conn = await MySQLConnection.createConnection(
          host: Utility.host,
          port: 3306,
          userName: Utility.userId,
          password: Utility.password,
          databaseName: 'dineorder_local', // optional,
        );
        // var conn = await MySQLConnection.createConnection(
        //     host: 'redoq-prod-db-replica-new.cs0kxsrqdtm7.ap-south-1.rds.amazonaws.com',
        //     port: 3306,
        //     userName: 'root',
        //     password: 'Qb+V4Yy<',
        //     databaseName: 'redoq_dineorder_local' // optional,
        //   //databaseName: 'redoq_dineorder_uk' // optional,
        // );
        _conn = conn;
        await isConnect();
      } catch (e) {
        connectionErrorMsg=e.toString();
        _conn=null;
        print('database connection error ${e}');
      }

      return _conn;
    }
  }
  Future<void>isConnect()async{
    try{
      if(!_conn!.connected){
        // print(_conn!.connect());
        // print(_conn);
        // print("not connected......");
        await _conn!.connect();
        //print("connected......");
      }
      // else{
      //   print("connected......");
      // }
    } catch (e){
      _conn=null;
      connectionErrorMsg=e.toString();
      // getConnection();
      //print('connection line 63 ${e}');
    }

  }
  List<Map<String, dynamic>> getConvertedData(IResultSet result) {
    List<Map<String, dynamic>> returnData = [];
    if (!Utility.checkEmpty(result.rows)) {
      for (var res in result.rows) {
        returnData.add(res.typedAssoc());
      }
    }
    return returnData;
  }
  Future<Map<String, dynamic>> Login (String hostName, String userName, String password) async {
    Map<String, dynamic> res = {};
    String host = '';

    try {
      host = hostName;
      if (hostName.toLowerCase() == 'localhost') {
        host = '127.0.0.1';
      }
      //print('$host,$userName,$password');
      var conn = await MySQLConnection.createConnection(
        // host: '127.0.0.1',
        // port: 3306,
        // userName: 'root',
        // password: 'hEIst!((&ReDoQ',
        // databaseName: 'mysql', // optional,

        host: host,
        port: 3306,
        userName: userName,
        password: password,
        // databaseName: 'mysql', // optional,
      );
      await conn.connect();
      //print(conn.connected);
      if (conn.connected) {
        Utility.host=host;
        Utility.userId=userName;
        Utility.password=password;
        dbcons['mysql'] = conn;
        res['status'] = 'success';
        res['msg'] = 'Login Success !';
      } else {
        res['status'] = 'error';
        res['msg'] = 'Login Failed !';
      }
    } catch (e) {
      //print(e);
      res['status'] = 'error';
      res['msg'] ='Login Failed !';
    }
    return res;
  }
  Future<List<Map<String, dynamic>>> databasequery(String query, List param) async {
    try {
      var dbcon =  await getConnection();
      var stmt = await dbcon!.prepare(query);

      var res = await stmt.execute(param);
      await stmt.deallocate();
      //print(res.affectedRows);
      var result = getConvertedData(res);
      return result;
    } catch (e) {
      print ('databasequery $e');
      return [];
    }
  }
  Future<List<Map<String, dynamic>>> getTableList(db) async {
    var query = "SHOW TABLES;";
    var result = await databasequeryNew(db, query, []);
    // print(result);
    return result;
  }
  Future<Map<String, dynamic>> getRowsByTable (db, String tb, Map filter, String qry, String fqry) async {
    Map<String, dynamic> result = {};
    //print(tb);
    var query = "`";
    // var q1 = "SELECT * FROM `${tb}`";
    var q1 = qry;
    var qFilter = "";
    // var countQ = "";
    var countQ = fqry;
    // print(query);
    List param = [];
    List countParam = [];
    // var limit = 25 ;
    // var skip = 0;
    var dbcon =  await getConnectionNew(db);
    try {
      /*if(!Utility.checkEmpty(filter)) {
        var primary_id = tb + '_Id';
        // print(filter);
        if(!Utility.checkEmpty(filter['id']) && !Utility.checkEmpty(filter['date']) && !Utility.checkEmpty(filter['date']['fromdate'])) {
          qFilter = " WHERE created_at > ? AND created_at < ? AND ${primary_id} = ?";
          param.add(filter['date']['fromdate']);
          param.add(filter['date']['todate']);
          param.add(filter['id']);

          countParam.add(filter['date']['fromdate']);
          countParam.add(filter['date']['todate']);
          countParam.add(filter['id']);
        }

        else if(!Utility.checkEmpty(filter['id'])) {
          qFilter = qFilter + ' WHERE ${primary_id} = ?';
          param.add(filter['id']);
          countParam.add(filter['id']);
        }

        else if(!Utility.checkEmpty(filter['date']) && !Utility.checkEmpty(filter['date']['fromdate'])) {
          qFilter = qFilter + " WHERE created_at > ? AND created_at < ?";
          param.add(filter['date']['fromdate']);
          param.add(filter['date']['todate']);

          countParam.add(filter['date']['fromdate']);
          countParam.add(filter['date']['todate']);
        }
        countQ = qFilter;

        if(!Utility.checkEmpty(filter['take'])) {
          limit = Utility.checkInt(filter['take']);
        }

        qFilter = qFilter + ' LIMIT ?';
        param.add(limit);

        if(!Utility.checkEmpty(filter['skip'])) {
          skip = Utility.checkInt(filter['skip']);
        }
        qFilter = qFilter + ' offset ?';
        param.add(skip);
      }*/
      query = q1 + qFilter;
      // print(filter);
      //
      //print('::::::::::$query');
      // print(param);
      result['query'] = query;
      var stmt = await dbcon!.prepare(query);
      var res = await stmt.execute(param);
      await stmt.deallocate();
      List<Map<String, dynamic>> data = getConvertedData(res);
      // result['data']= await databasequeryNew(db, query, param);
      // query = query.toLowerCase();
      if (query.toLowerCase().contains('show databases') && !Utility.checkEmpty(data)) {
        var dflutDB = ['information_schema','mysql', 'performance_schema', 'sys', 'phpmyadmin'];
        for(var i in dflutDB) {
          var dbName = i;
          data.removeWhere((item) => item["Database"] == dbName );
        }
      }
      
      var tbName = '';
      if (query.toLowerCase().contains('from')) {

        // var splitted = query.toLowerCase().split('from');
        var splitted = query.split('from');
        // splitted = query.split('From');
        // print(splitted); // [Hello, world!];
        // print(splitted[1]);
        if (!Utility.checkEmpty(splitted)) {
          var splitObj = splitted[1];
          if (!Utility.checkEmpty(splitObj)) {
            var tbSplit = splitObj.split(' ');
            tbName = tbSplit[1];
          }
        }
      }

      List phEmailTb = ['login_user', 'pos_directory', 'store', 'pos_basket'];
      var dbEnsriptClums = {"store": ['store_Telephone','store_Email','store_Smtp_Email_Address', 'store_Email2', 'store_Email_Confirmation'], "login_user":['login_user_Email','login_user_Telephone'], "pos_directory": ['pos_directory_customers_Telephone','pos_directory_customers_Email'], "pos_basket": ['pos_basket_Customer_Telephone','pos_basket_Customer_Email']};
      if(!Utility.checkEmpty(data) && phEmailTb.contains(tbName)) {
          for(var e in data) {
            if(!Utility.checkEmpty(dbEnsriptClums[tbName])) {
              var clums = dbEnsriptClums[tbName];
              for(var clum in clums!){
                  if(!Utility.checkEmpty(e[clum])){
                    e[clum] =  encryptAESCryptoJS(e[clum], getRandString(5));
                    // e[clum] =  base64.encode(utf8.encode(e[clum]));

                  }
                  clum = clum.toLowerCase();
                  if(!Utility.checkEmpty(e[clum])){
                    // e[clum] =  base64.encode(utf8.encode(e[clum]));
                    e[clum] =  encryptAESCryptoJS(e[clum], getRandString(5));
                  }
              }
            }
          }
      }
      result['data'] = data ;
      result['tbName'] = tbName;
      if(Utility.checkEmpty(tbName)) {
        result['tbName'] = tb;
      }
      var count = 0;
      if (!Utility.checkEmpty(tbName)) {
        query = 'SELECT count(*) as total from `${tbName}`' + countQ;
        // print(query);
        // print(countParam);
        var counrResp = await databasequeryNew(db, query, countParam);
        if (!Utility.checkEmpty(counrResp)) {
          count = counrResp[0]['total'];
        }
        // print(result['count']);
        query = 'DESCRIBE ${tbName}';
        var tbDtls = await databasequeryNew(db, query, []);
       //  print('%%%%&&&&&$tbDtls');
        result['schema'] = tbDtls;
        result['keys'] = Utility.objToPluckArray(tbDtls, 'Field');
      }
      result['count'] = count;
      result['status'] = 'Success';

      // print(":::::::::::::::++++++++++++$result");
    } catch (e) {
      result['status'] = 'Error';
      result['msg'] = e;
      result['query'] = query;
    }
    return result;
  }

  Future<Map<String, dynamic>> deleteDataByTbleID (db, String tb, String coumnName, List ids, List tableChailDelete , {String? qry} ) async {
    Map<String, dynamic> result = {};
// print('db name::::::::$db $tb $coumnName $ids');
    var dbcon = await getConnectionNew(db);
    String query = '';
    var filter =  '';

    if (tb.toString().toLowerCase() == 'databases') {
      // DROP DATABASE
    }
    else if (tb.toString().toLowerCase() == 'tables') {
      //print('delete tables called');
      // query = 'DROP TABLE ${ids[0]}';
      query = 'select * from ${ids[0]}';
      try{
        var stmt = await dbcon!.prepare(query);
        await stmt.execute([]);
        await stmt.deallocate();
        result = {
          'msg':"Successfully deleted",
          'status': "success"
        };
      } catch (e){
        //print('drop table error ${e}');
        result = {
          'msg':"Unable to delete!",
          'status': "error",
        };
      }
    }
    else {
      var key = coumnName;
      // var key = tb + '_Id';
      // print(ids[0]);
      // print(ids.length);
      var questionMark = "?";
      // print('delete pass query ${qry}');
      if (Utility.checkEmpty(ids) && !Utility.checkEmpty(qry) ) {

        if (qry!.toLowerCase().contains('limit')){
          var splitted = qry.toLowerCase().split('limit');
          // print('splite line 256 ${splitted}');
          query = splitted[0];
          //  print(query);
        } else {
          query = qry;
        }
        // var tb = '';
        // print(query.toLowerCase().contains('from'));
        if (query.toLowerCase().contains('from')) {
          var splitted = query.toLowerCase().split('from');
          //print('splitted ${splitted}');
          filter = splitted[1];
          var fsplit = filter.split(' ');
          // print(fsplit);
          fsplit.removeRange(0, 2);
          // print(fsplit);
          // print(tb.trim());
          fsplit.add("`${tb}`");
          // print(fsplit);

          if(!Utility.checkEmpty(fsplit)) {
            filter = fsplit.join(' ');
          } else {
            filter = '';
          }
          // tb = fsplit[1];
        }
        if(!Utility.checkEmpty(key)){
          query = 'select ${key} from ${filter}';
          // print('query with prime ${query}');
          var idsObj = await databasequeryNew(db, query, []);
          if(!Utility.checkEmpty(idsObj)) {
            ids = Utility.objToPluckArray(idsObj, '${key}');
          }
          //print(ids);
          // for (var i = 0; i < (ids.length - 1); i++) {
          //   if (ids.length > 1) {
          //     questionMark = "${questionMark},?";
          //   }
          // }
        }

        // for (var i = 0; i < (ids.length - 1); i++) {
        //   if (ids.length > 1) {
        //     questionMark = "${questionMark},?";
        //   }
        // }

      }
      if (!Utility.checkEmpty(ids)) {
        for (var i = 0; i < (ids.length - 1); i++) {
          if (ids.length > 1) {
            questionMark = "${questionMark},?";
          }
        }
        // print(questionMark);
      }
    print("MyLIst:$tableChailDelete");
      if ((tb == 'pos_basket' || basketTblNmChain.toString().contains(tb)) && !Utility.checkEmpty(tableChailDelete)) {
        // for (var i in basketTblNmChain) {
        print("MyLIst: tableChailDelete not null  true");
        for (var i in tableChailDelete) {
          print(i);
          query = "DELETE FROM `${i}` WHERE pos_basket_Id IN (${questionMark}) ";
          // print(query);
          await databasequeryNew(db, query, ids);
        }
      }

      query = "DELETE FROM `${tb}` WHERE ${key} IN (${questionMark}) ";
      if(Utility.checkEmpty(key)) {
        query = "DELETE FROM${filter}";
      }
      // print('delete ${key} ${query} ${ids}');
      // // var query = "DELETE FROM `${tb}` WHERE ${key} = '21421' ";
      // print(query);
      // print(ids);
      try{
        if(Utility.checkEmpty(key)) {
          await dbcon!.execute('SET SQL_SAFE_UPDATES = 0;');
          await dbcon!.execute(query);
          await dbcon!.execute('SET SQL_SAFE_UPDATES = 1;');
        } else {
          var stmt = await dbcon!.prepare(query);
          await stmt.execute(ids);
          await stmt.deallocate();
        }

        result = {
          'msg':"Successfully deleted",
          'status': "success"
        };
      } catch (e){
        result = {
          'msg':"Unable to delete!",
          'status': "error",
        };
      }
    }

    // print(query);
    // var result = await databasequery(query, ids);
    // result = {
    //   'msg':"Successfully deleted",
    //   'status': "success"
    // };
    print(result);
    return result;
  }


  Future<List<Map<String, dynamic>>> getDbList() async {
    var query = "SHOW DATABASES;";
    print(query);
    var result = await databasequeryNew('mysql',query, []);
    // print(result);
    return result;
  }

  Future<MySQLConnection?> dbconn(db) async {
    var conn = await MySQLConnection.createConnection(
      host: Utility.host,
      port: 3306,
      userName: Utility.userId,
      password: Utility.password,
      databaseName: db,
    );
    await conn.connect();
    // print('db name ${db} ${conn.connected}');
    return conn;
  }

  Future<List> getAllDbList() async {
    // await createTable(cloum_config_response);
    List<Map<String,dynamic>>allDb = await getDbList();
    var show_dbs = [];
    var dflutDB = ['information_schema','mysql', 'performance_schema', 'sys', 'phpmyadmin'];
    var dbList = Utility.objToPluckArray(allDb, 'Database');

    var set1 = Set.from(dbList);
    var set2 = Set.from(dflutDB);
    // print(List.from(set1.difference(set2)));
    show_dbs = List.from(set1.difference(set2));

    if (!Utility.checkEmpty(show_dbs)) {
      for (var element in show_dbs) {
        // print('element ${element}');
        // print(Utility.checkEmpty(dbcons[element]));
        if(Utility.checkEmpty(dbcons[element]) || !dbcons[element].connected) {
          dbcons[element] = await dbconn(element);

          // print('in db show function ${dbcons[element].connected}');
        } else {
          print('elec db connection');
        }
      }
    }

    // print('dineorder_local db connection status ${dbcons['dineorder_local'].connected}');
    // print('address_uk db connection status ${dbcons['address_uk'].connected}');

    return show_dbs;
  }

  Future<MySQLConnection?> getConnectionNew(db) async {
    if (!Utility.checkEmpty(dbcons[db]) || !dbcons[db].connected) {
      await isConnectNew(db);
      return dbcons[db];
    } else {
      // var conn = await MySQLConnection.createConnection(
      //   host: Utility.host,
      //   port: 3306,
      //   userName: Utility.userId,
      //   password: Utility.password,
      //   databaseName: db, // optional,
      // );
      var conn = await dbconn(db);
      dbcons[db] = conn;
      await isConnectNew(db);
      return dbcons[db];
    }
  }

  Future<void>isConnectNew(db)async{
    try{
      if(!dbcons[db]!.connected){
        // print(_conn!.connect());
        // print(_conn);
        // print("not connected......");
        await dbcons[db]!.connect();
        // print("connected......");
      }
      // else{
      //   print("connected......");
      // }
    } catch (e){
      dbcons[db] = null;
      // getConnection();
      print('connection line 388  ${e}');
    }

  }

  Future<List> getAllDbTables(db) async {
    List<Map<String,dynamic>>allTbls = await getTableList(db);
    var show_tables = [];
    var dflutTb = ['information_schema','mysql', 'performance_schema', 'sys'];
    var tbList = Utility.objToPluckArray(allTbls, 'Database');

    var set1 = Set.from(tbList);
    var set2 = Set.from(dflutTb);
    // print(List.from(set1.difference(set2)));
    show_tables = List.from(set1.difference(set2));
    return show_tables;
  }

  Future<List<Map<String, dynamic>>> databasequeryNew(db, String query, List param) async {
    // var stmt ;
    resetApp = false;
    try {
      var dbcon =  await getConnectionNew(db);
      var stmt = await dbcon!.prepare(query);

      var res = await stmt.execute(param);
      await stmt.deallocate();
      var result = getConvertedData(res);
      return result;
    } catch (e) {
      resetApp = true;
    print ('databasequeryNew $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> dbDetails(db, tb) async {
    var query = "describe `${tb}`;";
    // print(query);
    var result = await databasequeryNew(db, query, []);
    // print(result);
    return result;
  }

  Future<String> insertStatmentGenarater(db, tb) async {
    var dbDts = await dbDetails(db, tb);
    var culms = [];
    var value = [];
    var c = 0;
    if (!Utility.checkEmpty(dbDts)) {
      for (var e in dbDts) {
        c = c+1;
        culms.add("`${e['Field']}`");
        value.add('[value-${c}]');
        // culms = culms + '`${e}`';
        // value = value + '[value-${c}]'
      }
    }
    // print(culms);
    var clmQ = culms.join(',');
    var vluQ = value.join(',');
    var result = "INSERT INTO `${tb}`($clmQ) VALUES(${vluQ})";

    // var query = "describe pos_basket;";
    // // print(query);
    // var result = await databasequery(query, []);
    // print(result);
    return result;
  }

  Future<String> updateStatmentGenarater(db, tb) async {
    var dbDts = await dbDetails(db, tb);
    // var culms = [];
    // var value = [];
    var qryPrams = [];
    var c = 0;
    if (!Utility.checkEmpty(dbDts)) {
      for (var e in dbDts) {
        c = c+1;
        qryPrams.add("`${e['Field']}` = [value-${c}]");
      }
    }
    // print(culms);
    var qry = qryPrams.join(',');

    var result = "UPDATE `${tb}` SET ${qry} WHERE 1";

    // var query = "describe pos_basket;";
    // // print(query);
    // var result = await databasequery(query, []);
    // print(result);
    return result;
  }

  Future<Map<String, dynamic>> sqlBuilderExquisite(db, query) async {
    Map<String, dynamic> responce = {};
    // print('sqlBuilderExquisite ${db} ${query}');
    if(Utility.checkEmpty(db)) {
      responce['status'] = 'error';
      responce['msg'] = 'No Databases selected';
      responce['query'] = query;
    }
    // if(Utility.checkEmpty(query)) {
    //   responce['status'] = 'error';
    //   responce['msg'] = 'Query was empty';
    //   responce['query'] = query;
    // }
    try {
      var dbcon =  await getConnectionNew(db);

      if(query.contains('select')) {
        if(!query.contains('limit')) {
          query = query + ' limit 25';
        }
      }
      // print("''''''$query");
      var res = await dbcon!.execute(query);
      // await stmt.deallocate();
      var result = getConvertedData(res);
      var count = 0;
      if(!Utility.checkEmpty(result)) {
        count = result.length;
      }
      // print("result length ${result.length}");
      responce['status'] = 'Success';
      responce['msg'] = 'Success';
      responce['query'] = query;
      responce['result'] = result;
      responce['data'] = result;
      responce['count'] = count;
    } catch (e) {
      responce['status'] = 'Error';
      responce['msg'] = e;
      responce['query'] = query;
      responce['result'] = [];
    }

    return responce;
  }


  Future<Map<String, dynamic>> getTblForeignKeys(db, tb) async {
    Map<String, dynamic> responce = {};
    try {
      var priCulm = tb + '_Id';
      var query = "SELECT DISTINCT TABLE_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE COLUMN_NAME IN ('${priCulm}') AND TABLE_SCHEMA = ? AND COLUMN_KEY NOT IN('PRI')";
      var result = await databasequeryNew(db, query, [db]);

      // print(query);
      // print(result);

      responce['status'] = 'Success';
      responce['status'] = 'Are you sure you want to delete ?';
      responce['data'] = result;
    } catch (e) {
      // responce['msg'] = e;
      // responce['query'] = query;
    }

    return responce;
  }

  Future<Map<String, dynamic>> addUpdateTbl(db, tb, tbId, columName, tbObj, type,{required bool autoIncrement}) async {
    print(':::::::::::::$db,  $tb, $tbId,$columName ,$type, $tbObj , $autoIncrement');

    Map<String, dynamic> responce = {};
    var dbcon = await getConnectionNew(db);
    if(type =='edit' && Utility.checkEmpty(tbId)) {
      responce['status'] = 'error';
      responce['msg'] = 'Edit id not found';
      return responce;
    }
    try{
      // var key = tb + '_Id';
      var key = columName;
      if (type.toString().toLowerCase() == 'new') {
        print(tbObj);
        print(key);
      //  insert query
        if(!Utility.checkEmpty(autoIncrement) || autoIncrement) {
          tbObj.remove(key);
        }
          print(tbObj);
          var insertRsp = await insertSingle(db, tb, tbObj);
          if (insertRsp['status'] == 'success') {
            responce['status'] = 'Success';
            responce['msg'] = 'Data inserted to table ';
            responce['insertId'] = insertRsp['insertId'];
          } else {
            responce['status'] = 'error';
            responce['msg'] = insertRsp['msg'];
          }

      } else if (type.toString().toLowerCase() == 'edit') {
        // update query
        var qry = getUpdateQueryAndData(tbObj, tb);
        var stmt = await dbcon!.prepare(qry['query'] + " WHERE ${key} =? ;");

        var result = await stmt.execute(qry['data'] + [tbId]);
        await stmt.deallocate();
        print('update data info result ${result}');
        responce['status'] = 'Success';
        responce['msg'] = 'Data updated successfully  ';
      }
    }
    catch(e) {
      print(e);
      responce['status'] = 'error';
      responce['msg'] = e;
    }
    return responce;
  }

  Future<Map<String, dynamic>> insertSingle(db, table, params) async {
    Map<String, dynamic> result = {};
    try {
      var dbcon = await getConnectionNew(db);
      Map<String, dynamic> obj = getQueryAndData(params, table);
      //  //print(obj["query"]);
      //  //print(obj["data"]);
      // content = await dbcon!.query(obj["query"], obj["data"]);
      // // print('Inserted row id=${result["pos_basket_Unique_Id"]}');
      // // //await dbcon.close();
      // if (!Utility.checkEmpty(content)) {
      //   content = content.insertId;
      // }
      // return content;
      // print('query data...  ${obj}');
      var stmt = await dbcon!.prepare(obj["query"]);
      var res = await stmt.execute(obj["data"]);
      await stmt.deallocate();
      var insertID;
      // print('query data...  ${obj}');
      // print(res.affectedRows);
      // print(res.lastInsertID);
      //
      // print('query file 83.... ${res.lastInsertID}');

      if (!Utility.checkEmpty(res)) {
        insertID = res.lastInsertID;
      }
      result['status'] = 'success';
      result['msg'] = '';
      result['insertID'] = insertID;
      return result;
    }
    catch(e) {
      result['status'] = 'error';
      result['msg'] = e;
      return result;
    }
  }

  Map<String, dynamic> getQueryAndData(
      Map<String, dynamic> map, String tableName) {
    List<String> mapKeys = [];
    List<String> mapQuestion = [];
    List<dynamic> dataList = [];
    Map<String, dynamic> mapFinal = {};
    map.keys.forEach((key) {
      mapKeys.add(key);
      mapQuestion.add('?');
      dataList.add(map[key]);
      //print(key);
    });

    String queryComma = mapKeys.join(',');
    String questionComma = mapQuestion.join(',');
    String query =
        'insert into $tableName ($queryComma) values ($questionComma)';
    mapFinal['query'] = query;
    mapFinal['data'] = dataList;
    return mapFinal;
  }

  Map<String, dynamic> getUpdateQueryAndData(
      Map<String, dynamic> map, String tableName) {
    // print(map);
    List<String> mapKeys = [];
    // List<String> mapQuestion = [];
    List<dynamic> dataList = [];
    Map<String, dynamic> mapFinal = {};
    map.keys.forEach((key) {
      mapKeys.add('$key = ?');
      // mapQuestion.add('?');
      dataList.add(map[key]);
      //print(key);
    });

    String queryComma = mapKeys.join(',');
    // String questionComma = mapQuestion.join(',');
    String query = 'update $tableName set $queryComma ';
    mapFinal['query'] = query;
    mapFinal['data'] = dataList;
    return mapFinal;
  }

  String getRandString(int len) {
    var random = Random.secure();
    var values = List<int>.generate(len, (i) =>  random.nextInt(255));
    return base64UrlEncode(values);
  }

  Future<Map<String, dynamic>> createDB(db) async {
    var query = "CREATE DATABASE IF NOT EXISTS $db;";
    Map<String, dynamic> result = {};

    try {
      var dbcon =  await getConnectionNew('mysql');
      // print(dbcon!.connected);
      // var stmt = await dbcon!.prepare(query);
      ///
      var res = await dbcon!.execute(query);
      print(res.affectedRows);
      print(res.rows);
      if(!Utility.checkEmpty(res.affectedRows)) {
        result ['status'] = 'Success';
        result['msg'] = 'Database Created';

      }
    } catch(e) {
      print('createDB error $e');
      result ['status'] = 'error';
      result['msg'] = e;
    }
    //
    // // print(res.affectedRows);
    // // await stmt.deallocate();

    // var result = await databasequeryNew(db, query, []);
    print(result);
    return result;
  }
  //
  // Map<String, dynamic> cloum_config_response = {
  //   "database_name": "test",
  //   "table_name":"test",
  //   "columns": [
  //     {
  //       "name": "id",
  //       "datatype": "",
  //       "length": "",
  //       "default_value": "",
  //       "attribute":"",
  //       "index":"",
  //       "null": true,
  //       "auto_increment": true
  //     }
  //   ]
  // };

  Future<Map<String, dynamic>> createTable(db, cloum_config_response) async {
    Map<String, dynamic> responce = {};
    try{
      var query = '';
      var dbName = cloum_config_response['database_name'];
      var tblNmae = cloum_config_response['table_name'];
      query = 'CREATE TABLE `' + dbName + '`.`' + tblNmae + '` (';
      var columsConfig = cloum_config_response['columns'];
      var columnQury = '';
      var indexQuery = '';
      print('columsConfig index ${columsConfig.length}');
      if (!Utility.checkEmpty(columsConfig)) {
        for (var i in columsConfig) {
          var column = i;
          // print('column ${column}');
          columnQury = columnQury + '`' + column['name'] + '` ' + column['datatype'] ;
          if(!Utility.checkEmpty(column['datatype_length']) && column['datatype_length'] != 'None') {
            columnQury = columnQury + '(' + column['datatype_length'] + ')' ;
          }
          if(!Utility.checkEmpty(column['attribute']) && column['attribute'] != 'None') {
            columnQury = columnQury + ' ' + column['attribute'];
          }

          if(!Utility.checkEmpty(column['null_check'])) {
            columnQury = columnQury + ' NULL';
          } else {
            columnQury = columnQury + ' NOT NULL';
          }
          if(!Utility.checkEmpty(column['auto_increment'])) {
            if(column['auto_increment']) {
              columnQury = columnQury + ' AUTO_INCREMENT';
            }
          }

          columnQury  =  columnQury + ' ,';

          if(!Utility.checkEmpty(column['index']) && column['index'] != 'None') {
            if(column['index'] == 'PRIMARY') {
              indexQuery = ' PRIMARY KEY (`' + column['name'] + '`)';
            }
            else {
              indexQuery = column['index'] + ' (`' + column['name'] + '`)';
            }
          }
        }
      }

      query = query + columnQury + indexQuery + ')';
      print(query);

      // await databasequeryNew(db, query, []);

      responce['query'] = query;
    }catch(e) {
      print(e);
      responce['status'] = 'error';
      responce['msg'] = e;
    }
    return responce;
  }

  Future<Map<String, dynamic>> createTableOld(db, query) async {
    // var query = "CREATE DATABASE IF NOT EXISTS $db;";
    Map<String, dynamic> result = {};

    try {
      var dbcon =  await getConnectionNew(db);
      // print(dbcon!.connected);
      // var stmt = await dbcon!.prepare(query);
      ///
      var res = await dbcon!.execute(query);
      print(res.affectedRows);
      print(res.rows);
      if(!Utility.checkEmpty(res.affectedRows)) {
        result ['status'] = 'Success';
      //  result['msg'] = 'Table Created';
        result['msg'] = 'Query executed successfully';

      }
    } catch(e) {
      print('createDB error $e');
      result ['status'] = 'error';
      result['msg'] = e;
    }
    //
    // // print(res.affectedRows);
    // // await stmt.deallocate();

    // var result = await databasequeryNew(db, query, []);
    print(result);
    return result;
  }

/* Future<Map<String, dynamic>> Login (String host, String userName, String password) async {
    Map<String, dynamic> res = {};
    print('bhshhshnsn');
    var conn = await MySQLConnection.createConnection(
      host: '127.0.0.1',
      port: 3306,
      userName: 'root',
      password: 'hEIst!((&ReDoQ',
      databaseName: 'dineorder_local', // optional,
    );
    print(conn.connected);
    print(conn);
    if (conn.connected) {
      res['status'] = 'success';
      res['msg'] = 'Login Success !';
    } else {
      res['status'] = 'error';
      res['msg'] = 'Login Failed !';
    }
    return res;
  }*/

}