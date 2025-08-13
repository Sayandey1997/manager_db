import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:path_provider/path_provider.dart';


enum DbTables {
  ALL_APIS,
  USER_DATA,
  REM,
}

enum ConnectionType {
  CONNECTION_BOX,
}

class HiveDBService {
  Box<dynamic>? allStrings;
  Box<dynamic>? rem;
  Box<dynamic>? connectionData;
  String? previewId;
  Box<dynamic>? userData;

  static final HiveDBService _singleton = HiveDBService._internal();

  factory HiveDBService() {
    return _singleton;
  }

  HiveDBService._internal();

  Future open() async {
    try {
      if (Platform.isWindows) {
        final directory = await getApplicationDocumentsDirectory();
        Hive.init(directory.path);
      }

      allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
      rem = await Hive.openBox(DbTables.REM.name);
      userData = await Hive.openBox(DbTables.USER_DATA.name);
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    } catch (e) {}
  }

  Future close() async {
    try {
      if (allStrings != null && allStrings!.isOpen) {
        await allStrings!.close();
      }
    } catch (e) {}
  }

  String _getUserConnectionKey(String userId) {
    return '${HiveConstants.connectionKey}_$userId';
  }

  Future clearAll() async {
    try {
      if (!(allStrings != null && allStrings!.isOpen)) {
        allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
      }
      await allStrings!.clear();
    } catch (e) {}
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
    } catch (e) {}
    return data as String?;
  }

  Future hiveSetString(String key, String value) async {
    if (!(allStrings != null && allStrings!.isOpen)) {
      allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
    }
    await allStrings!.put(key, value);
  }

  Future<String?> hiveGetString(String key) async {
    print("key:::${key}");
    dynamic data;
    try {
      if (!(allStrings != null && allStrings!.isOpen)) {
        allStrings = await Hive.openBox(DbTables.ALL_APIS.name);
      }
      if (allStrings!.containsKey(key)) {
        data = allStrings!.get(key);
      }
    } catch (e) {}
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
    } catch (e) {}
  }

  Future hiveSetObject(String key, Map<String, dynamic> value) async {
    if (!(allStrings != null && allStrings!.isOpen)) {
      allStrings = await Hive.openBox(DbTables.USER_DATA.name);
    }
    await allStrings!.put(key, value);
  }

  Future<Map<String, dynamic>?> hiveGetObject(String key) async {
    Map<String, dynamic>? data;
    try {
      if (!(allStrings != null && allStrings!.isOpen)) {
        allStrings = await Hive.openBox(DbTables.USER_DATA.name);
      }
      if (allStrings!.containsKey(key)) {
        data = allStrings!.get(key);
      }
    } catch (e) {}
    return data;
  }

  /// Dark mode
  Future hiveSetDarkMode(bool value) async {
    var box = await Hive.openBox('temp_template_data');
    await box.put('darkMode', value);
  }

  Future<bool> hiveGetDarkMode() async {
    var box = await Hive.openBox('temp_template_data');
    bool? data = box.get('darkMode');
    return data ?? true;
  }

  /// =========================================================
  /// Connection methods (per user)
  /*Future<void> saveConnection(List<ConnectionData> connection) async {
    final userId = await _getLoggedInUserId();
    if (userId == null) return;

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }
    await connectionData!.put(
      _getUserConnectionKey(userId),
      connection.map((c) => c.toJson()).toList(),
    );
  }

  Future<void> updateConnection(ConnectionData updatedConnection) async {
    final userId = await _getLoggedInUserId();
    if (userId == null) return;

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    final List<dynamic> rawList =
        connectionData!.get(_getUserConnectionKey(userId), defaultValue: []) ?? [];

    List<ConnectionData> connectionList = rawList
        .map((json) => ConnectionData.fromJson(Map<String, dynamic>.from(json)))
        .toList();

    final index = connectionList.indexWhere((c) => c.connectionId == updatedConnection.connectionId);
    if (index != -1) {
      connectionList[index] = updatedConnection;
    } else {
      connectionList.add(updatedConnection);
    }

    await connectionData!.put(
      _getUserConnectionKey(userId),
      connectionList.map((c) => c.toJson()).toList(),
    );
  }

  Future<void> deleteConnection(String connectionId) async {
    final userId = await _getLoggedInUserId();
    if (userId == null) return;

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    final List<dynamic> rawList =
        connectionData!.get(_getUserConnectionKey(userId), defaultValue: []) ?? [];

    List<ConnectionData> connectionList = rawList
        .map((json) => ConnectionData.fromJson(Map<String, dynamic>.from(json)))
        .toList();

    connectionList.removeWhere((c) => c.connectionId == connectionId);

    await connectionData!.put(
      _getUserConnectionKey(userId),
      connectionList.map((c) => c.toJson()).toList(),
    );
  }

  Future<List<ConnectionData>> loadConnection() async {
    final userId = await _getLoggedInUserId();
    if (userId == null) return [];

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    final data = connectionData!.get(_getUserConnectionKey(userId), defaultValue: []);

    if (data is List) {
      return data.map<ConnectionData>((item) {
        if (item is Map) {
          return ConnectionData.fromJson(Map<String, dynamic>.from(item));
        }
        return ConnectionData();
      }).toList();
    }

    return [];
  }

  Future<void> clearConnection() async {
    final userId = await _getLoggedInUserId();
    if (userId == null) return;

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }
    await connectionData!.delete(_getUserConnectionKey(userId));
  }*/

  /// Get loggedInUserId from Hive
  Future<String?> _getLoggedInUserId() async {
    final loggedInUserId = await hiveGetString(HiveConstants.userId);
    return loggedInUserId;
  }
  /// Get current workspaceId from Hive
  Future<String?> _getCurrentWorkspaceId() async {
    final workspaceId = await hiveGetString(HiveConstants.currentWorkspaceId);
    return workspaceId;
  }

  /// Build key using userId and workspaceId
  String _getUserWorkspaceConnectionKey(String userId, String workspaceId) {
    return '${userId}_${workspaceId}_connections';
  }

  /// Connection methods (per user & workspace)
  Future<void> saveConnection(List<ConnectionData> connection) async {
    final userId = await _getLoggedInUserId();
    final workspaceId = await _getCurrentWorkspaceId();
    if (userId == null || workspaceId == null) return;

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }
    await connectionData!.put(
      _getUserWorkspaceConnectionKey(userId, workspaceId),
      connection.map((c) => c.toJson()).toList(),
    );
  }

  Future<void> updateConnection(ConnectionData updatedConnection) async {
    final userId = await _getLoggedInUserId();
    final workspaceId = await _getCurrentWorkspaceId();
    if (userId == null || workspaceId == null) return;

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    final List<dynamic> rawList =
        connectionData!.get(_getUserWorkspaceConnectionKey(userId, workspaceId), defaultValue: []) ?? [];

    List<ConnectionData> connectionList = rawList
        .map((json) => ConnectionData.fromJson(Map<String, dynamic>.from(json)))
        .toList();

    final index = connectionList.indexWhere((c) => c.connectionId == updatedConnection.connectionId);
    if (index != -1) {
      connectionList[index] = updatedConnection;
    } else {
      connectionList.add(updatedConnection);
    }

    await connectionData!.put(
      _getUserWorkspaceConnectionKey(userId, workspaceId),
      connectionList.map((c) => c.toJson()).toList(),
    );
  }

  Future<void> deleteConnection(String connectionId) async {
    final userId = await _getLoggedInUserId();
    final workspaceId = await _getCurrentWorkspaceId();
    if (userId == null || workspaceId == null) return;

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    final List<dynamic> rawList =
        connectionData!.get(_getUserWorkspaceConnectionKey(userId, workspaceId), defaultValue: []) ?? [];

    List<ConnectionData> connectionList = rawList
        .map((json) => ConnectionData.fromJson(Map<String, dynamic>.from(json)))
        .toList();

    connectionList.removeWhere((c) => c.connectionId == connectionId);

    await connectionData!.put(
      _getUserWorkspaceConnectionKey(userId, workspaceId),
      connectionList.map((c) => c.toJson()).toList(),
    );
  }

  Future<List<ConnectionData>> loadConnection() async {
    final userId = await _getLoggedInUserId();
    final workspaceId = await _getCurrentWorkspaceId();
    if (userId == null || workspaceId == null) return [];

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }

    final data = connectionData!.get(_getUserWorkspaceConnectionKey(userId, workspaceId), defaultValue: []);

    if (data is List) {
      return data.map<ConnectionData>((item) {
        if (item is Map) {
          return ConnectionData.fromJson(Map<String, dynamic>.from(item));
        }
        return ConnectionData();
      }).toList();
    }

    return [];
  }

  Future<void> clearConnection() async {
    final userId = await _getLoggedInUserId();
    final workspaceId = await _getCurrentWorkspaceId();
    if (userId == null || workspaceId == null) return;

    if (!(connectionData != null && connectionData!.isOpen)) {
      connectionData = await Hive.openBox(ConnectionType.CONNECTION_BOX.name);
    }
    await connectionData!.delete(_getUserWorkspaceConnectionKey(userId, workspaceId));
  }

  /// =========================================================

  // get and set for login
  Future<void> hiveUserDataSet(String key, Map<String, dynamic> value) async {
    if (!(userData != null && userData!.isOpen)) {
      userData = await Hive.openBox(DbTables.USER_DATA.name);
    }
    await userData!.put(key, value);
  }

  Future<Map<String, dynamic>?> hiveUserDataGet(String key) async {
    Map<String, dynamic>? data;
    try {
      if (!(userData != null && userData!.isOpen)) {
        userData = await Hive.openBox(DbTables.USER_DATA.name);
      }
      if (userData!.containsKey(key)) {
        data = Map<String, dynamic>.from(userData!.get(key));
      }
    } catch (e) {
      if (kDebugMode) {
        print('ERROR USER DATA GET: ${e.toString()}');
      }
    }
    return data;
  }

  Future<void> clearUserData() async {
    if (!(userData != null && userData!.isOpen)) {
      userData = await Hive.openBox(DbTables.USER_DATA.name);
    }
    await userData?.clear();
  }
}
