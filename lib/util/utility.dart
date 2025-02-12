// ignore_for_file: empty_catches, non_constant_identifier_names

// import 'dart:html';

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:math';
import 'dart:math' as math;
// import 'package:intl/intl.dart' show toBeginningOfSentenceCase;
import 'package:encrypt/encrypt.dart' as encrypt;



import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

// import '../../modules/common_all/functions/common_functions.dart';
// import 'SqlDataConveterUtility.dart';
class Utility {
  static String jumpservice = 'https://staging.jumpservice.dinetestapi.com/';
  static String host="";
  static String userId="";
  static String password="";
  /*static bool checkEmpty(mixedVar) {
    if(mixedVar.runtimeType.toString() == 'MySQLConnection') {
      return false;
    }
    if (mixedVar is List || mixedVar is Map) {
      if (mixedVar.isEmpty) {
        return true;
      }
    } else {
      var undef;
      var undefined;
      var i;
      var emptyValues = [
        undef,
        null,
        'null',
        'Null',
        'NULL',
        false,
        0,
        '',
        '0',
        '0.00',
        '0.0',
        'empty',
        undefined,
        'undefined'
      ];
      var len = emptyValues.length;
      if (mixedVar is String) {
        mixedVar = mixedVar.trim();
      }

      for (i = 0; i < len; i++) {
        if (mixedVar == emptyValues[i]) {
          return true;
        }
      }
      // print('checkempty line 51 ${mixedVar.runtimeType.toString()}');
      if (mixedVar.runtimeType.toString()!="int" && mixedVar.runtimeType.toString()!= "double" && mixedVar.runtimeType.toString()!= "_BigIntImpl" && mixedVar.isEmpty) {
        return true;
      }
    }
    return false;
  }*/
  static bool checkEmpty(mixedVar) {
    //print('checkEmpty in 1');
    if (mixedVar is List || mixedVar is Map) {
      if (mixedVar.isEmpty) {
        return true;
      }
    } else {
      //print('checkEmpty in 2');
      var undef;
      var undefined;
      var i;
      var emptyValues = [
        undef,
        null,
        'null',
        'Null',
        'NULL',
        false,
        0,
        '',
        '0',
        '0.00',
        '0.0',
        'empty',
        undefined,
        'undefined'
      ];
      var len = emptyValues.length;
      if (mixedVar is String) {
        mixedVar = mixedVar.trim();
      }

      for (i = 0; i < len; i++) {
        if (mixedVar == emptyValues[i]) {
          return true;
        }
      }
    }
    return false;
  }
  static bool checkEmptyString(mixedVar) {
    return checkEmpty(mixedVar);
  }
  static double parseFloat(dynamic num) {
    num = double.tryParse(num.toString());
    if(!checkEmpty(num))
    {
      return num;
    }
    return 0.0;
  }
  static int parseInt(dynamic num) {
    num = int.tryParse(num.toString());
    if(!checkEmpty(num))
    {
      return num;
    }
    return 0;
  }
  static int checkInt(numInput) {
    dynamic num = 0;
    try
    {
      num = parseInt(numInput);
      if(checkEmpty(num))
      {
        num = parseFloat(numInput);
        if(!checkEmpty(num))
        {
          num = num.toInt();
          return num;
        }
      }

    } catch(err) {  }
    return num.toInt();
  }
  static double checkFloat(numInput) {
    dynamic num = 0;
    try
    {
      num = parseInt(numInput);
      if(checkEmpty(num))
      {
        num = parseFloat(numInput);
        if(!checkEmpty(num))
        {
          num = num.toDouble();
          return num;
        }
      }

    } catch(err) {  }
    return num.toDouble();
  }
  static int randomNumber(length) {
    var rndnumber="";
    var rnd= Random();
    for (var i = 0; i < length; i++) {
      rndnumber = rndnumber + rnd.nextInt(9).toString();
    }
    return parseInt(rndnumber);
  }
  static String formatAmount(var amount, {int decimalPoint = 2}) {
    String amountFormatted = '0.00';
    if (checkEmpty(amount)) {
      return amountFormatted;
    }
    var amountFormattedString = parseFloat(amount).toStringAsFixed(decimalPoint);
    return amountFormattedString;
  }
  static bool isset(mixedVar, key){
    if (mixedVar is Map)
    {

      bool keyExists = mixedVar.containsKey(key);
      return keyExists;
    }
    return false;
  }
  static String str_random(int length){
    const _chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    Random _rnd = Random();
    return String.fromCharCodes(Iterable.generate(
        length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));
  }
  static String formatTotal(var amount, {int decimalPoint = 2}) {
    String amountFormatted = '0.00';
    if (checkEmpty(amount)) {
      return amountFormatted;
    }
    var amountFormattedString = parseFloat(amount).toStringAsFixed(decimalPoint);
    return amountFormattedString;
  }
  static String formatNumber(var amount, {int decimalPoint = 2}) {
    String amountFormatted = '0.00';
    if (checkEmpty(amount)) {
      return amountFormatted;
    }
    var amountFormattedString = parseFloat(amount).toStringAsFixed(decimalPoint);
    return amountFormattedString;
  }
  static String coupon_random(int length){
    const _chars = 'ABCDEFGHIJKLMNPQRSTUVWXYZ123456789';
    Random _rnd = Random();
    return String.fromCharCodes(Iterable.generate(
        length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));
  }
  static String formatUrl(url){
    url =  url.toString();
    url = url.replaceAll('https://', '');
    url = url.replaceAll('http://', '');
    url = url.replaceAll('www.', '');
    url = "www." + url;
    return url;
  }
  static String stripText(str, length){
    str = str.trim();
    if(str.length > length)
    {
      var re = RegExp(r'([\w\s]{7,}?\w)\s?\b');
      str = str.replaceAllMapped(re, (m) => '\n${m[1]}');

      str = str.split('\n');

      str = str[0] + "...";

    }
    return str;
  }
  // static String increase_brightness (hex, percent) {
  //   // strip the leading # if it's there
  //   hex = hex.replace(' ', '');

  //   // convert 3 char codes --> 6, e.g. `E0F` --> `EE00FF`
  //   if (hex.length == 3) {
  //       hex = hex.replace('.', '\$1\$1');
  //   }

  //   var r = int.tryParse(hex.substr(0, 2), radix:16),
  //       g = int.tryParse(hex.substr(2, 2), radix:16),
  //       b = int.tryParse(hex.substr(4, 2), radix:16);

  //   int hexOfRGBA(int r,int g,int b,{double opacity=1})
  //   {
  //         r = (r<0)?-r:r;
  //         g = (g<0)?-g:g;
  //         b = (b<0)?-b:b;
  //         opacity = (opacity<0)?-opacity:opacity;
  //         opacity = (opacity>1)?255:opacity*255;
  //         r = (r>255)?255:r;
  //         g = (g>255)?255:g;
  //         b = (b>255)?255:b;
  //         int a = opacity.toInt();
  //         return int.parse('0x${a.toRadixString(16)}${r.toRadixString(16)}${g.toRadixString(16)}${b.toRadixString(16)}');
  //   }

//     return '#' +
//         ((0 | (1 << 8) + r + (256 - r) * percent / 100).toString(16)).substr(1) +
//         ((0 | (1 << 8) + g + (256 - g) * percent / 100).toString(16)).substr(1) +
//         ((0 | (1 << 8) + b + (256 - b) * percent / 100).toString(16)).substr(1);
// };
  static String ltrim(str){
    str = str.trim();
    str = parseInt(str).toString();
    return str;
  }
  static String cleanJunkString(str){
    if(checkEmpty(str))
    {
      return '';
    }
    str = str.trim();
    var regex = RegExp(r'Undefined');
    str = str.replaceAll(regex, '');
    str = str.replaceAll(RegExp(r'undefined'), '');
    return str;
  }
  static String cleanString(string){
    string = string.trim();
    string = string.replaceAll(RegExp(r' '), '-');
    string = string.replaceAll(RegExp(r'[^A-Za-z0-9\-]'), '');
    string = string.replaceAll(RegExp(r'-+'), '-');
    return string;
  }
  static int countItems(mixedVar){
    int count = 0;
    if (mixedVar is Map || mixedVar is List || mixedVar is String)
    {
      count =  mixedVar.length;
    }
    return count;
  }
  static String convertMinsToHrsMins(mins){
    mins = parseInt(mins);
    var h = (mins / 60).floor();
    var m = mins % 60;
    h = h < 10 ? '0' + h.toString() : h;
    m = m < 10 ? '0' + m.toString() : m;
    return "$h:$m";
  }
  static int convertHrsMinsToMins(t){
    var a = t.split(":");
    a = parseInt(a[0]) * 60 + parseInt(a[1]);
    return a;
  }
  static checkPositiveNumber(key, number) {
    Map response = {};
    if (number <= 0) {
      response['status'] = "valid_error";
      response['msg'] = "";
      response['errors'] = {};
      response['errors'][key] = ["Must be postive number"];
      return response;
    }
  }
  static deg2rad(deg)
  {
    return  (double.parse(deg.toString()) * pi) / 180.0;
  }
  static rad2deg(rad)
  {
    return rad * 180 / math.pi;
  }
  static int telFormat(num)
  {
    num = num.toString();
    num = num.replaceAll(RegExp(r'\s'), '');
    num = parseInt(num);
    return num;
  }
  static String trimMobile(num)
  {
    num =  num.toString();
    if(!checkEmpty(num))
    {
      num = checkInt(num);
      num =  num.toString();
      num = num.replaceAll(RegExp(r'\s'), '');
      num = num.replaceAll(RegExp(r'[^0-9]'), '');
      num =  num.toString();
      num = num.trim();
      if(num.length > 10){
        num = num.substring(0,10);
      }
    }
    return num;
  }
  static String prettyMobile(num)
  {
    if (!checkEmpty(num)) {
      num = trimMobile(num);
      num = '0' + '' + num;
    }
    return num;
  }
  static ucwords(String str)
  {
    var returnString = '';
    if(str.length > 0){
      List<String> strs = str.split(' ');
      for(var thisStr in strs)
      {
        returnString += thisStr[0].toUpperCase() + thisStr.substring(1).toLowerCase()+" ";
      }
      returnString = returnString.trim();
      return returnString;
    }else{
      return "";
    }

  }
  static put_space_after_three_char(text)
  {
    if (text.length == 0) {
      return text;
    }
    var buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      var nonZeroIndex = i + 1;
      if (nonZeroIndex % 3 == 0 && nonZeroIndex != text.length) {
        buffer.write(' '); // Replace this with anything you want to put after each 4 numbers
      }
    }
    var string = buffer.toString();
    return string;
  }
  static arr_diff(first,second)
  {
    List<dynamic> difference = first.toSet().difference(second.toSet()).toList();
    return difference;
  }
  static capitalizeFirstLetter(str)
  {
    str = str[0].toUpperCase() + str.substring(1).toLowerCase();
    return str;
  }
  static convert_positive(value)
  {
    return value.abs();
  }
  static storePreorderTime(req, _date)
  {
    var time_interval = _date;
    var now = req.locals.now;
    now = now.substring(0, 10);
    if(!checkEmpty(_date))
    {
      var day = _date.split('||');
      var time = day[0].split(':');
      time = parseFloat(time[0] * 60) + parseFloat(time[1]);
      var time2 = day[1].split(':');
      time2 = parseFloat(time2[0] * 60) + parseFloat(time2[1]);
      time_interval = time2 - time;
    }
    return time_interval;
  }
  static storePreorderTimeStatus(_date)
  {
    if(!checkEmpty(_date)){
      return 'Yes';
    }else{
      return 'No';
    }
  }
  static storePreorderStartTime(_date)
  {
    if (!checkEmpty(_date)) {
      var day = _date.split('||');
      var time = day[0];
      return time;
    }
    return _date;
  }
  static storePreorderCloseTime(_date)
  {
    if (!checkEmpty(_date)) {
      var day = _date.split('||');
      var time = day[day.length - 1];
      return time;
    }
    return _date;
  }
  static storePreorderFormat(req, data)
  {
    var store_preorder_Monday = data.store_preorder_Monday;
    var store_preorder_Tuesday = data.store_preorder_Tuesday;
    var store_preorder_Wednesday = data.store_preorder_Wednesday;
    var store_preorder_Thursday = data.store_preorder_Thursday;
    var store_preorder_Friday = data.store_preorder_Friday;
    var store_preorder_Saturday = data.store_preorder_Saturday;
    var store_preorder_Sunday = data.store_preorder_Sunday;

    data.store_preorder_Monday_Status = storePreorderTimeStatus(store_preorder_Monday);
    data.store_preorder_Time_interval_Monday = storePreorderTime(req, store_preorder_Monday);
    data.store_preorder_Open_time_Monday = storePreorderStartTime(store_preorder_Monday);
    data.store_preorder_Close_time_Monday = storePreorderCloseTime(store_preorder_Monday);

    data.store_preorder_Tuesday_Status = storePreorderTimeStatus(store_preorder_Tuesday);
    data.store_preorder_Time_interval_Tuesday = storePreorderTime(req, store_preorder_Tuesday);
    data.store_preorder_Open_time_Tuesday = storePreorderStartTime(store_preorder_Tuesday);
    data.store_preorder_Close_time_Tuesday = storePreorderCloseTime(store_preorder_Tuesday);

    data.store_preorder_Wednesday_Status = storePreorderTimeStatus(store_preorder_Wednesday);
    data.store_preorder_Time_interval_Wednesday = storePreorderTime(req, store_preorder_Wednesday);
    data.store_preorder_Open_time_Wednesday = storePreorderStartTime(store_preorder_Wednesday);
    data.store_preorder_Close_time_Wednesday = storePreorderCloseTime(store_preorder_Wednesday);

    data.store_preorder_Thursday_Status = storePreorderTimeStatus(store_preorder_Thursday);
    data.store_preorder_Time_interval_Thursday = storePreorderTime(req, store_preorder_Thursday);
    data.store_preorder_Open_time_Thursday = storePreorderStartTime(store_preorder_Thursday);
    data.store_preorder_Close_time_Thursday = storePreorderCloseTime(store_preorder_Thursday);

    data.store_preorder_Friday_Status = storePreorderTimeStatus(store_preorder_Friday);
    data.store_preorder_Time_interval_Friday = storePreorderTime(req, store_preorder_Friday);
    data.store_preorder_Open_time_Friday = storePreorderStartTime(store_preorder_Friday);
    data.store_preorder_Close_time_Friday = storePreorderCloseTime(store_preorder_Friday);

    data.store_preorder_Saturday_Status = storePreorderTimeStatus(store_preorder_Saturday);
    data.store_preorder_Time_interval_Saturday = storePreorderTime(req, store_preorder_Saturday);
    data.store_preorder_Open_time_Saturday = storePreorderStartTime(store_preorder_Saturday);
    data.store_preorder_Close_time_Saturday = storePreorderCloseTime(store_preorder_Saturday);

    data.store_preorder_Sunday_Status = storePreorderTimeStatus(store_preorder_Sunday);
    data.store_preorder_Time_interval_Sunday = storePreorderTime(req, store_preorder_Sunday);
    data.store_preorder_Open_time_Sunday = storePreorderStartTime(store_preorder_Sunday);
    data.store_preorder_Close_time_Sunday = storePreorderCloseTime(store_preorder_Sunday);
    return data;
  }
  static cacheCdn()
  {
    var path = "https://cdn.dineorder.com";
    //$path = "https://res.cloudinary.com/redoq/raw/upload";
    return path;
  }
  static decryptlara(encrypted)
  {
    //try{
    final key = encrypt.Key.fromUtf8('12457145874588881245714587458888');
    final iv = encrypt.IV.fromLength(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc));

    final decrypted = encrypter.decrypt(encrypted, iv: iv);
    return decrypted;
    //} catch(err) { return ''; }
  }
  static encryptlara(plainText)
  {
    // try{
    final key = encrypt.Key.fromUtf8('yxfH1u79cNvSCdRVTtLxnz0V+gtmUiuI');
    final iv = encrypt.IV.fromLength(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc));

    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return encrypted.base16;

    // } catch(err) { return ''; }
  }
  static clearPostcodeString(string)
  {
    var str = '';
    if (!checkEmpty(string)) {
      string = string + '';
      string = string.trim();
      string = string.replaceAll(RegExp(r' '), '-');
      string = string.replaceAll(RegExp(r'[^A-Za-z0-9\-]'), '');
      string = string.replaceAll(RegExp(r'-+'), '');
      string = string.toUpperCase();
      string = string.trim();
      str = string;
    }
    return str;
  }
  static get_month_short_code(monthnumber) {
    var monthArray = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return monthArray[monthnumber];
  }
  static get_formatted_datetime(req, dateString) {
    var tempDateString = "";
    var tempDate = Carbon.format(dateString, "d");
    var tempMonth = Carbon.format(dateString, "M");
    tempMonth = get_month_short_code(parseInt(tempMonth) - 1);
    var tempYear = Carbon.format(dateString, "Y");
    var tempTime = Carbon.format(dateString, "hh:mm a");
    tempDateString += tempDate + " " + tempMonth;
    var tempCurrentYear = Carbon.format(Carbon.now(req), "Y");
    if (tempCurrentYear != tempYear) { tempDateString += " " + tempYear; }
    tempDateString += " " + tempTime;
    return tempDateString;
  }
  static get_formatted_duetime (req, dateString) {
    var tempDateString = "";
    tempDateString = Carbon.format(dateString, "hh:mm a");
    return tempDateString;
  }
  static strFormat (str) {
    str = str.toString();
    return str;
  }
  static createUnderlineString (print_paper_width) {
    var underlineString = '';
    if (print_paper_width == 58) {
      underlineString = "________________________________";
    } else {
      underlineString = "________________________________________________";
    }
    return underlineString;
  }
  static addSpaceIntoString (thestring, numSpace, position) {
    var returnString = "";
    var spaceGap = "";
    if (checkEmpty(thestring)) {
      for (var x = 1; x <= numSpace; x++) {
        spaceGap += " ";
      }
    }
    if (position == "start") {
      returnString = spaceGap + thestring;
    } else if (position == "end") {
      returnString = thestring + spaceGap;
    }
    return returnString;
  }
  static maskTelephone (str) {
    if (checkEmpty(str)) {
      return '';
    }
    str = str.toString();
    str = str.substring(0, str.length -4);
    str = str+"XXXX";
    return str;
  }
  static maskEmail (str) {
    if (checkEmpty(str)) {
      return '';
    }
    str = str.toString();
    var emailstr = str.split('@');
    if (checkEmpty(emailstr) || checkEmpty(emailstr[0]) || checkEmpty(emailstr[1])) {
      return str;
    }
    var str1 = emailstr[0].substring(0, emailstr[0].length - 4);
    str1 = str1+"XXXX";
    str = str1 + '@' + emailstr[1];
    return str;
  }
  static successApiResponse (req, res, response) {
    if (checkEmpty(req.locals.apptech) && req.locals.apptech == 'fpos') {
      response = nestedObjToStr(req, response);
    }
    return res.status(200).json(response);
  }
  static nestedObjToStr (req, objData) async {
    if (checkEmpty(objData)) {
      return objData;
    }
    var resObj = {};
    resObj = await nestedObjToStrRec(req, objData);
    return resObj;
  }
  static nestedObjToStrRec (req, objData) async {
    if (checkEmpty(objData)) {
      if (objData is List || objData is Map) {
        return objData;
      }
      return objData.toString();
    }

    if (objData is Map) {
      objData.forEach((k,v) async => objData[k] = await nestedObjToStrRec(req, objData[k]));
    } else {
      objData = objData.toString();
    }
    return objData;
  }
  static formatBasketCharges (req, storedetails, basketdata) {
    List pos_basket_Charges = [];
    Map<String,dynamic> dataType = {};
    if (Utility.checkFloat(basketdata["pos_basket_Sub_Total"].toString()) > 0) {
      dataType = {};
      dataType['label'] = "Sub Total";
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          Utility.formatTotal(Utility.checkFloat(basketdata["pos_basket_Sub_Total"]));
      pos_basket_Charges.add(dataType);
    }

    var basketCoupon = Utility.checkFloat(basketdata["pos_basket_Default_Discount"]) +
        Utility.checkFloat(basketdata["pos_basket_Manual_Discount"]);

    if (Utility.checkFloat(basketCoupon) > 0) {
      dataType = {};
      dataType['label'] = "Coupon";
      if (!Utility.checkEmpty(basketdata["store_coupon_Code"])) {
        dataType['label'] += " (" + basketdata["store_coupon_Code"] + ")";
      }
      dataType['value'] = "-" +
          storedetails["store_Currency"] +
          "" +
          formatTotal(checkFloat(basketCoupon));
      pos_basket_Charges.add(dataType);
    }

    if (checkFloat(basketdata["pos_basket_Packaging_Amount"]) > 0) {
      dataType = {};
      dataType['label'] = "Packaging Amount";
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          formatTotal(checkFloat(basketdata["pos_basket_Packaging_Amount"]));
      pos_basket_Charges.add(dataType);
    }

    if (checkFloat(basketdata["pos_basket_Minimum_Amount"]) > 0) {
      dataType = {};
      dataType['label'] = basketdata["pos_basket_Minimum_Label"];
      if (checkEmpty(dataType['label'])) {
        dataType['label'] = "Minimum" + basketdata["pos_basket_Delivery_Type"];
      }
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          formatTotal(checkFloat(basketdata["pos_basket_Minimum_Amount"]));
      pos_basket_Charges.add(dataType);
    }

    if (checkFloat(basketdata["pos_basket_Default_Price_Amount"]) > 0) {
      dataType = {};
      dataType['label'] = basketdata["pos_basket_Default_Price_Label"];
      if (checkEmpty(dataType['label'])) {
        dataType['label'] = basketdata["pos_basket_Delivery_Type"] + "Charge";
      }
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          formatTotal(checkFloat(basketdata["pos_basket_Default_Price_Amount"]));
      pos_basket_Charges.add(dataType);
    }

    if (checkFloat(basketdata["pos_basket_Delivery_Amount"]) > 0) {
      dataType = {};
      dataType['label'] = basketdata["pos_basket_Delivery_Label"];
      if (checkEmpty(dataType['label'])) {
        dataType['label'] = basketdata["pos_basket_Delivery_Type"] + "Charge";
      }
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          Utility.formatTotal(Utility.checkFloat(basketdata["pos_basket_Delivery_Amount"]));
      pos_basket_Charges.add(dataType);
    }

    if (basketdata["pos_basket_Delivery_Type"] == 'Delivery') {
      dataType = {};
      dataType['label'] = "Delivery Distance";
      dataType['value'] =
          Utility.formatTotal(Utility.checkFloat(basketdata["pos_basket_Delivery_Amount"])) +
              " " +
              storedetails["store_Distance_Unit"];
      pos_basket_Charges.add(dataType);
    }
    // print(!Utility.checkEmpty(basketdata["pos_basket_Tax_Data"]));
    if (!Utility.checkEmpty(basketdata["pos_basket_Tax_Data"]) ) {
      // print(basketdata["pos_basket_Tax_Data"]);
      for (var t in basketdata["pos_basket_Tax_Data"]) {
        var finalTaxData = t;
        dataType = {};
        dataType['label'] = finalTaxData["name"];
        dataType['value'] = storedetails["store_Currency"] +
            "" +
            Utility.formatTotal(Utility.checkFloat(finalTaxData["value"]));
        pos_basket_Charges.add(dataType);
      }
    }

    if (Utility.checkFloat(basketdata["pos_basket_Payment_Amount"]) > 0) {
      dataType = {};
      dataType['label'] = basketdata["pos_basket_Payment_Label"];
      if (checkEmpty(dataType['label'])) {
        dataType['label'] = "Service Charge";
      }
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          Utility.formatTotal(Utility.checkFloat(basketdata["pos_basket_Payment_Amount"]));
      pos_basket_Charges.add(dataType);
    }

    if (Utility.checkFloat(basketdata["pos_basket_Weather_Surcharge_Amount"]) > 0) {
      dataType = {};
      dataType['label'] = basketdata["pos_basket_Weather_Surcharge_Label"];
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          Utility.formatTotal(
              Utility.checkFloat(basketdata["pos_basket_Weather_Surcharge_Amount"]));
      pos_basket_Charges.add(dataType);
    }

    if (Utility.checkFloat(basketdata["pos_basket_Tip_Amount"]) > 0) {
      dataType = {};
      dataType['label'] = basketdata["pos_basket_Tip_Label"];
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          Utility.formatTotal(Utility.checkFloat(basketdata["pos_basket_Tip_Amount"]));
      pos_basket_Charges.add(dataType);
    }
    // print(basketdata["pos_basket_Tax_Data"]);
    // print("]]]]");
    if (Utility.checkFloat(basketdata["pos_basket_Point_Amount"]) > 0 &&
        !checkEmpty(basketdata["pos_basket_Point_Applied"])) {
      dataType = {};
      dataType['label'] = basketdata["pos_basket_Point_Label"];
      if (checkEmpty(dataType['label'])) {
        dataType['label'] = "Loyalty Points";
      }
      dataType['value'] = storedetails["store_Currency"] +
          "" +
          formatTotal(Utility.checkFloat(basketdata["pos_basket_Point_Amount"]));
      pos_basket_Charges.add(dataType);
    }

    basketdata["pos_basket_Charges"] = pos_basket_Charges;
    return pos_basket_Charges;

  }

  static objToPluck(obj, key, val) {
    var objarr = {};
    for (var k in obj) {
      if (key == '') {
        objarr[k] = k[val];
      } else {
        objarr[k[key]] = k[val];
      }
    }
    return objarr;
  }

  static Map<dynamic, dynamic> objToPluckNew(List<Map<String, dynamic>> result, String key, String val) {
    var objarr = {};
    for (var k in result) {
      if (key == '') {
        objarr[k] = k[val];
      } else {
        objarr[k[key]] = k[val];
      }
    }
    return objarr;
  }

  static parseFromUntillDate(req, curtime) {
    var now = req['locals']['now'];
    var storedetails = req['locals']['storedetails'];

    var openTime = '';
    var closeTime = '';
    now = curtime;
    var optime = curtime;
    print('curStartDay $curtime');
    var ytrday = Carbon.yesterday(req);
    var tomorrow = Carbon.tomorrow(req);
    var optimeDate = optime;
    var optimeStartCheck = Carbon.format(optime, 'yyyy-MM-dd 00:00:00');
    var optimeCloseCheck = Carbon.format(optime, 'yyyy-MM-dd 05:00:00');

    print(optimeStartCheck);
    print(optimeCloseCheck);
    if (Carbon.isGreaterOrEqual(now, optimeStartCheck) && Carbon.isLessOrEqual(now, optimeCloseCheck)) {
      optimeStartCheck = Carbon.format(ytrday, 'yyyy-MM-dd 05:00:00');
      optimeCloseCheck = Carbon.format(now, 'yyyy-MM-dd 05:00:00');
    } else {
      optimeStartCheck = Carbon.format(now, 'yyyy-MM-dd 05:00:00');
      optimeCloseCheck = Carbon.format(tomorrow, 'yyyy-MM-dd 05:00:00');
    }
    openTime = optimeStartCheck;
    closeTime = optimeCloseCheck;
    var curTimeData = {};
    curTimeData['from'] = openTime;
    curTimeData['untill'] = closeTime;

    return curTimeData;
  }

  static List objToPluckArr(obj, val) {
    List objarr = [];
    for (var k in obj) {
      objarr.add(k[val]);
    }
    return objarr;
  }

  static List<dynamic> objToPluckArray(List<Map<String, dynamic>> result,String val) {
    var returnData=[];
    for(var data in result ){
      returnData.add(data[val]);
    }
    return returnData;
  }
  static objectLast(Map obj) {
    return obj.values.last;
  }
  static int objectSize(Map obj) {
    return obj.keys.length;
  }
  static getKeyByValue(object, needValue) {
    MapEntry? entry = object.entries.firstWhere(
            (element) => element.value == needValue,
        orElse: () => MapEntry("", ""));
    if (entry != null) {

    }
  }
  static arrayFlatten(items) {
    var data = [];
    for (var item in items) {
      if (item.runtimeType == int) {
        data.add(item);
      } else if (checkIfMap(item)) {
        for (var j in item.keys) {
          data.add(item[j]);
        }
      }
    }
    return data;
  }
  static checkIfMap(value) {
    if (value.toString()[0] == "{" &&
        value.toString()[value.toString().length - 1] == "}") {
      return true;
    } else {
      return false;
    }
  }
  static removeTimeFromDate(DateTime dt) {
    String newDate = DateFormat("yyyy-MM-dd").format(dt);
    return newDate;
  }
  static objToArr(Map obj) {
    List objarr = [];
    for (var k in obj.keys) {
      objarr.add(obj[k]);
    }
    return objarr;
  }
  static objToString(Map obj) {
    String str = "";
    for (var item in obj.keys) {
      str = str + obj[item] + ", ";
    }
    return str;
  }
  static prepareObjectForWhereIn(Map obj) {
    List array = [];
    for (var key in obj.keys) {
      array.add(obj[key]);
    }
    return array;
  }
  static NHis(mydate){
    var days = {
      'Monday': '1',
      'Tuesday': '2',
      'Wednesday': '3',
      'Thursday': '4',
      'Friday': '5',
      'Saturday': '6',
      'Sunday': '7'
    };
    var weekNumber = days[Carbon.format(mydate,'EEEE')];
    var hours = Carbon.format(mydate,'hh');
    var minutes = Carbon.format(mydate,'mm');
    var seconds = Carbon.format(mydate,'ss');
    return weekNumber.toString() + hours.toString() + minutes.toString() + seconds.toString();
  }
  // static getPrettyDueTime(minutes){
  //   logPrint("minutes ${ getTypeName(minutes)} $minutes");
  //   String val = "";
  //   if (minutes == 0) {
  //     val = minutes.toString();
  //   } else if (minutes <= 60) {
  //     val = minutes.toString() + " Minutes";
  //   } else if (minutes <= 1440) {
  //     val = (minutes / 60).floor().toString() + " Hour";
  //   } else if (minutes <= 10080) {
  //     val = (minutes / 1440).floor().toString() + " Day";
  //   } else if (minutes <= 43800) {
  //     val = (minutes / 10080).floor().toString() + " Week";
  //   } else if (minutes <= 525600) {
  //     val = (minutes / 43800).floor().toString() + " Month";
  //   } else if (minutes > 525600) {
  //     val = (minutes / 525600).floor().toString() + " Year";
  //   } else {
  //     val = minutes.toString() + " Minutes";
  //   }

  //   return val;
  // }

  static array_keys(datas){
    List a = [];
    for (var key in datas.keys) {
      a.add(key);
    }
    return a;
  }
  static leftRightAligner (quantity, name, appDeviceType, max_characters) {
    quantity = quantity.trim();
    name = name.trim();

    var paperSize = max_characters.paper_linesize;
    var quantitySize = max_characters.product_qty;
    var nameSize = max_characters.product_name;

    var quantityGap = "";
    var nameGap = "";
    var finalData = "";

    List finalQuantity = [];
    List finalName = [];
    List finalString = [];

    //qty start
    var lopperForQuantity = quantitySize - quantity.length;
    for (var x = 0; x < lopperForQuantity; x++) {
      quantityGap = quantityGap + " ";
    }
    finalQuantity.add(quantity + quantityGap);
    //qty end

    //name start
    if (name.length <= nameSize) {
      var lopperForName = nameSize - name.length;
      if (lopperForName > 0) {
        for (var x = 0; x < lopperForName; x++) {
          nameGap = nameGap + " ";
        }
      }
      finalData += nameGap + name;
      finalName.add(finalData);
    }
    else {
      var tempNameArray = name.split(" ");
      var eachNameLine = "";
      for (var a = 0; a < tempNameArray.length; a++) {
        if (!checkEmpty(tempNameArray[a])) {
          var aditionFutureCount = 0;
          if (checkEmpty(eachNameLine)) {
            aditionFutureCount = parseInt(eachNameLine.length) + parseInt(tempNameArray[a].length);
          } else {
            aditionFutureCount = parseInt(eachNameLine.length) + 1 + parseInt(tempNameArray[a].length);
          }

          if (aditionFutureCount <= (nameSize - 1)) // this loop word can be added
              {
            if (!checkEmpty(eachNameLine)) { eachNameLine += " "; }
            eachNameLine += tempNameArray[a];
          } else // this loop word can not be added so push to finalName
              {
            eachNameLine = addSpaceIntoString(eachNameLine, (nameSize - eachNameLine.length), "start");
            finalName.add(eachNameLine);
            eachNameLine = "";
            eachNameLine += tempNameArray[a];
          }

          if (a == tempNameArray.length - 1 && !checkEmpty(eachNameLine)) {
            eachNameLine = addSpaceIntoString(eachNameLine, (nameSize - eachNameLine.length), "start");
            finalName.add(eachNameLine);
          }

        }
      }
    }
    //name end



    var makeData = "";
    for (var x = 0; x < finalName.length; x++) {
      makeData = "";
      if (x == 0) {
        makeData = finalQuantity[x] + " " + finalName[x];
      }
      else {
        for (var y = 1; y <= quantitySize; y++) {
          makeData += " ";
        }

        makeData += finalName[x];
        var nameSpaceCount = nameSize - finalName[x].length;
        for (var z = 1; z <= nameSpaceCount; z++) {
          makeData += " ";
        }
      }
      finalString.add(makeData);
    }
    return finalString;
  }
  static productAligner (quantity, name, price, appDeviceType, max_characters) {
    quantity = quantity.trim();
    name = name.trim();
    price = price.trim();

    var paperSize = max_characters.paper_linesize;
    var quantitySize = max_characters.product_qty;
    var nameSize = max_characters.product_name;
    var priceSize = max_characters.product_price;

    var quantityGap = "";
    var nameGap = "";
    var priceGap = "";
    var finalData = "";

    List finalQuantity = [];
    List finalName = [];
    List finalPrice = [];
    List finalString = [];

    //qty start
    var lopperForQuantity = quantitySize - quantity.length;
    for (var x = 0; x < lopperForQuantity; x++) {
      quantityGap = quantityGap + " ";
    }
    finalQuantity.add(quantity + quantityGap);
    //qty end

    //name start
    if (name.length <= nameSize) {
      var lopperForName = nameSize - name.length;
      if (lopperForName > 0) {
        for (var x = 0; x < lopperForName; x++) {
          nameGap = nameGap + " ";
        }
      }
      finalData += name + nameGap;
      finalName.add(finalData);
    }
    else {
      var tempNameArray = name.split(" ");
      var eachNameLine = "";
      for (var a = 0; a < tempNameArray.length; a++) {
        if (!checkEmpty(tempNameArray[a])) {
          var aditionFutureCount = 0;
          if (checkEmpty(eachNameLine)) {
            aditionFutureCount = parseInt(eachNameLine.length) + parseInt(tempNameArray[a].length);
          } else {
            aditionFutureCount = parseInt(eachNameLine.length) + 1 + parseInt(tempNameArray[a].length);
          }

          if (aditionFutureCount <= (nameSize - 1)) // this loop word can be added
              {
            if (!checkEmpty(eachNameLine)) { eachNameLine += " "; }
            eachNameLine += tempNameArray[a];
          } else // this loop word can not be added so push to finalName
              {
            eachNameLine = addSpaceIntoString(eachNameLine, (nameSize - eachNameLine.length), "end");
            finalName.add(eachNameLine);
            eachNameLine = "";
            eachNameLine += tempNameArray[a];
          }

          if (a == tempNameArray.length - 1 && !checkEmpty(eachNameLine)) {
            eachNameLine = addSpaceIntoString(eachNameLine, (nameSize - eachNameLine.length), "end");
            finalName.add(eachNameLine);
          }

        }
      }
    }
    //name end

    //price start
    var lopperForPrice = priceSize - price.length;
    for (var x = 0; x < lopperForPrice; x++) {
      priceGap = priceGap + " ";
    }
    finalPrice.add(priceGap + price);
    //price end

    var makeData = "";
    for (var x = 0; x < finalName.length; x++) {
      makeData = "";
      if (x == 0) {
        makeData = finalQuantity[x] + "" + finalName[x] + "" + finalPrice[x];
      }
      else {
        for (var y = 1; y <= quantitySize; y++) {
          makeData += " ";
        }

        makeData += finalName[x];
        var nameSpaceCount = nameSize - finalName[x].length;
        for (var z = 1; z <= nameSpaceCount; z++) {
          makeData += " ";
        }

        for (var z1 = 1; z1 <= priceSize; z1++) {
          makeData += " ";
        }
      }
      finalString.add(makeData);

    }
    return finalString;
  }
  static number_format(number, decimals, dec_point, thousands_sep)
  {
    return number;
  }

  static String splitUKPostcodeFormat(String str) {
    String finalValue = '';
    String trimstr = str.trim();
    String replace = trimstr.replaceAll(' ', '');

    int length = replace.length;
    if (length >= 4) {
      String last3 = replace.substring(length - 3, length);
      String firstpart = replace.replaceAll(last3, '');
      finalValue = '${firstpart} ${last3}';
    }
    return finalValue;
  }

  //pending
  static sendExtComApi (req, apiObj) async {
    var product_Id = 0;
    if (!checkEmpty(req['locals']['storedetails'])) {
      product_Id = parseInt(req['locals']['storedetails']['product_Id']);
    }
    var orig = 'DineOrder';
    Map dataObj = {};
    Map dataApiObj = {};
    dataApiObj['inputData'] = {};
    if (checkEmpty(apiObj['orig']) && !checkEmpty(req['locals']['storedetails'])) {
      orig = req['locals']['storedetails']['store_Sms_Sender_Id'];
      if (checkEmpty(orig)) {
        orig = req['locals']['storedetails']['store_Name'].replace(" ", "").toUpperCase();
      }
      if (apiObj['media'] == 'voice') {
        orig = req['locals']['storedetails']['store_Name'].replace(" ", "").toUpperCase();
      }
      print(orig);
      print('org name and length.. ${orig.length}');
      if (orig.length > 11) {
        orig = orig.substring(0, 11);
      }
    }
    if (orig == 'DineOrder' && !checkEmpty(apiObj['orig'])) {
      if (apiObj['orig'].length > 11) {

      }
      orig = apiObj['orig'].substr(0, 11);
    }

    if (apiObj['media'] == 'voice') {
      Map data = {};
      data['medium'] = 'voice';
      data['provider'] = apiObj['provider'];
      List events = [];
      Map event = {};
      if (checkEmpty(apiObj['type'])) {
        apiObj.type = 'otp';
      }
      event['to'] = apiObj['to'];
      event['text'] = apiObj['text'];
      event['type'] = apiObj['type'];
      event['orig'] = orig;
      events.add(event);
      data['events'] = events;
      dataObj = data;
    } else if (apiObj['media'] == 'sms') {
      Map data = {};
      data['medium'] = 'sms';
      data['provider'] = apiObj['provider'];
      List events = [];
      Map event = {};
      event['to'] = apiObj['to'];
      event['msg'] = apiObj['text'];
      event['orig'] = orig;
      events.add(event);
      data['events'] = events;
      dataObj = data;
    } else if (apiObj['media'] == 'email') {
      var data = {};
      data['medium'] = 'email';
      data['provider'] = apiObj['provider'];
      List events = [];
      Map event = {};
      event['to'] = apiObj['to'];
      event['subject'] = apiObj['subject'];
      event['body'] = apiObj['body'];
      event['type'] = apiObj['type'];
      events.add(event);
      data['events'] = events;
      dataObj = data;
    } else if (apiObj['media'] == 'socket') {
      Map data = {};
      data['medium'] = 'socket';
      data['provider'] = apiObj['provider'];
      data['channel'] = apiObj['channel'];
      data['events'] = apiObj['events'];
      dataApiObj['inputData']['channel'] = apiObj['channel'];
      dataObj = data;
      dataObj = await nestedObjToStr(req, dataObj);
    }
    if (!checkEmpty(dataObj)) {
      dataApiObj['inputData']['product_Id'] = product_Id;
      dataApiObj['inputData']['com_Product'] = req['locals']['appService'];
      dataApiObj['inputData']['com_Medium'] = dataObj['medium'];
      dataApiObj['inputData']['com_Provider'] = apiObj['provider'];
      dataApiObj['inputData']['events'] = dataObj['events'];
      Map header = {
        //"authkey": Constants.vals.auth_key
      };
      var method = "POST";
      //var url = Constants.vals.apiurl.microservice + "/extapi/media/" + apiObj.media;


      var apiobjto = "";
      if (!checkEmpty(apiObj['to'])) {
        apiobjto = apiObj['to'];
      }
      var apiObjtype = "";
      if (!checkEmpty(apiObj['type'])) {
        apiObjtype = apiObj['type'];
      }


      var comlogObj = {};
      comlogObj['comslog_Product'] = req['locals']['appService']; // webservice/dineservice/jumpservice
      comlogObj['product_Id'] = product_Id; // store product Id
      comlogObj['comslog_Medium'] = dataObj['medium']; // sms/email/pusher
      comlogObj['comslog_Provider'] = apiObj['provider']; // medium_Name
      comlogObj['comslog_Request_Body'] = dataApiObj;
      comlogObj['comslog_Request_Type'] = apiObjtype;
      comlogObj['comslog_To'] = apiobjto;
      comlogObj['comslog_Ip'] = req['locals']['clientIp'];
      comlogObj['comslog_Status'] = 'Queue';
      comlogObj['created_at'] = req['locals']['now'];
      try {
        //Constants.vals.mongodbconn[Constants.vals.commonDB].model("comslog")(comlogObj).save();
      } catch (e) {

      }




      //pending
      //curl_api_content(url, method, header, JSON.stringify(dataApiObj));




      if (apiObj['media'] == 'sms' && !checkEmpty(req['locals']['storedetails'])) {
        Map params = {};
        params['store_Id'] = req['locals']['storedetails']['store_Id'];
        params['pos_sms_single_history_Text'] = apiObj['text'];
        params['pos_sms_single_history_Date'] = req['locals']['now'];
        params['pos_sms_single_history_Number'] = apiObj['to'];
        //pending
        //dbquery.insertSingle(req, req.locals.ssip, 'pos_sms_single_history', params);
      }
    }
  }

  static Map<String, dynamic> getUpdateQueryAndData(Map<String, dynamic> map, String tableName) {
    // print(map);
    List<String> mapKeys = [];
    List<String> mapQuestion = [];
    List<dynamic> dataList = [];
    Map<String, dynamic> mapFinal = {};
    map.keys.forEach((key) {
      mapKeys.add('$key = ?');
      // mapQuestion.add('?');
      dataList.add(map[key]);
      //print(key);
    });

    String queryComma = mapKeys.join(',');
    String questionComma = mapQuestion.join(',');
    String query = 'update $tableName set $queryComma ';
    mapFinal['query'] = query;
    mapFinal['data'] = dataList;
    return mapFinal;
  }

  static getDistanceFromLatLon ( lat1,  lon1,  lat2,  lon2,  unit) {
    if ((lat1 == lat2) && (lon1 == lon2)) {
      return 0;
    } else {
      var radlat1 = math.pi * lat1 / 180;
      var radlat2 = math.pi * lat2 / 180;
      var theta = lon1 - lon2;
      var radtheta = math.pi * theta / 180;
      var dist = math.sin(radlat1) * math.sin(radlat2) + math.cos(radlat1) * math.cos(radlat2) * math.cos(radtheta);
      if (dist > 1) {
        dist = 1;
      }
      dist = math.acos(dist);
      dist = dist * 180 / math.pi;
      dist = dist * 60 * 1.1515;
      if (unit == "K") { dist = dist * 1.609344; }
      if (unit == "N") { dist = dist * 0.8684; }
      return dist;
    }
  }
  static formatGetReportDate (now, fromdate, untildate) {
    Map<String, dynamic> response = {};
    //console.log('before - ', fromdate, ' ====== ', untildate);
    if (DateTime.parse(fromdate).isAtSameMomentAs(DateTime.parse(untildate))) {
      // fromdate = Carbon.parse(fromdate);
      var dayfromdate = Carbon.format(fromdate, 'yyyy-MM-dd');
      // var daynow = Carbon.format(now, 'YYYY-MM-DD');
      // print('dmnddkn cani//////');
      // if (dayfromdate == daynow) {
      //     fromdate = utility.carbon.parse(dayfromdate + " 05:00:00");
      //     untildate = utility.carbon.addDay(fromdate, 1);
      // } else {
      //     fromdate = utility.carbon.addDay(fromdate, -1);
      //     fromdate = utility.carbon.parse(fromdate + " 05:00:00");
      //     untildate = utility.carbon.parse(dayfromdate + " 05:00:00");
      // }

      // fromdate = Carbon.parse(dayfromdate + " 05:00:00");
      fromdate = dayfromdate + " 05:00:00";
      untildate = Carbon.addDay(fromdate, 1);
    }
    // fromdate = Carbon.parse(fromdate);
    // untildate = Carbon.parse(untildate);
    response['fromdate'] = fromdate;
    response['untildate'] = untildate;
    return response;
  }
  static sleep (callback, time) {
    Duration timeDelay = Duration(milliseconds: time);
    Timer(timeDelay, callback);
    return 0;
  }
}

class Constants {
  static String tz = 'en_GB';
}

class Carbon {
  static String MY_TIME_ZONE = 'Europe/London';
  static DateTime CurrentTimeNow() {
    tz.initializeTimeZones();
    var london = tz.getLocation(MY_TIME_ZONE);
    var now = tz.TZDateTime.now(london);
    //print(now.toString());
    // print(now.timeZoneOffset);
    //  print(now.timeZoneName);

    String dateTimeNow = now.toString();
    DateTime dateTime = DateFormat("yyyy-MM-dd HH:mm:ss").parse(dateTimeNow);
    //print(dateTime.toString());
    // print(dateTime.timeZoneOffset);
    // print(dateTime.timeZoneName);
    return dateTime;
  }

  static String now(req) {
    final DateTime now = CurrentTimeNow();
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    final String formatted = formatter.format(now);
    return formatted;
  }

  static DateTime parse(date) {
    DateTime parseDt = DateTime.parse(date);
    return parseDt;
  }

  static String tomorrow(req) {
    final DateTime now = CurrentTimeNow();
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    var tomorrow = now.add(Duration(days: 1));
    final String formatted = formatter.format(tomorrow);
    return formatted;
  }

  static String yesterday(req) {
    print('Carbon.yesterday(req) called');
    final DateTime now = CurrentTimeNow();
    print('DateTime $DateTime');
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    var yesterday = now.add(Duration(days: -1));
    final String formatted = formatter.format(yesterday);
    return formatted;
  }

  static String format(date,format) {
    final DateTime parseDt = DateTime.parse(date);
    final DateFormat formatter = DateFormat(format);
    final String formatted = formatter.format(parseDt);
    return formatted;
  }

  static int strtotime(date) {
    final DateTime parseDt = DateTime.parse(date);
    var formatted = parseDt.millisecondsSinceEpoch;
    return formatted;
  }

  static String addDay(date, day) {
    final DateTime parseDt = DateTime.parse(date);
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    var tomorrow = parseDt.add(Duration(days: day));
    final String formatted = formatter.format(tomorrow);
    return formatted;
  }
  static String subDay(date, day) {
    final DateTime parseDt = DateTime.parse(date);
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    var tomorrow = parseDt.add(Duration(days: -day));
    final String formatted = formatter.format(tomorrow);
    return formatted;
  }

  static String addMinutes(date, minutes) {
    final DateTime parseDt = DateTime.parse(date);
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    var tomorrow = parseDt.add(Duration(minutes: minutes));
    final String formatted = formatter.format(tomorrow);
    return formatted;
  }

  static bool isGreater(date1, date2) {
    final DateTime parseDt1 = DateTime.parse(date1);
    final DateTime parseDt2 = DateTime.parse(date2);
    return parseDt1.isAfter(parseDt2);
  }

  static bool isLess(date1, date2) {
    if (Utility.checkEmpty(date1)) {
      return true;
    }
    final DateTime parseDt1 = DateTime.parse(date1);
    final DateTime parseDt2 = DateTime.parse(date2);
    return parseDt1.isBefore(parseDt2);
  }

  static bool isGreaterOrEqual(date1, date2) {
    final DateTime parseDt1 = DateTime.parse(date1);
    final DateTime parseDt2 = DateTime.parse(date2);
    if(parseDt1.isAfter(parseDt2) || !parseDt1.isBefore(parseDt2))
    {
      return true;
    }else{
      return false;
    }
  }

  static bool isLessOrEqual(date1, date2) {
    final DateTime parseDt1 = DateTime.parse(date1);
    final DateTime parseDt2 = DateTime.parse(date2);
    if(parseDt1.isBefore(parseDt2) || !parseDt1.isAfter(parseDt2))
    {
      return true;
    }else{
      return false;
    }
  }

  // to get the difference between two times add current date with the time and then get the difference
  static dynamic difference(start, end, unit) {

    final DateTime parseDt1 = DateTime.parse(start);
    final DateTime parseDt2 = DateTime.parse(end);
    var diffDt = parseDt1.difference(parseDt2);

    Object difference;
    if(unit=='second'){
      difference = diffDt.inSeconds;
    }else if(unit=='minute'){
      difference = diffDt.inMinutes;
    }else if(unit=='hour'){
      difference = diffDt.inHours;
    }else if(unit=='day'){
      difference = diffDt.inDays;
    } else{
      difference = diffDt;
    }
    return difference;
  }

  static timeDiffernce(start_time, end_time) {
    start_time = start_time.toString().substring(11, 19);

    start_time = start_time.toString().split(':');

    end_time = end_time.toString().substring(11, 19);
    end_time = end_time.toString().split(':');
    start_time = Utility.parseInt(start_time[0]) * 60 * 60 + Utility.parseInt(start_time[1]) * 60 + Utility.parseInt(start_time[2]);
    end_time = Utility.parseInt(end_time[0]) * 60 * 60 + Utility.parseInt(end_time[1]) * 60 + Utility.parseInt(end_time[2]);
    var due_time = end_time - start_time;
    due_time = (due_time / 60).floor();

    return due_time;
  }
  static timeDiffernceFormat(start, end, unit) {

  }
  static dayNumber(date) {
    var days = {
      'Monday': '1',
      'Tuesday': '2',
      'Wednesday': '3',
      'Thursday': '4',
      'Friday': '5',
      'Saturday': '6',
      'Sunday': '7'
    };
    var weekNumber = days[format(date,'EEEE')];
    return weekNumber;
  }
  static dayName(date) {
    return format(date,'EEEE');
  }
  static String subHours(date, hours) {
    final DateTime parseDt = DateTime.parse(date);
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    var tomorrow = parseDt.subtract(Duration(hours: hours));
    final String formatted = formatter.format(tomorrow);
    return formatted;
  }
}
// ICU Name                   Skeleton
// --------                   --------
// DAY                          d
// ABBR_WEEKDAY                 E
// WEEKDAY                      EEEE
// ABBR_STANDALONE_MONTH        LLL
// STANDALONE_MONTH             LLLL
// NUM_MONTH                    M
// NUM_MONTH_DAY                Md
// NUM_MONTH_WEEKDAY_DAY        MEd
// ABBR_MONTH                   MMM
// ABBR_MONTH_DAY               MMMd
// ABBR_MONTH_WEEKDAY_DAY       MMMEd
// MONTH                        MMMM
// MONTH_DAY                    MMMMd
// MONTH_WEEKDAY_DAY            MMMMEEEEd
// ABBR_QUARTER                 QQQ
// QUARTER                      QQQQ
// YEAR                         y
// YEAR_NUM_MONTH               yM
// YEAR_NUM_MONTH_DAY           yMd
// YEAR_NUM_MONTH_WEEKDAY_DAY   yMEd
// YEAR_ABBR_MONTH              yMMM
// YEAR_ABBR_MONTH_DAY          yMMMd
// YEAR_ABBR_MONTH_WEEKDAY_DAY  yMMMEd
// YEAR_MONTH                   yMMMM
// YEAR_MONTH_DAY               yMMMMd
// YEAR_MONTH_WEEKDAY_DAY       yMMMMEEEEd
// YEAR_ABBR_QUARTER            yQQQ
// YEAR_QUARTER                 yQQQQ
// HOUR24                       H
// HOUR24_MINUTE                Hm
// HOUR24_MINUTE_SECOND         Hms
// HOUR                         j
// HOUR_MINUTE                  jm
// HOUR_MINUTE_SECOND           jms
// HOUR_MINUTE_GENERIC_TZ       jmv
// HOUR_MINUTE_TZ               jmz
// HOUR_GENERIC_TZ              jv
// HOUR_TZ                      jz
// MINUTE                       m
// MINUTE_SECOND                ms
// SECOND                       s
// MERIDIEM                     a




BoxDecoration containerDecoration({
  Color bgColor = Colors.white,
  String imagePath = "",
  Gradient? gradient,
  bool isBorder=true,
  bool hasOutline = false,
  double radious=5,

}) {
  return BoxDecoration(
    color: bgColor,
    gradient:gradient ,
    borderRadius:isBorder? BorderRadius.all(Radius.circular(radious)):null,
    /* boxShadow: [
      BoxShadow(
        color: Colors.grey.shade400,
        blurRadius: 10.0, // soften the shadow
        spreadRadius: -5.0, //extend the shadow
        offset: Offset(
          1.0, // Move to right 10  horizontally
          1.0, // Move to bottom 10 Vertically
        ),
      ),
    ], */
    border: hasOutline? Border.all(
      color: Colors.grey.shade300,
      width: 0.5,
    ) : null,
    image: imagePath != ""
        ? DecorationImage(
      fit: BoxFit.cover,
      image: AssetImage(imagePath),
    )
        : null,
  );
}

String timeFormat(String date){
  // logPrint("date  $date");
  try {
    var inputFormat = DateFormat("yyyy-MM-dd HH:mm:ss.SSS");
    var inputDate = inputFormat.parse(date); // <-- dd/MM 24H format

    var outputFormat = DateFormat('hh:mm a');
    var outputDate = outputFormat.format(inputDate);
    return outputDate;
  }catch(e){
    return"";
  }
}

