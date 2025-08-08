import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../../../common/helper/navigation_helper.dart';


class DeleteConnectionCustomPopup extends StatefulWidget {
  final void Function()? onCancelTap;
  final void Function()? onDeleteTap;
  final int itemId;
  final int index;

  const DeleteConnectionCustomPopup({super.key,this.onCancelTap,this.onDeleteTap, required this.itemId, required this.index});

  @override
  State<DeleteConnectionCustomPopup> createState() => _DeleteConnectionCustomPopupWidgetState();
}

class _DeleteConnectionCustomPopupWidgetState extends State<DeleteConnectionCustomPopup> {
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
        bgColor: AppThemes.getCardColor(),
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: RColumn(
              alignment: Alignment.center,
              children: [
                Center(
                  child: RSVGIcon(
                    imageName: context.read<ThemeBloc>().state.themeData==AppThemes.lightTheme? "light_delete_icon" : "delete_icon",
                    imagePath: "svg",
                    height: 48.0,
                    width: 48.0,
                    removeImageColor: true,
                    //color: AppThemes.color8,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                RText(text: 'Delete Connection?', style: TextStyleTypography.typoMediumStyle18, color: AppThemes.color9),
                const SizedBox(
                  height: 8,
                ),
                RText(text: 'Do you want to delete the selected Connection?', style: AppThemes.frontStyle14(), color: AppThemes.color8),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(

                      child: InkWell(
                        onTap: () {
                          widget.onCancelTap!();
                        },
                        child: HoverBuilder(
                            builder: (isHover) {
                              return RContainer(
                                height: 44,
                                width: double.infinity,
                                alignment: Alignment.center,
                                decoration: ShapeDecoration(
                                  color: Colors.transparent,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),
                                    side: BorderSide(
                                      color: isHover ? AppThemes.color9 : AppThemes.color8,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: RText(
                                    text: 'Cancel',
                                    style: AppThemes.frontStyle14().copyWith(
                                      color: isHover? AppThemes.color9: AppThemes.color8,
                                    ),
                                  ),
                                ),
                              );
                            }
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () async{
                          widget.onDeleteTap!();
                        },
                        child: HoverBuilder(
                            builder: (isHover) {
                              return RContainer(
                                height: 44,
                                width: double.infinity,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isHover? AppThemes.blueHoverColor: AppThemes.fixColor3,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: RText(
                                    text: 'Confirm',
                                    style: AppThemes.frontStyle14().copyWith(
                                        color: AppThemes.fixColor1
                                    ),
                                  ),
                                ),
                              );
                            }
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ));
  }
}
