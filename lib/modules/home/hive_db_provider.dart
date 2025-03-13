import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

const String EDITOR_OFFLINE = 'editor_offline';
const String previewId = 'previewId';

enum DbTables {
  ALL_APIS,
  USER_DATA,
  REM,
}

class HiveDBService {
  Box<dynamic>? allStrings;
  Box<dynamic>? userData;
  Box<dynamic>? rem;
  String? previewId;

  static final HiveDBService _singleton = HiveDBService._internal();

  factory HiveDBService() {
    return _singleton;
  }

  HiveDBService._internal();

  Future open() async {
    //print('####OPEN DB####');
    try {
      // if(!kIsWeb){
      //   var dir = await getApplicationDocumentsDirectory();
      //   //print('######PATH ${dir.path}');
      //   Hive.init(path.join(dir.path,'RedoQDB',));
      // }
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
      userData = await Hive.openBox(DbTables.USER_DATA.name);
      rem = await Hive.openBox(DbTables.REM.name);
    } catch (e) {
      //print('####OPEN CREATE DB3#### ${e.toString()}');
    }
  }

  Future close() async {
    //print('####OPEN DB####');
    //print('CLOSE');
    try {
      if (allStrings != null && allStrings!.isOpen) {
        await allStrings!.close();
        //print('CLOSE5');
      }
    } catch (e) {
      //print('####OPEN CREATE DB3#### ${e.toString()}');
    }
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

  Future<void> saveStringUndoList(List<String> stringList) async {
    var box = await Hive.openBox('stringBox');
    await box.put('undoListKey', stringList);
  }

  Future<List<String>> getStringUndoList() async {
    var box = await Hive.openBox('stringBox');
    List<String>? stringList = box.get('undoListKey')?.cast<String>();
    return stringList ?? [];
  }
  Future<void> saveDesktopList(List<String> stringList) async {
    var box = await Hive.openBox('deviceBox');
    await box.put('desktopKey', stringList);
  }
  Future<List<String>> getDesktopList() async {
    var box = await Hive.openBox('deviceBox');
    List<String>? stringList = box.get('desktopKey')?.cast<String>();
    return stringList ?? [];
  }

  Future<void> saveTabletList(List<String> stringList) async {
    var box = await Hive.openBox('deviceBox');
    await box.put('tabletKey', stringList);
  }
  Future<List<String>> getTabletList() async {
    var box = await Hive.openBox('deviceBox');
    List<String>? stringList = box.get('tabletKey')?.cast<String>();
    return stringList ?? [];
  }

  Future<void> saveMobileList(List<String> stringList) async {
    var box = await Hive.openBox('deviceBox');
    await box.put('mobileKey', stringList);
  }
  Future<List<String>> getMobileList() async {
    var box = await Hive.openBox('deviceBox');
    List<String>? stringList = box.get('mobileKey')?.cast<String>();
    return stringList ?? [];
  }

  Future<void> saveStringRedoList(List<String> stringList) async {
    var box = await Hive.openBox('stringBox');
    await box.put('redoListKey', stringList);
  }

  Future<List<String>> getStringRedoList() async {
    var box = await Hive.openBox('stringBox');
    List<String>? stringList = box.get('redoListKey')?.cast<String>();
    return stringList ?? [];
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

  Future hiveSetTemplateData(Map<String, dynamic> value) async {
    var box = await Hive.openBox('temp_template_data');
    await box.put('template', jsonEncode(value));
    box.close();
  }

  Future<Map<String, dynamic>> hiveGetTemplateData() async {
    var box = await Hive.openBox('temp_template_data');
    Map<String, dynamic>? data = box.get('template') == null? null : jsonDecode(box.get('template'));
    box.close();
    return data ?? {};
  }

  Future hiveDeleteTemplateData() async {
    var box = await Hive.openBox('temp_template_data');
    await box.delete('template');
    box.close();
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
}
