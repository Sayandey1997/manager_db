import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/Common/helper/scrollConfigBehvior.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class CreateDatabasePopup extends StatefulWidget {
  final void Function(String?)? onTap;
  String? databaseType = "create";

  CreateDatabasePopup({this.onTap, this.databaseType});

  @override
  State<CreateDatabasePopup> createState() => _SelectPopupWidgetState();
}

class _SelectPopupWidgetState extends State<CreateDatabasePopup> {
  static final _formCreateDatabasePopupKey = GlobalKey<FormState>();
  final _createNameFieldKey = GlobalKey<FormFieldState>();
  ValueNotifier<bool> isErrorShow = ValueNotifier<bool>(false);
  final TextEditingController _databaseNameTextController = TextEditingController();
  String? databaseName;

  @override
  void dispose() {
    _databaseNameTextController.dispose();
    isErrorShow.dispose();
    super.dispose();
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
      bgColor: AppThemes.color2,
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
                      text: "Create New Database",
                      style: TextStyleTypography.typoMediumStyle24.copyWith(fontWeight: FontWeight.w600),
                      color: AppThemes.color9,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Form(
                key: _formCreateDatabasePopupKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RText(
                      text: 'Database Name',
                      style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w400),
                      color: AppThemes.color9,
                    ),
                    const SizedBox(height: 6),
                    ValueListenableBuilder<bool>(
                      valueListenable: isErrorShow,
                      builder: (context, hasError, child) {
                        return HoverBuilder(
                          builder: (isHovered) {
                            return RInputText(
                              key: _createNameFieldKey,
                              controller: _databaseNameTextController,
                              labelText: '',
                              isEndContainerShow: true,
                              height: hasError ? 70 : 44,
                              borderWidth: 1,
                              borderType: BorderType.Default,
                              width: double.infinity,
                              textColor: AppThemes.color9,
                              bgColor: hasError ? ColorConstants.transparent : AppThemes.color5,
                              isSetting: true,
                              textFieldDecorationFilled: true,
                              hintTextColor: AppThemes.color8,
                              borderColor: isHovered ? AppThemes.blueHoverColor : AppThemes.color4,
                              focusColor: isHovered ? AppThemes.blueHoverColor : ColorConstants.transparent,
                              cursorColor: AppThemes.color9,
                              errorMessage: "Please enter Database Name",
                              contentPadding: const EdgeInsets.only(left: 14, top: 4, right: 14, bottom: 4),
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
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: HoverBuilder(
                      builder: (isHovered) {
                        return RContainerButton(
                          innerPadding: const EdgeInsets.symmetric(horizontal: 10),
                          text: "Cancel",
                          height: 44,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: ColorConstants.transparent,
                            border: Border.all(
                              color: isHovered ? AppThemes.color9 : AppThemes.color8,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          borderRadius: 4.0,
                          textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                            fontWeight: FontWeight.w400,
                            color: isHovered ? AppThemes.color9 : AppThemes.color8,
                          ),
                          onPressed: () => Navigator.pop(context),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: BlocBuilder<HomeBloc, HomeState>(
                      buildWhen: (previous, current) =>
                      previous.isDbCreateLoading != current.isDbCreateLoading,
                      builder: (context, state) {
                        final isLoading = state.isDbCreateLoading ?? false;
                        return HoverBuilder(
                          builder: (isHovered) {
                            return RContainerButton(
                              isLoading: isLoading,
                              loadingWidget: const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppThemes.notificationCountColor,
                                  ),
                                ),
                              ),
                              innerPadding: const EdgeInsets.symmetric(horizontal: 10),
                              text: "Create",
                              height: 44,
                              width: 171,
                              decoration: BoxDecoration(
                                color: isHovered ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                border: Border.all(
                                  color: isHovered ? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              borderRadius: 4.0,
                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.notificationCountColor,
                              ),
                              onPressed: isLoading ? null : () => createDb(context),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  void createDb(BuildContext context) {
    if (_formCreateDatabasePopupKey.currentState?.validate() ?? false) {
      isErrorShow.value = false;
      databaseName = _databaseNameTextController.text;

      final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
      homeBloc.add(
        CreateDBEvent(
          params: {
            "inputData": {
              "db_name": databaseName,
            }
          },
        ),
      );

      //Navigator.pop(context, true);
    } else {
      isErrorShow.value = true;
    }
  }
}

