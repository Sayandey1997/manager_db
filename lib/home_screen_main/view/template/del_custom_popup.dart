import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class DelCustomPopup extends StatefulWidget {
  final void Function()? onCancelTap;
  final void Function()? onDeleteTap;
  String? title;
  String? msg;

  DelCustomPopup({super.key, this.onCancelTap, this.onDeleteTap, this.msg = "Do you want to delete the selected item?", this.title = "Delete Project?"});

  @override
  State<DelCustomPopup> createState() => _SelectDeletePopupWidgetState();
}

class _SelectDeletePopupWidgetState extends State<DelCustomPopup> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: contentBox(context),
    );
  }

  Widget contentBox(BuildContext context) {
    return RContainer(
        height: 240,
        width: 400,
        bgColor: AppThemes.color2,
        borderRadius: 4,
        child: KeyboardListener(
          focusNode: FocusNode(),
          autofocus: true,
          onKeyEvent: (event){
            if(event.logicalKey == LogicalKeyboardKey.enter){
              CustomNavigationHelper.router.pop();
              widget.onDeleteTap!();
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: RColumn(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppThemes.color5, // Outer ash circle
                    ),

                    child: Center(
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppThemes.color4, // Inner black circle
                        ),

                        child:Center(
                          child: RSVGIcon(
                            imageName: "alert",
                            imagePath: "svg",
                            height: 20.0,
                            width: 20.0,
                            removeImageColor: true,
                            color: AppThemes.color8,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  RText(text: widget.title!, style: TextStyleTypography.typoMediumStyle18, color: AppThemes.color9),
                  const SizedBox(
                    height: 8,
                  ),
                  RText(text: widget.msg!, style: AppThemes.frontStyle14(), color:AppThemes.color8),
                  const SizedBox(
                    height: 24,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            CustomNavigationHelper.router.pop();
                            widget.onCancelTap!();
                          },
                          child: HoverBuilder(builder: (isHovered){
                            return RContainer(
                              height: 44,
                              width: double.infinity,
                              alignment: Alignment.center,
                             borderRadius: 4,
                              borderWidth: 1,
                              borderColor: isHovered ? AppThemes.color9 : AppThemes.color8,
                              child: Align(
                                alignment: Alignment.center,
                                child: RText(
                                  text: 'Cancel',
                                  style: AppThemes.frontStyle14().copyWith(
                                    color: isHovered ? AppThemes.color9 : AppThemes.color8,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            CustomNavigationHelper.router.pop();
                            widget.onDeleteTap!();
                          },
                          child: HoverBuilder(builder: (isHovered){
                            return RContainer(
                              height: 44,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isHovered ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                borderRadius:  BorderRadius.circular(4),
                              ),
                              child: Align(
                                alignment: Alignment.center,
                                child: RText(
                                  text: 'Confirm',
                                  style: AppThemes.frontStyle14().copyWith(
                                    color: AppThemes.fixColor1,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
