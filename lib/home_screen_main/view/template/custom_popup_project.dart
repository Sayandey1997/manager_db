import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class CustomPopup extends StatefulWidget {
  final TextEditingController? controller;
  final void Function(String?)? onTap;

  CustomPopup({this.controller, this.onTap});

  @override
  State<CustomPopup> createState() => _SelectPopupWidgetState();
}

class _SelectPopupWidgetState extends State<CustomPopup> {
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
        bgColor: AppThemes.getCardColor(),
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(31.0),
          child: SingleChildScrollView(
            child: RColumn(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RText(text: 'Create New Project', style: TextStyleTypography.typoMediumStyle24, color: Theme.of(context).colorScheme.onPrimary),
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          CustomNavigationHelper.router.pop();
                        },
                        child: RContainer(
                          decoration: containerDecoration(
                            // bgColor: AppThemes.getCardColor(),
                            bgColor: AppThemes.getBackgroundColor(),
                            radius: 4,
                            borderColor: AppThemes.getDividerColor(),
                          ),
                          padding: 3,
                          child: RSVGIcon(
                            color: AppThemes.getIconColor(),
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
                      RText(text: 'Enter Project Name', style: AppThemes.frontStyle14(), color: Theme.of(context).colorScheme.onPrimary),
                      const SizedBox(
                        height: 10,
                      ),
                      RInputText(
                        key: _createFieldKey,
                        labelText: '',
                        isEndContainerShow: true,
                        controller: widget.controller,
                        height: !isErrorShow ? 40 : 60,
                        borderWidth: 1,
                        borderType: BorderType.Default,
                        width: double.infinity,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        color: Theme.of(context).colorScheme.onPrimary,
                        errorMessage: "Please enter the project name",
                        contentPadding: const EdgeInsets.only(left: 14.0, top: 4.0, right: 14, bottom: 4),
                        enabled: true,
                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                        bgColor: AppThemes.getCardColor(),
                        hintTextColor: Theme.of(context).hintColor,
                        hintTextString: 'Test Project',
                        fontSize: 14,
                        verticalGap: 14,
                        focusColor: Colors.white,
                        cornerRadius: 8,
                        borderColor: Theme.of(context).colorScheme.onPrimary,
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
                  onTap: () {
                    if (isFieldInvalid(_createFieldKey)) {
                      setState(() {
                        isErrorShow = true;
                      });
                    }
                    if (_formKey.currentState!.validate()) {
                      widget.onTap!(widget.controller!.text);
                      CustomNavigationHelper.router.pop();
                    }
                  },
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
                        text: widget.controller!.text.isNotEmpty ? 'Update Project' : 'Create Project',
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
