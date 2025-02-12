import 'package:flutter/material.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';

// class CommonElevatedButton extends StatelessWidget {
//     CommonElevatedButton({Key? key,required void Function()? onPressed,required Widget? child,Color? backgroundColor,Color? foregroundColor}) : super(key: key);
//    void Function()? onPressed;
//     Widget? child;
//     Color? backgroundColor;
//     Color? foregroundColor;
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: onPressed,
//       child: child,
//       style: ElevatedButton.styleFrom(backgroundColor:Color(0xFF0D0D0D),foregroundColor: Color(0xfffffffff)));
//   }
//}
 Widget CommonElevatedButton({required void Function()? onPressed,required Widget? child,Color? backgroundColor,Color? foregroundColor}){
  return ElevatedButton(
      onPressed:onPressed,
      child: child,
      style: ElevatedButton.styleFrom(backgroundColor:backgroundColor,foregroundColor:foregroundColor));
 }
 Widget commonElevatedButtonIcon({required void Function()? onPressed,required Widget icon,required Widget child,Color? backgroundColor,Color? foregroundColor}){
  return ElevatedButton.icon(
      onPressed: onPressed,
      label: child,
      style: ElevatedButton.styleFrom(backgroundColor:backgroundColor,foregroundColor:foregroundColor), icon: icon,);
 }