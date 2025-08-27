import 'package:flutter/material.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class VerifyAccountDialog extends StatefulWidget {
  final Color? backgroundColor;
  final Color? borderColor;
  final double? dialogWidth;
  final double? dialogHeight;
  final String? emailText;

  const VerifyAccountDialog({super.key, this.backgroundColor, this.borderColor, this.dialogWidth, this.dialogHeight, this.emailText});

  @override
  State<VerifyAccountDialog> createState() => _VerifyAccountDialogState();
}

class _VerifyAccountDialogState extends State<VerifyAccountDialog> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
              decoration: getLoginDialogDecoration(context),
            child: RColumn(
              alignment: Alignment.centerLeft,
              children: [
                RText(
                  height: 32,
                  alignment: Alignment.centerLeft,
                  text: "Verify Your Account",
                  color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                  style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06,fontWeight: FontWeight.w600),
                ),
                RText(
                  maxLines: 2,
                  text: '${"We have sent you a verification mail at"} ${widget.emailText}',
                  color: ColorConstants.black20,//Theme.of(context).colorScheme.onPrimary,
                  style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 30),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: (){

                    },
                    child: RContainer(
                    height: 44,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ColorConstants.information0,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: RText(
                      text: 'Close',
                      textAlign: TextAlign.center,
                      color: ColorConstants.white,
                      style: AppThemes.frontStyle14(),
                    ),
                                      ),
                  ),
                ),
              ],
            )
          )
        ]
      )
    );
  }
}
