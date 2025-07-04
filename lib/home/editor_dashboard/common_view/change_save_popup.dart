import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/theme/bloc/bloc.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class ChangesSaveDialog extends StatefulWidget {
  final void Function()? onCancelTap;
  final void Function()? onOKTap;

  const ChangesSaveDialog({super.key,this.onCancelTap,this.onOKTap});

  @override
  State<ChangesSaveDialog> createState() => _ChangesSaveDialogWidgetState();
}

class _ChangesSaveDialogWidgetState extends State<ChangesSaveDialog> {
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
        width: 449,
        bgColor: AppThemes.color2,
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(45.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RText(text: 'Changes Saved?', style: TextStyleTypography.typoMediumStyle18.copyWith(fontWeight: FontWeight.w600),  color:AppThemes.color9,),
                const SizedBox(
                  height: 8,
                ),
                RText(text: 'You have unsaved changes, are you sure you want to leave this page?',style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w400),  color:AppThemes.color8,),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: HoverBuilder(
                          builder: (isHovered) {
                            return RContainerButton(
                              innerPadding: EdgeInsets.only(left: 10,right: 10),
                              text: "Cancel",
                              height: 44,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: ColorConstants.transparent,
                                border: Border.all(
                                  color: isHovered? AppThemes.color9 : AppThemes.color8, // Border color
                                  width: 1, // Border width
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              borderRadius: 4.0,
                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                fontWeight: FontWeight.w400,
                                color: isHovered? AppThemes.color9:AppThemes.color8,
                              ),
                              onPressed: () {
                                widget.onCancelTap!();
                              },
                            );
                          }
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Expanded(
                        child: HoverBuilder(
                            builder: (isHovered) {
                              return RContainerButton(
                                //isLoading: isLoading,
                                loadingWidget: const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(AppThemes.notificationCountColor),
                                  ),
                                ),
                                innerPadding: EdgeInsets.only(left: 10,right: 10),
                                text: "OK",
                                height: 44,
                                width: 57,
                                decoration: BoxDecoration(
                                  color: isHovered? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                  border: Border.all(
                                    color: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent, // Border color
                                    width: 1, // Border width
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                borderRadius: 4.0,
                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: AppThemes.notificationCountColor,
                                ),
                                onPressed: widget.onOKTap,
                                //onPressed: isLoading ? null : widget.onDeleteTap,
                              );
                            }
                        )
                    ),
                  ],
                )
              ],
            ),
          ),
        ));
  }
}
