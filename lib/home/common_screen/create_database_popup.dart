import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/scrollConfigBehvior.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class CreateDatabasePopup extends StatefulWidget {
  final void Function(String?)? onTap;
  String? databaseType="create";


  CreateDatabasePopup({this.onTap,this.databaseType});

  @override
  State<CreateDatabasePopup> createState() => _SelectPopupWidgetState();
}

class _SelectPopupWidgetState extends State<CreateDatabasePopup> {
  static final _formCreateDatabasePopupKey = GlobalKey<FormState>();
  final _createNameFieldKey = GlobalKey<FormFieldState>();
  ValueNotifier<bool> isErrorShow = ValueNotifier<bool>(false);

  final TextEditingController _databaseNameTextController =
  TextEditingController();

  String? databaseName;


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
                          text:"Create New Database",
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
                  key: _formCreateDatabasePopupKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RText(
                          text: 'Database Name',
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
                            key: _createNameFieldKey,
                            controller: _databaseNameTextController,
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
                            fillColor: Theme.of(context).scaffoldBackgroundColor,
                            hintTextColor: Theme.of(context).hintColor,
                            borderColor: Theme.of(context).dividerColor,
                            focusColor: Theme.of(context).colorScheme.onPrimary,
                            errorMessage: "Please enter Database Name",
                            contentPadding: const EdgeInsets.only(
                                left: 14.0, top: 4.0, right: 14, bottom: 4),
                            enabled: true,
                            hintTextString: 'Enter Database Name',
                            fontSize: 14,
                            verticalGap: 14,
                            cornerRadius: 4,
                            fontWeight: FontWeight.w400,
                            inputType: InputType.Text,
                            isDropDownShow: false,
                            inputTextSuffixShow: false,
                            isValidationRequired: true,
                            onEditingComplete: () {},
                            onValued: (val) {},
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                InkWell(
                  onTap: () {
                    if (_formCreateDatabasePopupKey.currentState!.validate()) {
                      isErrorShow.value = false;
                      databaseName = _databaseNameTextController.text;
                      widget.onTap!("created");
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
                        text: "create",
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
