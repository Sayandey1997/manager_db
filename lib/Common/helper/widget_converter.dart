import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';


String getDarkLightModeUrl({var url,required BuildContext context}){
  try{
    bool isLightMode= context.read<ThemeBloc>().state.themeData==ThemeData.light();
    String modes = isLightMode ? '/light/' : '/dark/';
    url = url.toString().replaceAll('/\${mode}/', modes);
    return url.toString(url);
  }catch(e){
    return url.toString();
  }
}
IconType getIconType({String? url, IconType iconType = IconType.asset}) {
  try {
    if (url.toString().contains('http://') || url.toString().contains('https://')) {
      return IconType.network;
    } else {
      return IconType.asset;
    }
  } catch (e) {
    return iconType;
  }
}