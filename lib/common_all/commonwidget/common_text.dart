import 'package:flutter/material.dart';

Text commonText({required String data,double? fontSize,FontWeight? fontWeight}){
  return Text(data,style:TextStyle(fontSize:fontSize,fontWeight:fontWeight ) ,);
}