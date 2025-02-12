import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/commonwidget/common_text.dart';
import 'package:sql_manager/common_all/commonwidget/commonelevatedbutton.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/util/shared_prefernces_storedata.dart';

class AppUpdateDialog extends StatelessWidget {
  final Function() onTapFunction;
  final bool isSkipable;
  final String skippedVersion;
  final userPreferenceService=UserPreferences();
  AppUpdateDialog({required this.onTapFunction,this.isSkipable=true,this.skippedVersion=""});
  @override
  Widget build(BuildContext context) {
    final screenHeight=MediaQuery.of(context).size.height;
    return Padding(
      padding: ResponsiveLayout.isMobile(context) == true ? const EdgeInsets.only(left: 5,right: 5) : const EdgeInsets.all(0),
      child: AlertDialog(
        insetPadding: ResponsiveLayout.isMobile(context) ? EdgeInsets.only(left: 20, right: 20, bottom: 0) : EdgeInsets.only(bottom: screenHeight-240),
        contentPadding: EdgeInsets.all(0),
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(5))),
        content: Container(
          height: 180,
          width: ResponsiveLayout.isMobile(context) ? MediaQuery.of(context).size.width*0.90 : 480,
          padding: EdgeInsets.all(20),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              if(!ResponsiveLayout.isMobile(context))...[
                Container(
                  alignment: Alignment.topCenter,
                  width: 100,
                  child: Image.asset("assets/images/trash.png",fit: BoxFit.cover,),
                ),
                SizedBox(
                height: 180,
                child: VerticalDivider(
                  thickness: 0.4,
                  color: Colors.grey.shade400,
                ),
                ),
                const SizedBox(width: 15),
              ],
              Expanded(
                child: Container(
                  alignment: Alignment.topCenter,
                  child: Column(
                    crossAxisAlignment: ResponsiveLayout.isMobile(context) == true ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                    mainAxisAlignment: ResponsiveLayout.isMobile(context) == true ?  MainAxisAlignment.center : MainAxisAlignment.start,
                    children: [
                      commonText(data: 'Update your app',fontSize: 16),
                      // commonText(
                      //     textString:'Update your app',
                      //     fontSize: FontSize.S16,
                      //     fontColor: FontColor.GreyDark,
                      //   ),
                      SizedBox(height: 10),
                      commonText(data: 'You are using the older version, please update your app',fontSize: 16),
                      // CommonText(
                      //     textString:"You are using the older version, please update your app",
                      //     fontSize: FontSize.S13,
                      //     fontColor: FontColor.GreyLight,
                      //   ),
                      Spacer(),
                      Container(
                        height: 50,
                        child: Row(
                            mainAxisAlignment: ResponsiveLayout.isMobile(context) == true ? MainAxisAlignment.center : MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              if(!isSkipable)...[
                                CommonElevatedButton(onPressed: () async{
                                  await userPreferenceService.saveSkippedVersion(skippedVersion);
                                        Navigator.pop(context);
                                  }, child: commonText(data: 'Skip')),
                              // CommonElevatedButton(
                              //
                              //     buttonText: "Skip",
                              //     onbuttonPressed:() async{
                              //       await HiveDbService().hiveSetString(SKIPPED_VERSION, skippedVersion);
                              //       Navigator.pop(context);
                              //     },
                              //     sizeType: 20, colorType: ButtonColorType.grey,),
                              SizedBox(width: 16,),
                              ],
                              CommonElevatedButton(onPressed: (){
                                    Navigator.pop(context);
                                     onTapFunction();
                                 }, child: commonText(data: 'Update')),
                              // CommonElevatedButton(
                              //   buttonText: 'Update',
                              //   onbuttonPressed: (){
                              //    // Navigator.pop(context);
                              //     onTapFunction();
                              //   },
                              //   sizeType: 20, colorType: ButtonColorType.danger,),
                            ]),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}