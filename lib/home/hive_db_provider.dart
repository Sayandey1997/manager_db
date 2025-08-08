import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:path_provider/path_provider.dart';

const String EDITOR_OFFLINE = 'editor_offline';
const String previewId = 'previewId';

enum DbTables {
  ALL_APIS,
  USER_DATA,
  REM,
}
enum ConnectionType{
  CONNECTION_BOX,
}

class HiveDBService {
  Box<dynamic>? allStrings;
  Box<dynamic>? rem;
  Box<dynamic>? connectionData;
  String? previewId;


  static final HiveDBService _singleton = HiveDBService._internal();

  factory HiveDBService() {
    return _singleton;
  }

  HiveDBService._internal();

  Future open() async {
    try {
      if (Platform.isAndroid) {
        print("Running on Android");
      } else if (Platform.isIOS) {
        print("Running on iOS");
      } else if (Platform.isWindows) {
        final directory = await getApplicationDocumentsDirectory();
        Hive.init(directory.path);
      } else if (Platform.isMacOS) {
        print("Running on macOS");
      } else if (Platform.isLinux) {
        print("Running on Linux");
      } else {
        print("Unknown platform");
      }

      allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
      rem = await Hive.openBox(DbTables.REM.name);
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    } catch (e) {
      //print('####OPEN CREATE DB3#### ${e.toString()}');
    }
  }

  Future close() async {
    try {
      if (allStrings != null && allStrings!.isOpen) {
        await allStrings!.close();
      }
    } catch (e) {}
  }

  ///>>>>>

  Future clearAll() async {
    try {
      if (!(allStrings != null && allStrings!.isOpen)) {
        allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
      }
      await allStrings!.clear();
    }
    // ignore: empty_catches
    catch (e) {}
  }

  Future hiveRemSetString(String key, String value) async {
    if (!(rem != null && rem!.isOpen)) {
      rem = await Hive.openBox(DbTables.REM.name);
    }
    await rem!.put(key, value);
  }
  Future<String?> hiveRemGetString(String key) async {
    dynamic data;
    try {
      if (!(rem != null && rem!.isOpen)) {
        rem = await Hive.openBox(DbTables.REM.name);
      }
      if (rem!.containsKey(key)) {
        data = rem!.get(key);
      }
    } catch (e) {
      //print('ERROR MENU DB ${e.toString()}');
    } finally {}
    return data as String?;
  }


  Future hiveSetString(String key, String value) async {
    if (!(allStrings != null && allStrings!.isOpen)) {
      allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
    }
    await allStrings!.put(key, value);
  }
  Future<String?> hiveGetString(String key) async {
    dynamic data;
    try {
      if (!(allStrings != null && allStrings!.isOpen)) {
        allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
      }
      if (allStrings!.containsKey(key)) {
        data = allStrings!.get(key);
      }
    } catch (e) {
      //print('ERROR MENU DB ${e.toString()}');
    } finally {}
    return data as String?;
  }

  Future hiveDeleteString(String key) async {
    try {
      if (!(allStrings != null && allStrings!.isOpen)) {
        allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
      }
      if (allStrings!.containsKey(key)) {
        await allStrings!.delete(key);
      }
    } catch (e) {
      e.toString();
    }
  }

  Future hiveSetObject(String key, Map<String, dynamic> value) async {
    if (!(allStrings != null && allStrings!.isOpen)) {
      allStrings = await Hive.openBox(DbTables.USER_DATA.name);
    }
    await allStrings!.put(key, value);
  }

  Future<Map<String, dynamic>?> hiveGetObject(String key) async {
    print("key  $key");
    Map<String, dynamic>? data;
    try {
      if (!(allStrings != null && allStrings!.isOpen)) {
        allStrings = await Hive.openBox(DbTables.USER_DATA.name);
      }
      print("allStrings ${allStrings!.keys}");
      if (allStrings!.containsKey("...")) {
        data = allStrings!.get("...");
        print("data dat data $data");
      }
    } catch (e) {
      if (kDebugMode) {
        print('ERROR MENU DB ${e.toString()}');
      }
    } finally {}
    return data;
  }




  /// save dark mode
  Future hiveSetDarkMode(bool value) async {
    var box = await Hive.openBox('temp_template_data');
    await box.put('darkMode', value);
    // box.close();
  }

  Future<bool> hiveGetDarkMode() async {
    var box = await Hive.openBox('temp_template_data');
    bool? data = box.get('darkMode');
    // box.close();
    return data ?? true;
  }


  Future<void> saveConnection(List<ConnectionData> connection) async {
    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }
    await connectionData!.put(
      HiveConstants.connectionKey,
      connection.map((c) => c.toJson()).toList(),
    );
  }
  Future<void> updateConnection(ConnectionData updatedConnection) async {
    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    //Get existing connections
    final List<dynamic> rawList = connectionData!.get(HiveConstants.connectionKey, defaultValue: []) ?? [];

    //Convert raw JSON list to ConnectionData objects
    List<ConnectionData> connectionList = rawList
        .map((json) => ConnectionData.fromJson(Map<String, dynamic>.from(json)))
        .toList();

    //Find index and update
    final index = connectionList.indexWhere((c) => c.connectionId == updatedConnection.connectionId);
    if (index != -1) {
      connectionList[index] = updatedConnection;
    } else {
      // Optionally, if not found, you can add it
      connectionList.add(updatedConnection);
    }

    //Save updated list back
    await connectionData!.put(
      HiveConstants.connectionKey,
      connectionList.map((c) => c.toJson()).toList(),
    );
  }
  Future<void> deleteConnection(String connectionId) async {
    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    // Get existing connections
    final List<dynamic> rawList =
        connectionData!.get(HiveConstants.connectionKey, defaultValue: []) ?? [];

    // Convert raw JSON list to objects
    List<ConnectionData> connectionList = rawList
        .map((json) => ConnectionData.fromJson(Map<String, dynamic>.from(json)))
        .toList();

    // Remove the matching connection
    connectionList.removeWhere((c) => c.connectionId == connectionId);

    // Save updated list back
    await connectionData!.put(
      HiveConstants.connectionKey,
      connectionList.map((c) => c.toJson()).toList(),
    );
  }


  Future<List<ConnectionData>> loadConnection() async {
    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    final data = connectionData!.get(HiveConstants.connectionKey, defaultValue: []);

    if (data is List) {
      return data.map<ConnectionData>((item) {
        if (item is Map) {
          return ConnectionData.fromJson(
            Map<String, dynamic>.from(item),
          );
        }
        return ConnectionData();
      }).toList();
    }

    return [];
  }


  /// Clears all Connection
  Future<void> clearConnection() async {
    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData=await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }
    await connectionData!.delete(HiveConstants.connectionKey);
  }
}
