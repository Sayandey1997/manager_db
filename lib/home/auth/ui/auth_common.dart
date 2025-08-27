import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_event.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/main.dart';
//import 'package:kuick_diagram/project_dashboard/main_boards/model/project_response_model.dart';
import 'package:kuick_diagram/r_widget/r_image.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_input_text_new.dart';


final BuildContext globalContext=CustomNavigationHelper.rootNavigatorKey.currentState!.context;

void getOnBoarding(String? userId, BuildContext context,{required bool isLoginUser,String?projectId}) {
  Map<String,dynamic> params=checkEmpty(projectId)?{
    "inputData": {
      "user_id":userId
    }
  }:{
    "inputData": {
      "user_id":userId,
      "project_id":projectId,
    }
  };
  context.read<OnBoardingBloc>().add(GetOnboardingEvent(params: params,isLoginUser: isLoginUser));
}
Future<void> setHeaderData({String? token,String? newToken,String? userId,Project? project,String? username}) async{
  Map<String, String> myMap = ApiHeaders.headers;
  myMap['content-type'] = 'application/json';
  myMap['uuid'] = '';
  myMap['appname'] = 'cms';
  myMap['scheme'] = 'https';
  if(!checkEmpty(token)){
    myMap['token'] = token??"";
    await HiveDBService().hiveSetString(HiveConstants.token,token??"");
  }
  if(!checkEmpty(newToken)){
    myMap['new-token'] = newToken??"";
    await HiveDBService().hiveSetString(HiveConstants.newToken,newToken??"");
  }
  if(!checkEmpty(userId)){
    myMap['userid'] =userId??"";
    await HiveDBService().hiveSetString(HiveConstants.userId, userId??"");
  }
  if(!checkEmpty(username)){
    myMap['username'] =username??"";
    await HiveDBService().hiveSetString(HiveConstants.userName, username??"");
  }
  myMap['config'] =staticConfig;
  ApiHeaders.headers = myMap;
  await HiveDBService().hiveSetObject(HiveConstants.headers, ApiHeaders.headers);
  await HiveDBService().hiveSetString(HiveConstants.email, "");
  await HiveDBService().hiveSetString(HiveConstants.password,  "");
  await HiveDBService().hiveSetString(HiveConstants.profileImage, "");
  await HiveDBService().hiveSetString(HiveConstants.config,staticConfig);
   if(!checkEmpty(project)&&project!=null){
       myMap['prj'] =project.cmsProjectId.toString();
       await HiveDBService().hiveSetString(HiveConstants.prj, project.cmsProjectId.toString());
       await HiveDBService().hiveSetString(HiveConstants.projectId,project.cmsProjectId.toString());
     await HiveDBService().hiveSetString(HiveConstants.pageId, project.defaultPage.toString());
     await HiveDBService().hiveSetString(HiveConstants.pageName, project.defaultPageName.toString());
     await HiveDBService().hiveSetString(HiveConstants.projectName, project.cmsProjectName.toString());
     ApiConstants.projectId = project.cmsProjectId.toString();
     ApiConstants.projectName =  project.cmsProjectName.toString();
     ApiConstants.pageName =project.defaultPageName.toString();
     ApiConstants.pageId =project.defaultPage.toString();
     ApiConstants.usrId =int.tryParse(userId??"");
   }

}

BoxDecoration getLoginDialogDecoration(BuildContext context){
  return containerDecoration(
    boxShadow:getLoginBoxShadow(context) ,
    // bgColor: AppThemes.getCardColor(),
    bgColor: AppThemes.color2,
    radius: 4,
  );
}
List<BoxShadow> getLoginBoxShadow(BuildContext context){
  bool isLightTheme = context.read<ThemeBloc>().state.themeData?.brightness == Brightness.light;
  if(isLightTheme){
    return [
      BoxShadow(
        color: Color(0x35000000),
        blurRadius: 124,
        offset: Offset(0, 94),
        spreadRadius: 0,
      )
    ];
  } else{
    return [
      BoxShadow(
        color: Color(0x35000000),
        blurRadius: 124,
        offset: Offset(0, 94),
        spreadRadius: 0,
      )
    ];
  }
}
class AuthBgUI extends StatelessWidget {
  const AuthBgUI({
    this.child,
    super.key,
  });
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    bool isLightTheme = context.read<ThemeBloc>().state.themeData?.brightness == Brightness.light;
    return Stack(
      alignment: Alignment.center,
      children: [
        RImageNetwork(url:isLightTheme?"https://imgcdn.kuick.com/cms-designer/cms_icon_set/login/light/login_bg_light.jpg":"https://imgcdn.kuick.com/cms-designer/cms_icon_set/login/dark/login_bg_dark.jpg",
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        Container(
          margin: EdgeInsets.symmetric(vertical: 20),
            child: child??SizedBox())
      ],

    );
  }
}


RInputTextNew


authTextField({Color?fillColor,bool? isHover=false,required BuildContext context, String? labelText,bool isValidationRequired=true,InputType inputType=InputType.Text,String?hintTextString,String?errorMessage,void Function(int?)? onValued,TextEditingController? controller,bool visibilityOnOffSwitch = false, bool obscureText = true,int? minLength,int?  maxLength,String? Function(String?)? validator,bool defaultValidator=false,Function(String)? onChange,Color? textColor,double? height,double? width,int?maxLine,int?minLine,Widget? suffixIcon,bool readOnly=false,FocusNode? focusNode,Key?key,Color? lebelColor, Color?borderColor, double? labelMiddleGap}) {
  return RInputTextNew(
    key: key,
    focusNode: focusNode,
    labelMiddleGap: labelMiddleGap,
    readOnly:readOnly,
    suffixIcon: suffixIcon,
    labelText: labelText,
    lebelColor:lebelColor ,
    cornerRadius: 4,
    controller: controller,
    height:height??100,
    width:width??360,
    textColor:textColor?? AppThemes.color9,
    paddingTop: 4,
    paddingBottom: 4,
    labelTextSize: 14,
    customize: 1,
    color: AppThemes.color8,
    borderColor:isHover??false ?AppThemes.blueHoverColor :borderColor?? AppThemes.getTabTextColor(),
    isSetting: true,
    borderWidth: 1,
    contentPadding: const EdgeInsets.only(left: 12, right: 12),
    enabled: true,
    cursorColor: AppThemes.color9,
    bgColor:ColorConstants.transparent,
    fillColor:fillColor?? Theme.of(context).colorScheme.onSecondaryContainer,
    textFieldDecorationFilled: true,
    focusColor: AppThemes.color9,
    hintTextColor: AppThemes.getTabTextColor(),
    hintTextString: hintTextString,
    visibilityOnOffSwitch:visibilityOnOffSwitch,
    fontSize: 14,
    borderType: BorderType.Default,
    fontWeight: FontWeight.w400,
    inputType: inputType,
    isValidationRequired: isValidationRequired,
    errorMessage: errorMessage,
    minLength: minLength,
    validator:validator,
      defaultValidator:defaultValidator,
    maxLines:maxLine??1,
    minLines:maxLine ,
    maxLength:maxLength,
    onValued: onValued,
    onChange:onChange,
    hintStyle: TextStyle(
    fontSize: 12,
    color: AppThemes.color8,
  ),
  );
}
final passwordRegex =  RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&()^#]{6,}$');
