import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_column.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';
import 'package:sql_manager/util/utility.dart';


class AdditionalDetailsDialog extends StatefulWidget {
  final Color? backgroundColor;
  final Color? borderColor;

  const AdditionalDetailsDialog({super.key, this.backgroundColor, this.borderColor,});

  @override
  State<AdditionalDetailsDialog> createState() => _AdditionalDetailsDialogState();
}

class _AdditionalDetailsDialogState extends State<AdditionalDetailsDialog> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Stack(
                children:[
                  Container(
                    width: 490,//MediaQuery.of(context).size.width * 0.49,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                    decoration: containerDecoration(
                      bgColor: widget.backgroundColor ?? Colors.white,
                      radius: 4,
                      // hasOutline: true,
                      borderColor: widget.borderColor ?? Colors.white,
                    ),
                    child: RColumn(
                      alignment: Alignment.centerLeft,
                      children: [
                        RText(
                          height: 32,
                          alignment: Alignment.centerLeft,
                          text: "Additional Details",
                          color: AppThemes.getIconColor(),
                          style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06,fontWeight: FontWeight.w600),
                        ),
                        RText(
                          text: 'Select your job role and team size to continue.',
                          color: ColorConstants.black35,
                          style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
                        ),
                        const SizedBox( height: 26,),
                        RInputText(
                          labelText: "Name*",
                          cornerRadius: 4,
                          // controller: ,
                          height:100,
                          width: 360,
                          textColor: Theme.of(context).colorScheme.onPrimary,
                          paddingTop: 4,
                          paddingBottom: 4,
                          labelTextSize: 14,
                          customize: 1,
                          color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                          borderColor: AppThemes.getTabTextColor(),//Theme.of(context).dividerColor,
                          borderWidth: 1,
                          contentPadding: const EdgeInsets.only(left: 12, right: 12),
                          enabled: true,
                          cursorColor: Theme.of(context).colorScheme.onPrimary,
                          bgColor: ColorConstants.transparent,
                          fillColor: Theme.of(context).colorScheme.onSecondaryContainer,//Theme.of(context).cardColor,
                          textFieldDecorationFilled: true,
                          focusColor: Theme.of(context).colorScheme.onPrimary,
                          hintTextColor: AppThemes.getTabTextColor(),//Theme.of(context).hintColor,
                          hintTextString: 'Enter your name',
                          fontSize: 14,
                          borderType: BorderType.Default,
                          fontWeight: FontWeight.w400,
                          inputType: InputType.Text,
                          isValidationRequired: true,
                          errorMessage: "Please enter your name",
                          onValued: (val) {},
                        ),
                        const SizedBox(height: 12),
                        RText(
                          text: 'What’s your role?',
                          color: AppThemes.getIconColor(),
                          style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w400),
                        ),
                        const SizedBox(height: 11),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RadioButton(
                                  text: 'Web Designer',
                                ),
                                const SizedBox(height: 15),
                                RadioButton(
                                  text: 'Content Manager',
                                ),
                                const SizedBox(height: 15),
                                RadioButton(
                                  text: 'Others',
                                ),

                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RadioButton(
                                  text: 'Project Manager',
                                ),
                                const SizedBox(height: 15),
                                RadioButton(
                                  text: 'Content Writer',
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RadioButton(
                                  text: 'Web Developer',
                                ),
                                const SizedBox(height: 15),
                                RadioButton(
                                  text: 'Agency Owner',
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 30),
                        RText(
                          text: 'Select your team size',
                          color: AppThemes.getIconColor(),
                          style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w400),
                        ),
                        const SizedBox(height: 11),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RadioButton(
                                  text: '1-5',
                                ),
                                const SizedBox(height: 15),
                                RadioButton(
                                  text: '21-50',
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RadioButton(
                                  text: '6-10',
                                ),
                                const SizedBox(height: 15),
                                RadioButton(
                                  text: '50+',
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RadioButton(
                                  text: '11-20',
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 30),
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: RContainer(
                            height: 44,
                            width: double.infinity,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: ColorConstants.information0,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: RText(
                              text: 'Save & Continue',
                              textAlign: TextAlign.center,
                              color: ColorConstants.white,
                              style: AppThemes.frontStyle14(),
                            ),
                          ),
                        ),
                      ],
                    )
                ),
                  Container(
                    padding: EdgeInsets.only(top: 20,right: 20),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: (){
                          Navigator.pop(context);
                        },
                        child: RSVGIcon(
                          imageName: 'cross',
                          imagePath: 'svg',
                          height: 12,
                          width: 12,
                          color: AppThemes.getIconColor(),
                        ),
                      ),
                    ),
                  ),
                ]
              )
            ]
        )
    );
  }
}

class RadioButton extends StatelessWidget {
  final bool value;
  final String? text;
  const RadioButton({super.key,this.value = false, this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            border: Border.all(
              width: 2,
              color:AppThemes.getIconColor()
            ),
            borderRadius: BorderRadius.circular(50),
            color: value ? ColorConstants.information0 : Colors.transparent,
          ),
        ),
        const SizedBox(width: 4),
        RText(
          text: text  ?? "",
          fontSize: 12,
          color: AppThemes.getIconColor(),
          style: AppThemes.frontStyle14(),
        ),

      ],
    );
  }
}

