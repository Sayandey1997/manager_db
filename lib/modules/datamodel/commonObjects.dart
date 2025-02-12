
import 'package:flutter/material.dart';

class FiltersGetData{
  FiltersGetData(this.db, this.tableName, this.searchCon, this.deleteallActive,this.picrange,this.myResponce,this.picdaterange,this.dateRange);
  final String db;final String tableName;final TextEditingController searchCon;DateTimeRange?dateRange; Map? picdaterange;String? picrange;final bool deleteallActive;var myResponce;
}

class FiltersData{
  FiltersData({this.searchId,this.picDateRange,this.dropDownValue,this.dateRange,this.picRange});
  String? searchId;
  var picDateRange;
  String? dropDownValue;
  String? picRange;
 var dateRange;
}
class EditableObject{
  EditableObject({this.keys,this.value,this.type, required this.controler,this.pKey,this.extra});
  var keys;
  var value;
  var type;
  var pKey;
  var extra;
  TextEditingController controler;

}