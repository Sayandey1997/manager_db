import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';
import 'package:sql_manager/modules/home/model/table_model_class.dart';
import 'package:sql_manager/r_widget/r_common_overlay.dart';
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
  ValueNotifier<bool> isErrorShow = ValueNotifier<bool>(false);

  final _createColumnKey = GlobalKey<FormFieldState>();
  ValueNotifier<bool> isColumnErrorShow = ValueNotifier<bool>(false);

  Offset columnMouseOffset = Offset.zero;
  OverlayEntry? overlayColumnMenu;
  List<String> columnMenuArray =
      List.generate(101, (index) => (index + 1).toString());

  final TextEditingController _tableNameTextController =
      TextEditingController();
  final TextEditingController _numberColumnTextController =
      TextEditingController();
  String? tableName;
  String? numberOfColumn;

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
        bgColor: ColorConstants.black11,
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RText(
                          text: 'Create Table',
                          style: TextStyleTypography.typoMediumStyle24
                              .copyWith(fontWeight: FontWeight.w600),
                          color: ColorConstants.white),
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
                  height: 20,
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RText(
                          text: 'Table Name',
                          style: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w700),
                          color: ColorConstants.white),
                      const SizedBox(
                        height: 6,
                      ),
                      ValueListenableBuilder<bool>(
                        valueListenable: isErrorShow,
                        builder: (context, hasError, child) {
                          return RInputText(
                            key: _createFieldKey,
                            controller: _tableNameTextController,
                            labelText: '',
                            isEndContainerShow: true,
                            height: hasError ? 70 : 44,
                            // Dynamic height based on error state
                            borderWidth: 1,
                            borderType: BorderType.Default,
                            width: double.infinity,
                            textColor: ColorConstants.black4,
                            color: ColorConstants.black4,
                            errorMessage: "Please enter Table Name",
                            contentPadding: const EdgeInsets.only(
                                left: 14.0, top: 4.0, right: 14, bottom: 4),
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
                          );
                        },
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      RText(
                          text: 'Number of Column',
                          style: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w700),
                          color: ColorConstants.white),
                      const SizedBox(
                        height: 6,
                      ),
                      ValueListenableBuilder<bool>(
                        valueListenable: isColumnErrorShow,
                        builder: (context, hasError, child) {
                          return RInputText(
                            controller: _numberColumnTextController,
                            key: _createColumnKey,
                            labelText: '',
                            isEndContainerShow: true,
                            height: hasError ? 70 : 44,
                            borderWidth: 1,
                            borderType: BorderType.Default,
                            width: double.infinity,
                            textColor: ColorConstants.black4,
                            color: ColorConstants.black4,
                            errorMessage: "Please enter number of column",
                            contentPadding: const EdgeInsets.only(
                                left: 14.0, top: 4.0, right: 14, bottom: 4),
                            enabled: true,
                            cursorColor: ColorConstants.black4,
                            bgColor: ColorConstants.black11,
                            hintTextColor: ColorConstants.black9,
                            hintTextString: 'Select number of column',
                            readOnly: true,
                            fontSize: 14,
                            verticalGap: 14,
                            focusColor: Colors.white,
                            cornerRadius: 4,
                            borderColor: QInputTextConstant.defaultDisableColor,
                            fontWeight: FontWeight.w400,
                            inputType: InputType.Text,
                            isDropDownShow: false,
                            inputTextSuffixShow: true,
                            suffixBoxContraints: const BoxConstraints(
                              minWidth: 24,
                              minHeight: 24,
                            ),
                            isValidationRequired: true,
                            onEditingComplete: () {},
                            onValued: (val) {},
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(left: 14.0, right: 8.0),
                              child: MouseRegion(
                                onHover: (event) {
                                  columnMouseOffset = event.position;
                                },
                                child: InkWell(
                                  onTap: () {
                                    showColumnMenuOverlay(
                                        columnMouseOffset,
                                        columnMenuArray,
                                        _numberColumnTextController);
                                  },
                                  child: RSVGIcon(
                                    imageName: "arrow_down",
                                    imagePath: "svg",
                                    height: 16.0,
                                    width: 16.0,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: () {
                    if (overlayColumnMenu != null) {
                      if (overlayColumnMenu!.mounted) {
                        overlayColumnMenu!.remove();
                      }
                    }
                    if (_formKey.currentState!.validate()) {
                      isErrorShow.value = false;
                      isColumnErrorShow.value = false;
                      tableName = _tableNameTextController.text;
                      numberOfColumn = _numberColumnTextController.text;
                      if (numberOfColumn == null || numberOfColumn!.isEmpty) {
                        numberOfColumn = '0';
                      }
                      List<ColumnModelClass> newList = [];
                      for (int i = 0; i < int.parse(numberOfColumn!); i++) {
                        newList.add(ColumnModelClass(
                            columnName: "Column_" + (i + 1).toString(),
                            columnId: DateTime.now().add(Duration(minutes: i)).millisecondsSinceEpoch.toString(),
                            columnType: "VARCHAR",
                            columnLength: "",
                            columnDefault: "",
                            columnCollation: "",
                            columnAttributes: "",
                            columnNull: false,
                            columnIndex: "",
                            columnAI: false,
                            columnComment: "",
                            columnVirtuality: "",
                            columnMoveType: "",
                            columnMediaType: "",
                            columnDisplayTransformation: "",
                            columnDisplayTransformationOption: "",
                            columnInputTransformation: "",
                            columnInputTransformationOption: ""
                        ));
                      }

                      TableModelClass tableModelClass = TableModelClass(
                          tableName: tableName!,
                          numberOfColumn: numberOfColumn!,
                          tableId:
                              DateTime.now().millisecondsSinceEpoch.toString(),
                          columnModelClass: newList);
                      BlocProvider.of<HomeBloc>(context)
                          .add(CreateNewTable(tableModelClass));

                      Navigator.pop(context, true);
                    } else {
                      isErrorShow.value = true;
                      isColumnErrorShow.value = true;
                    }
                  },
                  child: RContainer(
                    height: 44,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF1874DA),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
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
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ));
  }

  void showColumnMenuOverlay(Offset columnMouseOffset,
      List<String> columnMenuArray, TextEditingController columnController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = columnMenuArray.indexOf(columnController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }
    if (overlayColumnMenu != null) {
      if (overlayColumnMenu!.mounted) {
        overlayColumnMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = columnMouseOffset.dy;
    double adjustedLeft = columnMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = columnMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = columnMouseOffset.dy;
    }

    overlayColumnMenu = CommonOverlay.showOverlay(
      context: context,
      top: adjustedTop,
      left: adjustedLeft,
      width: overlayWidth,
      minHeight: minHeight,
      maxHeight: maxHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: ColorConstants.black5,
      ),
      content: Container(
        constraints: BoxConstraints(
          minHeight: minHeight, // Minimum height
          maxHeight: maxHeight, // Maximum height
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ValueListenableBuilder<int?>(
            valueListenable: selectedItemNotifier,
            builder: (context, selectedItem, child) {
              return ListView.builder(
                shrinkWrap: true,
                // Allows ListView to adapt to content size
                padding: EdgeInsets.zero,
                itemCount: columnMenuArray.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedItem == index;
                  return GestureDetector(
                    onTap: () {
                      columnController.text = columnMenuArray[index];
                      if (isSelected) {
                        // Deselect if already selected (optional)
                        selectedItemNotifier.value = null;
                      } else {
                        selectedItemNotifier.value = index;
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorConstants.white19
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 6.0),
                          child: Row(
                            children: [
                              isSelected
                                  ? Container(
                                      height: 12.0,
                                      width: 12.0,
                                      child: RSVGIcon(
                                        imageName: "tick",
                                        imagePath: "svg",
                                        height: 12.0,
                                        width: 12.0,
                                        color: ColorConstants.white,
                                      ),
                                    )
                                  : Container(
                                      height: 12.0,
                                      width: 12.0,
                                    ),
                              const SizedBox(width: 8),
                              RText(
                                text: "${columnMenuArray[index]}",
                                style: TextStyleTypography.typoNormalStyle12
                                    .copyWith(
                                  color: ColorConstants.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
      onClose: () {
        if (overlayColumnMenu != null) {
          if (overlayColumnMenu!.mounted) {
            overlayColumnMenu!.remove();
          }
        }
      },
    );
  }
}
