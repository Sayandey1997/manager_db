import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';


class CreateTablePopup extends StatefulWidget {
  final void Function(String?)? onTap;

  CreateTablePopup({this.onTap});

  @override
  State<CreateTablePopup> createState() => _SelectPopupWidgetState();
}

class _SelectPopupWidgetState extends State<CreateTablePopup> {
  static final _formKey = GlobalKey<FormState>();
  final _createFieldKey = GlobalKey<FormFieldState>();
  bool isErrorShow = false;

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
        height: 282,
        width: 430,
        bgColor: ColorConstants.black11,
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(31.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RText(text: 'Create Table', style: TextStyleTypography.typoMediumStyle24.copyWith(fontWeight: FontWeight.w600), color: ColorConstants.white),
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context, true);
                        },
                        child: RContainer(
                          decoration: BoxDecoration(
                            color: ColorConstants.black7,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: ColorConstants.black7, // Border color
                              width: 1.0, // Border width
                            ),
                          ),
                          padding: 3,
                          child: const RSVGIcon(
                            imageName: "remove",
                            imagePath: "svg",
                            height: 24.0,
                            width: 24.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 32,
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RText(text: 'Table Name', style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w700), color: ColorConstants.white),
                      const SizedBox(
                        height: 6,
                      ),
                      RInputText(
                        key: _createFieldKey,
                        labelText: '',
                        isEndContainerShow: true,
                        height: !isErrorShow ? 40 : 60,
                        borderWidth: 1,
                        borderType: BorderType.Default,
                        width: double.infinity,
                        textColor: ColorConstants.black4,
                        color: ColorConstants.black4,
                        errorMessage: "Please enter Table Name",
                        contentPadding: const EdgeInsets.only(left: 14.0, top: 4.0, right: 14, bottom: 4),
                        enabled: true,
                        cursorColor: ColorConstants.black4,
                        bgColor: ColorConstants.black11,
                        hintTextColor: ColorConstants.black9,
                        hintTextString: 'Enter Name',

                        fontSize: 14,
                        verticalGap: 14,
                        focusColor: Colors.white,
                        cornerRadius: 4,
                        borderColor: QInputTextConstant.defaultDisableColor,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Text,
                        isDropDownShow: false,
                        inputTextSuffixShow: false,
                        isValidationRequired: true,
                        onEditingComplete: () {},
                        onValued: (val) {},
                      ),
                    ],
                  ),
                ),
                if (!isErrorShow) ...[
                  const SizedBox(
                    height: 20,
                  ),
                ],
                const SizedBox(
                  height: 18,
                ),
                GestureDetector(
                  onTap: () {},
                  child: RContainer(
                    height: 44,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF1874DA),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: RText(
                        text: 'Create',
                        bgColor: ColorConstants.information0,
                        color: ColorConstants.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
