import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

 showLoadingDialog(BuildContext context) async {
  return showDialog(
  context: context,
  barrierDismissible: false,
  builder: (BuildContext context) {
  return SizedBox(
   height: 30,
      width: 30,
      child: Center(child: CircularProgressIndicator()));
  },
  );
  }



hideLoding(context){
  return Navigator.pop(context);
}