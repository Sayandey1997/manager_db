import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sql_manager/util/constdata.dart';

showCustomToast( FToast fToast, bool isSuccess, String toastMessage) {
  Widget toast = Container(
    width: 300,
    height: 60,
    padding: EdgeInsets.only(left: 10, right: 10),
    decoration: BoxDecoration(
      color: isSuccess ?greenLight: redLight,
      border: Border.all(
        color:grey100??Colors.grey,
      ),
    ),
    child: Row(
      children: [
        Expanded(
          flex: 11,
          child: Row(
            children: [
              SizedBox(width: 5),
              Flexible(
                child: Text(
                  toastMessage.isEmpty ? 'Something went wrong' : toastMessage,
                  style: TextStyle(
                      // overflow: TextOverflow.ellipsis,
                      ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: InkWell(
            onTap: () {
              fToast.removeCustomToast();
            },
            child:Icon(Icons.close,color: grey),
          ),
        ),
      ],
    ),
  );

  fToast.removeCustomToast();

  fToast.showToast(
    child: toast,
    gravity: ToastGravity.TOP_RIGHT,
    toastDuration: Duration(seconds: 3),
  );
  //debugPrint("the toast was shown is it visible?");
}