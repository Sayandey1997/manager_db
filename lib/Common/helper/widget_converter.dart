import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/modules/home/theme/bloc/bloc.dart';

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