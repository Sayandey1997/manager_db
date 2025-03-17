

import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class CustomDeleteDialog extends StatefulWidget {
  final void Function()? onCancelTap;
  final void Function()? onDeleteTap;

  const CustomDeleteDialog({super.key,this.onCancelTap,this.onDeleteTap});

  @override
  State<CustomDeleteDialog> createState() => _SelectCustomDeleteDialogWidgetState();
}

class _SelectCustomDeleteDialogWidgetState extends State<CustomDeleteDialog> {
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const RSVGIcon(
                  imageName: "delete_icon",
                  imagePath: "svg",
                  height: 48.0,
                  width: 48.0,
                ),
                const SizedBox(
                  height: 20,
                ),
                RText(text: 'Delete Arrow?', style: TextStyleTypography.typoMediumStyle18, color: Theme.of(context).colorScheme.onPrimary),
                const SizedBox(
                  height: 8,
                ),
                RText(text: 'Are you sure you want to delete this arrow?', style: TextStyleTypography.typoNormalStyle14, color: Color(0xff8e979f)),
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
                        child: RContainer(
                          height: 44,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            color: Theme.of(context).colorScheme.onPrimary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: RText(
                              text: 'Cancel',
                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                color: AppThemes.getBackgroundColor(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          widget.onDeleteTap!();
                        },
                        child: RContainer(
                          height: 44,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: ColorConstants.information0,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: RText(
                              text: 'Confirm',
                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                color: ColorConstants.white,
                              ),
                            ),
                          ),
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
