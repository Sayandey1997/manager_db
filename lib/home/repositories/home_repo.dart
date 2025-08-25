import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_update_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browser_sort_key_list.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/DeleteTableModel.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/create_db_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/export_view/export_dump_file/export_dump_file.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/model/structure_data_update_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/copy_table_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/create_table_dropdown_value.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_database_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/create_table_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/create_table_preview_query.dart';
import 'package:kuick_diagram/home/editor_dashboard/table_view/model/rename_table_model.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/schema_screen/model/arrow_creation_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/database_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/schema_design_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/set_table_position_model.dart';

import '../editor_dashboard/structure_view/structure_move_column_popup.dart';


class HomeRepo {
  Future<SchemaDesignModel> getDBSchemaDetails(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.showDatabasesSchemaDetails), headers: ApiHeaders.headers, body: jsonEncode(params));

      SchemaDesignModel dataModel = SchemaDesignModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return SchemaDesignModel.fromJson({});
    }
  }
  Future<SetTablePositionModel> setTablePositions(Map<String, dynamic> params) async {
    try {
      print("params::${ jsonEncode(params)}");
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.setTablePositions), headers: ApiHeaders.headers, body: jsonEncode(params));
      SetTablePositionModel dataModel = SetTablePositionModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return SetTablePositionModel.fromJson({});
    }
  }
  Future<DatabaseDetailsModel> getDBDetails(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.showDatabasesDetails), headers: ApiHeaders.headers, body: jsonEncode(params));
      DatabaseDetailsModel dataModel = DatabaseDetailsModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {

        if(dataModel.data!= null && dataModel.data!.dbName != null && dataModel.data!.id != null){
          Constants.schemaDbName = dataModel.data!.dbName!;
          Constants.schemaDbId = dataModel.data!.id!;
        }

        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return DatabaseDetailsModel.fromJson({});
    }
  }
  Future<NewDatabaseModel> getDB(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.showDatabases), headers: ApiHeaders.headers, body: jsonEncode(params));
      NewDatabaseModel dataModel = NewDatabaseModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return NewDatabaseModel.fromJson({});
    }
  }
  Future<CreateDBModel> createDatabase(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.createDatabase), headers: ApiHeaders.headers, body: jsonEncode(params));
      CreateDBModel dataModel = CreateDBModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return CreateDBModel.fromJson({});
    }
  }
  Future<DeleteTableModel> dropTable(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.dropTables), headers: ApiHeaders.headers, body: jsonEncode(params));
      DeleteTableModel dataModel = DeleteTableModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return DeleteTableModel.fromJson({});
    }
  }
  Future<CopyTableModel> copyTable(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.copyTables), headers: ApiHeaders.headers, body: jsonEncode(params));
      CopyTableModel dataModel = CopyTableModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return CopyTableModel.fromJson({});
    }
  }
  Future<RenameTableModel> renameTable(Map<String, dynamic> params) async {
    try {
      print("params::${ jsonEncode(params)}");
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.renameTables), headers: ApiHeaders.headers, body: jsonEncode(params));
      RenameTableModel dataModel = RenameTableModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return RenameTableModel.fromJson({});
    }
  }
  Future<CreateTableQuery> createTablePreviewQuery(Map<String, dynamic> params) async {
    try {
      print("params::${ jsonEncode(params)}");
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.createTables), headers: ApiHeaders.headers, body: jsonEncode(params));
      CreateTableQuery dataModel = CreateTableQuery.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        if(dataModel.query!=null && dataModel.query!.query!=null){
          previewSQLQuery=dataModel.query!.query!;
        }else{
          previewSQLQuery="No Query Found!";
        }
        QueryConstants.previewSQLController.text=previewSQLQuery;
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return CreateTableQuery.fromJson({});
    }
  }
  Future<CreateTableModel> createTable(Map<String, dynamic> params) async {
    try {
      print("params::${ jsonEncode(params)}");
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.createTables), headers: ApiHeaders.headers, body: jsonEncode(params));
      CreateTableModel dataModel = CreateTableModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return CreateTableModel.fromJson({});
    }
  }
  Future<NewTableModelClass> getTable(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.showTables), headers: ApiHeaders.headers, body: jsonEncode(params));
      NewTableModelClass dataModel = NewTableModelClass.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return NewTableModelClass.fromJson({});
    }
  }
  Future<NewColumnModel> getColumn(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.showRelations), headers: ApiHeaders.headers, body: jsonEncode(params));
      NewColumnModel dataModel = NewColumnModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return NewColumnModel.fromJson({});
    }
  }
  Future<BrowseDataModel> getBrowseData(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.showBrowse), headers: ApiHeaders.headers, body: jsonEncode(params));
      BrowseDataModel dataModel = BrowseDataModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        Constants.totalRows=dataModel.totalRows??"";
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return BrowseDataModel.fromJson({});
    }
  }
  Future<BrowserDataUpdateModel> getBrowseDataUpdate(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.editBrowse), headers: ApiHeaders.headers, body: jsonEncode(params));
      print("object==>>> ${jsonDecode(response.body)}");
      BrowserDataUpdateModel dataModel = BrowserDataUpdateModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return BrowserDataUpdateModel.fromJson({});
    }
  }
  Future<BrowserDataUpdateModel> getBrowseDataDelete(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.deleteBrowse), headers: ApiHeaders.headers, body: jsonEncode(params));
      print("object==>>> ${jsonDecode(response.body)}");
      BrowserDataUpdateModel dataModel = BrowserDataUpdateModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return BrowserDataUpdateModel.fromJson({});
    }
  }
  Future<StructureDataUpdateModel> getStructureColumnDataModify(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.structureColumnModify), headers: ApiHeaders.headers, body: jsonEncode(params));
      print("object==>>> ${jsonDecode(response.body)}");
      StructureDataUpdateModel dataModel = StructureDataUpdateModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        previewSQLQuery=dataModel.query??"No Query Found!";
        QueryConstants.previewSQLController.text=previewSQLQuery;
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return StructureDataUpdateModel.fromJson({});
    }
  }
  Future<StructureDataUpdateModel> getStructureMoveColumn(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.structureMoveColumn), headers: ApiHeaders.headers, body: jsonEncode(params));
      print("object==>>> ${jsonDecode(response.body)}");
      StructureDataUpdateModel dataModel = StructureDataUpdateModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        previewSQLQuery=dataModel.query??"No Query Found!";
        QueryConstants.previewSQLController.text=previewSQLQuery;
        showToastMessage(ctx!, true, dataModel.msg);
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return StructureDataUpdateModel.fromJson({});
    }
  }
  Future<CreateTableDropDownMenu> getCreateTableDropDownList(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.showCreateTableDropDownList), headers: ApiHeaders.headers, body: jsonEncode(params));
      CreateTableDropDownMenu dataModel = CreateTableDropDownMenu.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return CreateTableDropDownMenu.fromJson({});
    }
  }
  Future<BrowseDataModel> getSearchData(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.showSearchData), headers: ApiHeaders.headers, body: jsonEncode(params));
      BrowseDataModel dataModel = BrowseDataModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        return dataModel;
      } else {
        return dataModel;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return BrowseDataModel.fromJson({});
    }
  }

  Future<bool> exportDatabase(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.databaseExport), headers: ApiHeaders.headers, body: jsonEncode(params));
      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        dumpFileDownload(bytes: bytes,tableName: Constants.tableName,formatType: "sql");
        return false;
      } else {
        return false;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return false;
    }
  }
  Future<bool> exportTable(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(ApiKeys.tableExport), headers: ApiHeaders.headers, body: jsonEncode(params));
      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        dumpFileDownload(bytes: bytes,tableName: Constants.tableName,formatType: "sql");

        return false;
      } else {
        return false;
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return false;
    }
  }
  Future<bool> importTable({
    Map<String, String>? params,
    String? filePath,            // used on Mobile/Desktop
    Uint8List? fileBytes,        // used on Web
    String? fileName,            // used on Web
  }) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(ApiKeys.tableImport),
      );

      // add text fields
      request.fields.addAll(params!);


      if (kIsWeb) {
        if (fileBytes == null || fileName == null) {
          throw Exception("On Web, fileBytes and fileName must be provided");
        }
        request.files.add(http.MultipartFile.fromBytes(
          'databaseFile',
          fileBytes,
          filename: fileName,
        ));
      } else {
        if (filePath == null) {
          throw Exception("On Mobile/Desktop, filePath must be provided");
        }
        request.files.add(await http.MultipartFile.fromPath(
          'databaseFile',
          filePath,
        ));
      }

      var headers = Map<String, String>.from(ApiHeaders.headers);
      headers.remove('content-type');
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        final body = await response.stream.bytesToString();
        final json = jsonDecode(body);
        final status = json['status'];
        final msg = json['msg'];
        if (status == "success") {
          showToastMessage(ctx!, true, msg);
          return false;
        } else {
          showToastMessage(ctx!, false, msg);
          return false;
        }
      } else {
        showToastMessage(ctx!, false, "Something went wrong.");
        return false;
      }
    } catch (e, st) {
      showToastMessage(ctx!, false, "Something went wrong.");
      return false;
    }
  }

  Future<bool> createArrow(Map<String, dynamic> params) async {
    try {
      Map<String, String> myMap = {};
      // Using the square brackets operator
      myMap['content-type'] = 'application/json;charset=UTF-8';
      //ApiHeaders.headers = myMap;
      Response response = await http.post(Uri.parse(Urls.baseUrl + ApiKeys.tableArrowCreation), headers: ApiHeaders.headers, body: jsonEncode(params));
      ArrowCreationModel dataModel = ArrowCreationModel.fromJson(jsonDecode(response.body));
      if (checkStatus('${response.statusCode}', dataModel.status!.toLowerCase(), dataModel.msg??"") == "success") {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("object==>>> ${e}");
      showToastMessage(ctx!, false, "Something went wrong!");
      return false;
    }
  }


  Future<String> getXDBCredentials() async {
    String token = (await HiveDBService().hiveGetString("X-DB-Credentials")) ?? '';
    return token;
  }
}
