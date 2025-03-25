import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';
import 'package:sql_manager/modules/home/model/table_column_height_width_model.dart';
import 'package:sql_manager/modules/home/model/table_model_class.dart';
import 'package:sql_manager/modules/home/model/table_position_model.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_common_overlay.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_radio.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class ShareProjectPopup extends StatefulWidget {
  final void Function(String?)? onTap;

  ShareProjectPopup({this.onTap});

  @override
  State<ShareProjectPopup> createState() => _CreateProjectPopupWidgetState();
}

class _CreateProjectPopupWidgetState extends State<ShareProjectPopup> {
  static final _formShareProjectPopupKey = GlobalKey<FormState>();
  final _createFieldKey = GlobalKey<FormFieldState>();
  ValueNotifier<bool> isErrorShow = ValueNotifier<bool>(false);
  final ValueNotifier<String> _selectedOption = ValueNotifier<String>("Editor");


  final TextEditingController _emailTextController = TextEditingController();



  @override
  void initState() {
    super.initState();
  }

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
        width: 430,
        bgColor: AppThemes.getCardColor(),
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(35.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RText(
                          text: "Share Project",
                          style: TextStyleTypography.typoMediumStyle24
                              .copyWith(fontWeight: FontWeight.w600),
                          color: Theme.of(context).colorScheme.onPrimary),
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context, true);
                        },
                        child: RContainer(
                          decoration: BoxDecoration(
                            color: ColorConstants.transparent,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: ColorConstants.transparent, // Border color
                              width: 1.0, // Border width
                            ),
                          ),
                          padding: 3,
                          child: RSVGIcon(
                              imageName: "remove",
                              imagePath: "svg",
                              height: 24.0,
                              width: 24.0,
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Form(
                  key: _formShareProjectPopupKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RText(
                          text: 'Email Address',
                          style: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w400),
                          color: Theme.of(context).colorScheme.onPrimary),
                      const SizedBox(
                        height: 6,
                      ),
                      ValueListenableBuilder<bool>(
                        valueListenable: isErrorShow,
                        builder: (context, hasError, child) {
                          return RInputText(
                            key: _createFieldKey,
                            controller: _emailTextController,
                            labelText: '',
                            isEndContainerShow: true,
                            height: hasError ? 70 : 44,
                            // Dynamic height based on error state
                            borderWidth: 1,
                            borderType: BorderType.Default,
                            width: double.infinity,
                            textColor: Theme.of(context).colorScheme.onPrimary,
                            cursorColor: Theme.of(context).colorScheme.onPrimary,
                            bgColor: ColorConstants.transparent,
                            textFieldDecorationFilled:true,
                            fillColor: Theme.of(context).backgroundColor,
                            hintTextColor: Theme.of(context).hintColor,
                            borderColor: Theme.of(context).dividerColor,
                            focusColor: Theme.of(context).colorScheme.onPrimary,
                            errorMessage: "Please Enter Email Address",
                            contentPadding: const EdgeInsets.only(
                                left: 14.0, top: 4.0, right: 14, bottom: 4),
                            enabled: true,
                            hintTextString: 'Enter Email Address',
                            fontSize: 14,
                            verticalGap: 14,
                            cornerRadius: 4,
                            fontWeight: FontWeight.w400,
                            inputType: InputType.Email,
                            isDropDownShow: false,
                            inputTextSuffixShow: false,
                            isValidationRequired: true,
                            onEditingComplete: () {},
                            onValued: (val) {},
                          );
                        },
                      ),
                      const SizedBox(
                        height: 18,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex:5,
                            child: RRadio(title: "Editor", selectedOption: _selectedOption,textStyle: TextStyleTypography.typoNormalStyle12
                                .copyWith(fontWeight: FontWeight.w400),checkColor: AppThemes.commonTableButtonColor,
                                selectedBorderColor:Theme.of(context).colorScheme.onPrimary, unSelectedBorderColor: Theme.of(context).colorScheme.onPrimary,
                                height: 18.0, width: 18.0, radioBorderWidth: 2,titleGap: 10,textColor: Theme.of(context).colorScheme.onPrimary,
                            )
                          ),
                          Expanded(
                              flex:5,
                              child: RRadio(title: "View", selectedOption: _selectedOption,textStyle: TextStyleTypography.typoNormalStyle12
                                  .copyWith(fontWeight: FontWeight.w400),checkColor: AppThemes.commonTableButtonColor,
                                selectedBorderColor:Theme.of(context).colorScheme.onPrimary, unSelectedBorderColor: Theme.of(context).colorScheme.onPrimary,
                                height: 18.0, width: 18.0, radioBorderWidth: 2,titleGap: 10,textColor: Theme.of(context).colorScheme.onPrimary
                              )
                          ),
                        ],
                      ),

                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                GestureDetector(
                  onTap: () {
                    if (_formShareProjectPopupKey.currentState!.validate()) {
                      isErrorShow.value = false;
                      Navigator.pop(context, true);
                    }
                    else {
                      isErrorShow.value = true;
                    }


                  },
                  child: RContainer(
                    height: 44,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: AppThemes.commonTableButtonColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: RText(
                        text: "Invite",
                        color: AppThemes.darkIconColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ));
  }
}

