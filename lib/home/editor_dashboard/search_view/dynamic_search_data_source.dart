import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/new_dashboard_common_insert_view.dart';
import 'package:kuick_diagram/home/editor_dashboard/search_view/model/NewDashboardSearchDataModel.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/grid_common/row_column_index.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';

class DynamicSearchDataSource extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];
  int? tableIndex;
  final Map<int, double> _rowHeights = {};
  final List<Map<String, dynamic>> _integerOperatorMenuArray;
  final Map<int, TextEditingController> _controllers;
  final Map<int, TextEditingController> _controllerOperator;
  final List<Map<String, dynamic>> _stringOperatorMenuArray;
  final Map<int, ValueNotifier<String>> selectedValuesNotifier = {};

  DynamicSearchDataSource(
      List<NewDashboardSearchDataModel> data,
      BuildContext context,
      int tableIndex,
      Map<int, TextEditingController> controllers, List<Map<String, dynamic>> integerOperatorMenuArray,
      Map<int, TextEditingController> controllerOperator, List<Map<String, dynamic>> stringOperatorMenuArray,
      )  : _controllers = controllers,
        _controllerOperator = controllerOperator,
        _integerOperatorMenuArray = integerOperatorMenuArray,
        _stringOperatorMenuArray = stringOperatorMenuArray,
        _context = context,
        tableIndex = tableIndex {
    _rows = data.map((map) {
      final jsonData = map.toJson();
      final cells = jsonData.entries
          .map((e) => DataGridCell(columnName: e.key, value: e.value))
          .toList();
      return DataGridRow(cells: cells);
    }).toList();
  }

  @override
  List<DataGridRow> get rows => _rows;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final hoverNotifier = ValueNotifier<bool>(false);
    final cells = row.getCells();
    final rowIndex = _rows.indexOf(row);
    final headerSkipRowIndex = rowIndex+1;

    _controllers.putIfAbsent(rowIndex, () {
      final initialValue = cells.last.value?.toString() ?? '';
      return TextEditingController(text: initialValue)
        ..selection = TextSelection.fromPosition(
            TextPosition(offset: initialValue.length));

    });
    _controllerOperator.putIfAbsent(rowIndex, () {
      final initialValue = cells.last.value?.toString() ?? '';
      return TextEditingController(text: initialValue)
        ..selection = TextSelection.fromPosition(
            TextPosition(offset: initialValue.length));

    });

    selectedValuesNotifier.putIfAbsent(rowIndex, () => ValueNotifier<String>(''));

    final controller = _controllers[rowIndex]!;
    final controllerOperator = _controllerOperator[rowIndex]!;

    final secondLastIndex = cells.length - 4;
    final secondLastValue = (secondLastIndex >= 0)
        ? (cells[secondLastIndex].value?.toString() ?? '')
        : '';



    Widget buildInputField({String showType = "", required Color backgroundColor}) {
      Widget inputWidget;

      switch (showType) {
        case "varchar":
          inputWidget = Expanded(
            child: HoverBuilder(
              builder: (isHovered) {
                return RInputText(
                  labelText: '',
                  controller: controller,
                  maxLines: 1,
                  isEndContainerShow: true,
                  height: 25,
                  contentPadding: const EdgeInsets.only(
                      left: 10.0,
                      top: 4.0,
                      right: 10,
                      bottom: 4),
                  enabled: true,
                  textColor: AppThemes.color9,
                  bgColor: ColorConstants.transparent,
                  isSetting: true,
                  textFieldDecorationFilled: true,
                  hintTextColor: AppThemes.color8,
                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color9,
                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                  borderType: BorderType.Default,
                  cursorColor: AppThemes.color9,
                  fontSize: 12,
                  verticalGap: 14,
                  cornerRadius: 4,
                  hintTextString: "",
                  isValidationRequired: false,
                  borderWidth: 1,
                  fontWeight: FontWeight.w500,
                  inputType: InputType.Text,
                  isDropDownShow: false,
                  inputTextSuffixShow: false,
                  onEditingComplete: () {},
                  onValued: (val) {},
                  onChange: (String value) async {
                    },
                );

              }
            ),
          );
          break;


        case "datetime":
          inputWidget = Expanded(
            child: HoverBuilder(
              builder: (isHovered) {
                return Row(
                  children: [
                    Expanded(
                      child: RInputText(
                        labelText: '',
                        controller: controller,
                        maxLines: 1,
                        isEndContainerShow: true,
                        height: 25,
                        contentPadding: const EdgeInsets.only(
                            left: 10.0,
                            top: 4.0,
                            right: 10,
                            bottom: 4),
                        enabled: true,
                        textColor: AppThemes.color9,
                        bgColor: ColorConstants.transparent,
                        isSetting: true,
                        textFieldDecorationFilled: true,
                        hintTextColor: AppThemes.color8,
                        borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color9,
                        focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                        borderType: BorderType.Default,
                        cursorColor: AppThemes.color9,
                        fontSize: 12,
                        verticalGap: 14,
                        cornerRadius: 4,
                        hintTextString: "",
                        isValidationRequired: false,
                        borderWidth: 1,
                        fontWeight: FontWeight.w500,
                        inputType: InputType.Text,
                        isDropDownShow: false,
                        inputTextSuffixShow: false,
                        onEditingComplete: () {},
                        onValued: (val) {},
                        onChange: (String value) async {
                        },
                      ),
                    ),
                    const SizedBox(width: 5),
                    InkWell(
                      onTap: () async => await _pickDateTime(rowIndex),
                      child: RSVGIcon(
                        imageName: "calendar",
                        imagePath: "svg",
                        width: 17,
                        height: 17,
                        color: isHovered? AppThemes.blueHoverColor :  AppThemes.color9,
                      ),
                    ),
                  ],
                );
              }
            ),
          );
          break;
        case "int":
          inputWidget = Expanded(
            child: Row(
              children: [
                Expanded(
                  child: HoverBuilder(
                      builder: (isHovered) {
                        return RInputText(
                          labelText: '',
                          controller: controller,
                          maxLines: 1,
                          isEndContainerShow: true,
                          height: 25,
                          contentPadding: const EdgeInsets.only(
                              left: 10.0,
                              top: 4.0,
                              right: 10,
                              bottom: 4),
                          enabled: true,
                          textColor: AppThemes.color9,
                          bgColor: ColorConstants.transparent,
                          isSetting: true,
                          textFieldDecorationFilled: true,
                          hintTextColor: AppThemes.color8,
                          borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color9,
                          focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                          borderType: BorderType.Default,
                          cursorColor: AppThemes.color9,
                          fontSize: 12,
                          verticalGap: 14,
                          cornerRadius: 4,
                          hintTextString: "",
                          isValidationRequired: false,
                          borderWidth: 1,
                          fontWeight: FontWeight.w500,
                          inputType: InputType.Text,
                          isDropDownShow: false,
                          inputTextSuffixShow: false,
                          onEditingComplete: () {},
                          onValued: (val) {},
                          onChange: (String value) async {
                          },
                        );
                      }
                  )
                ),
              ],
            ),
          );
          break;

        default:
          inputWidget = Expanded(
            child: HoverBuilder(
              builder: (isHovered) {
                return RInputText(
                  labelText: '',
                  controller: controller,
                  maxLines: 1,
                  isEndContainerShow: true,
                  height: 25,
                  contentPadding: const EdgeInsets.only(
                      left: 10.0,
                      top: 4.0,
                      right: 10,
                      bottom: 4),
                  enabled: true,
                  textColor: AppThemes.color9,
                  bgColor: ColorConstants.transparent,
                  isSetting: true,
                  textFieldDecorationFilled: true,
                  hintTextColor: AppThemes.color8,
                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color9,
                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                  borderType: BorderType.Default,
                  cursorColor: AppThemes.color9,
                  fontSize: 12,
                  verticalGap: 14,
                  cornerRadius: 4,
                  hintTextString: "",
                  isValidationRequired: false,
                  borderWidth: 1,
                  fontWeight: FontWeight.w500,
                  inputType: InputType.Text,
                  isDropDownShow: false,
                  inputTextSuffixShow: false,
                  onEditingComplete: () {},
                  onValued: (val) {},
                  onChange: (String value) async {
                  },
                );
              }
            ),
          );
          break;
      }

      return Container(
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border(
            bottom: BorderSide(
              color: AppThemes.color4,
              width: 1,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 12.0, right: 8,top: 4, bottom: 4),
          child: Row(
            children: [inputWidget],
          ),
        ),
      );
    }


    return DataGridRowAdapter(
      cells: List.generate(cells.length, (index) {
        final cell = cells[index];
        final isSecondLast = index == (cells.length - 2);
        final isLastCell = index == (cells.length - 1);

        return MouseRegion(
          onEnter: (_) => hoverNotifier.value = true,
          onExit: (_) => hoverNotifier.value = false,
          child: ValueListenableBuilder<bool>(
            valueListenable: hoverNotifier,
            builder: (context, isHovered, _) {
              final cell = row.getCells()[index];
              final backgroundColor = rowIndex % 2 == 0
                  ? (isHovered ? AppThemes.color5 : AppThemes.color3)
                  : (isHovered ? AppThemes.color5 : AppThemes.color3);

              if (isLastCell) {
                if (secondLastValue.toLowerCase().contains('varchar')) {
                  return Container(
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: backgroundColor
                      ),
                      child: buildInputField(showType:"varchar",backgroundColor: backgroundColor)
                  );
                } else if (secondLastValue.toLowerCase().contains('datetime') ||
                    secondLastValue.toLowerCase().contains('timestamp')) {
                  return Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: AppThemes.color5,
                    ),
                    child: buildInputField(showType: "datetime",backgroundColor: backgroundColor),
                  );
                }else if (secondLastValue.toLowerCase().contains('int') ||
                    secondLastValue.toLowerCase().contains('tinyint')) {
                  return Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: backgroundColor
                    ),
                    child: buildInputField(showType: "int",backgroundColor: backgroundColor),
                  );
                }
                else {
                  return Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: backgroundColor
                    ),
                    child: buildInputField(backgroundColor: backgroundColor),
                  );
                }
              }

              if (isSecondLast) {
                if (secondLastValue.toLowerCase().contains('int')) {
                  /*controllerOperator.text="=";
                  if (!selectedValuesNotifier.containsKey(rowIndex)) {
                    selectedValuesNotifier[rowIndex] = ValueNotifier<String>('');
                  }
                  selectedValuesNotifier[rowIndex]!.value = "=";*/
                  if (controllerOperator.text.isEmpty) {
                    controllerOperator.text = "=";
                  }

                  selectedValuesNotifier.putIfAbsent(rowIndex, () => ValueNotifier<String>("="));
                  return Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      border: Border(
                        bottom: BorderSide(
                          color: AppThemes.color4,
                          width: 1,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 6.0, bottom: 6.0),
                      child: RPopupMenuButton(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 160),
                        padding: EdgeInsets.zero,
                          backgroundColor:AppThemes.canvasBg,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                            side: BorderSide(
                              color: AppThemes.color4, width: 0.8,
                            ),
                          ),
                        onTap: List.generate(_integerOperatorMenuArray.length, (selectedIndex) {
                          final item = _integerOperatorMenuArray[selectedIndex];
                          if (item['isGroup'] == true || item['isDivider'] == true) {
                            return () {}; // No-op for group/divider
                          }

                          return () {
                            controllerOperator.text=item['label'];
                            if (!selectedValuesNotifier.containsKey(rowIndex)) {
                              selectedValuesNotifier[rowIndex] = ValueNotifier<String>('');
                            }

                            if (selectedValuesNotifier[rowIndex]!.value == item['label']) {
                              selectedValuesNotifier[rowIndex]!.value = '';
                            } else {
                              selectedValuesNotifier[rowIndex]!.value = item['label'];
                            }
                          };
                        }),
                        children: List.generate(_integerOperatorMenuArray.length, (idx) {
                          final item = _integerOperatorMenuArray[idx];

                          if (item['isDivider'] == true) {
                            return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                          }

                          if (item['isGroup'] == true) {
                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  item['label'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 10,
                                    color: AppThemes.color9,
                                  ),
                                ),
                              ),
                            );
                          }

                          var rowNotifier = selectedValuesNotifier.putIfAbsent(
                            rowIndex, () => ValueNotifier<String>(''),
                          );

                          return ValueListenableBuilder<String>(
                              valueListenable: rowNotifier,
                              builder: (context, selectedValues, _) {
                                final isSelected = selectedValues == item['label'];
                                return Container(
                                  width: double.infinity,
                                  color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                                  child: ScrollConfiguration(
                                    behavior: MyCustomScrollBehavior(),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          Text(
                                            item['label'],
                                            style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400,
                                                color: AppThemes.color9
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }
                          );
                        }),
                        child: HoverBuilder(
                          builder: (isHovered) {
                            return IgnorePointer(
                              ignoring: true,
                              child: RInputText(
                                controller: controllerOperator,
                                readOnly: true,
                                isDense: true,
                                maxLines: 1,
                                labelText: '',
                                isEndContainerShow: true,
                                height: 25,
                                width: 155,
                                isValidationRequired: false,
                                borderWidth: 1,
                                textColor: AppThemes.color9,
                                bgColor: ColorConstants.transparent,
                                isSetting: true,
                                textFieldDecorationFilled: true,
                                hintTextColor: AppThemes.color8,
                                borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color9,
                                focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                borderType: BorderType.Default,
                                fontWeight: FontWeight.w400,
                                contentPadding: const EdgeInsets.only(left: 8, top: 6, right: 8, bottom: 6),
                                enabled: true,
                                fontSize: 12,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "",
                                inputType: InputType.Text,
                                isDropDownShow: false,
                                inputTextSuffixShow: false,
                                suffixIcon: Padding(
                                  padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                  child: InkWell(
                                    onTap: () {},
                                    child: RSVGIcon(
                                      imageName: "arrow_down",
                                      imagePath: "svg",
                                      height: 16.0,
                                      width: 16.0,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                ),
                                onChange: (val) {},
                                onTab: () {},
                              ),
                            );
                          }
                        )
                      ),
                    ),
                  );
                }
              /*  controllerOperator.text="LIKE";
                if (!selectedValuesNotifier.containsKey(rowIndex)) {
                  selectedValuesNotifier[rowIndex] = ValueNotifier<String>('');
                }
                selectedValuesNotifier[rowIndex]!.value = "LIKE";*/

                if (controllerOperator.text.isEmpty) {
                  controllerOperator.text = "LIKE";
                }
                selectedValuesNotifier.putIfAbsent(rowIndex, () => ValueNotifier<String>("LIKE"));
                return Container(
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    border: Border(
                      bottom: BorderSide(
                        color: AppThemes.color4,
                        width: 1,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 6.0, bottom: 6.0),
                    child: RPopupMenuButton(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 160),
                        padding: EdgeInsets.zero,
                        backgroundColor:AppThemes.canvasBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: BorderSide(
                            color: AppThemes.color4, width: 0.8,
                          ),
                        ),
                        onTap: List.generate(_stringOperatorMenuArray.length, (selectedIndex) {
                          final item = _stringOperatorMenuArray[selectedIndex];
                          if (item['isGroup'] == true || item['isDivider'] == true) {
                            return () {}; // No-op for group/divider
                          }

                          return () {
                            controllerOperator.text=item['label'];

                            if (!selectedValuesNotifier.containsKey(rowIndex)) {
                              selectedValuesNotifier[rowIndex] = ValueNotifier<String>('');
                            }

                            if (selectedValuesNotifier[rowIndex]!.value == item['label']) {
                              selectedValuesNotifier[rowIndex]!.value = '';
                            } else {
                              selectedValuesNotifier[rowIndex]!.value = item['label'];
                            }
                          };
                        }),
                        children: List.generate(_stringOperatorMenuArray.length, (idx) {
                          final item = _stringOperatorMenuArray[idx];

                          if (item['isDivider'] == true) {
                            return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                          }

                          if (item['isGroup'] == true) {
                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  item['label'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 10,
                                    color: AppThemes.color9,
                                  ),
                                ),
                              ),
                            );
                          }
                          var rowNotifier = selectedValuesNotifier.putIfAbsent(
                            rowIndex, () => ValueNotifier<String>(''),
                          );

                          return ValueListenableBuilder<String>(
                              valueListenable: rowNotifier,
                              builder: (context, selectedValues, _) {
                                final isSelected = selectedValues == item['label'];
                                return Container(
                                  width: double.infinity,
                                  color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                                  child: ScrollConfiguration(
                                    behavior: MyCustomScrollBehavior(),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          Text(
                                            item['label'],
                                            style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400,
                                                color: AppThemes.color9
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }
                          );
                        }),
                        child: HoverBuilder(
                          builder: (isHovered) {
                            return IgnorePointer(
                              ignoring: true,
                              child: RInputText(
                                controller: controllerOperator,
                                readOnly: true,
                                isDense: true,
                                maxLines: 1,
                                labelText: '',
                                isEndContainerShow: true,
                                height: 25,
                                width: 155,
                                isValidationRequired: false,
                                borderWidth: 1,
                                textColor: AppThemes.color9,
                                bgColor: ColorConstants.transparent,
                                isSetting: true,
                                textFieldDecorationFilled: true,
                                hintTextColor: AppThemes.color8,
                                borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color9,
                                focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                borderType: BorderType.Default,
                                fontWeight: FontWeight.w400,
                                contentPadding: const EdgeInsets.only(left: 8, top: 6, right: 8, bottom: 6),
                                enabled: true,
                                fontSize: 12,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "",
                                inputType: InputType.Text,
                                isDropDownShow: false,
                                inputTextSuffixShow: false,
                                suffixIcon: Padding(
                                  padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                  child: InkWell(
                                    onTap: () {},
                                    child: RSVGIcon(
                                      imageName: "arrow_down",
                                      imagePath: "svg",
                                      height: 16.0,
                                      width: 16.0,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                ),
                                onChange: (val) {},
                                onTab: () {},
                              ),
                            );
                          }
                        )
                    ),
                  ),
                );
              }


              return Container(
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  border: Border(
                    bottom: BorderSide(
                      color: AppThemes.color4,
                      width: 1,
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only( left: 12.0,right: 8.0, top: 4.0, bottom: 4.0),
                  child: RText(
                    text: (cell.value != null && cell.value.toString().trim().isNotEmpty)
                        ? cell.value.toString()
                        : '',
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppThemes.color9,
                    ),
                    maxLines: 2,    // Allow unlimited lines
                    overflow: TextOverflow.ellipsis,
                    // Enable wrapping
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  double getRowHeight(int rowIndex) {
    return _rowHeights[rowIndex] ?? 44;
  }

  void updateRowHeight(int rowIndex, double height) {
    _rowHeights[rowIndex] = height;
    notifyListeners();
  }
  void updateCellRowHeight(int rowIndex, double height) {
    _rowHeights[rowIndex] = height;
    notifyListeners();
  }


  void disposeControllers() {
    for (var c in _controllers.values) {
      c.dispose();
    }
    for (var c in _controllerOperator.values) {
      c.dispose();
    }

  }

  Future<void> _pickDateTime(int rowIndex) async {
    final now = DateTime.now();

    // Show DatePicker with custom theme
    final DateTime? pickedDate = await showDatePicker(
      context: _context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: AppThemes.getThemeData.copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            hoverColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
            timePickerTheme: TimePickerThemeData(
              dialTextColor: AppThemes.color8, // Clock number color
              hourMinuteTextColor: AppThemes.color8, //Text color for hour & minute
              //hourMinuteColor: Colors.red, // Background of hour/minute

            ),
            // You can modify specific properties for DatePicker here
            colorScheme: AppThemes.getThemeData.colorScheme.copyWith(
              primary: AppThemes.commonTabIndicatorColor,  // Calendar header background color
              onPrimary: Colors.white,     // Header text color
              onSurface: Theme.of(_context).secondaryHeaderColor,     // Body text color
            ),
            dialogTheme: DialogThemeData(
              backgroundColor: Theme.of(_context).scaffoldBackgroundColor,  // Background color of the dialog
            ),  // Background color of the dialog
            textTheme: TextTheme(
              titleLarge: TextStyle(color: AppThemes.color8),
              bodyMedium: TextStyle(color: AppThemes.color8),
              labelLarge: TextStyle(color: AppThemes.color8),
              bodySmall: TextStyle(color:  AppThemes.color8),
              titleMedium: TextStyle(color: AppThemes.color8),
              titleSmall: TextStyle(color: AppThemes.color8),
              displayLarge: TextStyle(color: AppThemes.color8),
              displayMedium: TextStyle(color: AppThemes.color8),
              displaySmall: TextStyle(color: AppThemes.color8),
              headlineLarge: TextStyle(color: AppThemes.color8),
              headlineMedium: TextStyle(color: AppThemes.color8),
              headlineSmall: TextStyle(color: AppThemes.color8),
              bodyLarge: TextStyle(color: AppThemes.color8),
              labelMedium: TextStyle(color: AppThemes.color8),
              labelSmall: TextStyle(color: AppThemes.color8),
            ),

            inputDecorationTheme: InputDecorationTheme(
              hintStyle: TextStyle(color: Theme.of(_context).secondaryHeaderColor),
              labelStyle: TextStyle(color: Theme.of(_context).secondaryHeaderColor),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Theme.of(_context).secondaryHeaderColor, width: 1.5),
                borderRadius: BorderRadius.circular(8), // optional rounded corners
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppThemes.commonTabIndicatorColor, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
            ),



          ),
          child: child!,  // The actual DatePicker widget
        );
      },
    );

    if (pickedDate != null) {
      // Show TimePicker with custom theme (if needed)
      final TimeOfDay? pickedTime = await showTimePicker(
        context: _context,
        initialTime: TimeOfDay.fromDateTime(now),
        builder: (context, child) {
          return Theme(
            data: AppThemes.getThemeData.copyWith(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              hoverColor: Colors.transparent,
              splashFactory: NoSplash.splashFactory,
              timePickerTheme: TimePickerThemeData(
                dialTextColor: AppThemes.color8, // Clock number color
                hourMinuteTextColor: AppThemes.color8, //Text color for hour & minute
                //hourMinuteColor: Colors.red, // Background of hour/minute
              ),
              // You can modify specific properties for DatePicker here
              colorScheme: AppThemes.getThemeData.colorScheme.copyWith(
                primary: AppThemes.commonTabIndicatorColor,  // Calendar header background color
                onPrimary: Colors.white,     // Header text color
                onSurface: Theme.of(_context).secondaryHeaderColor,     // Body text color
              ),
              dialogTheme: DialogThemeData(
                backgroundColor: Theme.of(_context).scaffoldBackgroundColor,  // Background color of the dialog
              ),  // Background color of the dialog
              textTheme: TextTheme(
                titleLarge: TextStyle(color: AppThemes.color8),
                bodyMedium: TextStyle(color: AppThemes.color8),
                labelLarge: TextStyle(color: AppThemes.color8),
                bodySmall: TextStyle(color:  AppThemes.color8),
                titleMedium: TextStyle(color: AppThemes.color8),
                titleSmall: TextStyle(color: AppThemes.color8),
                displayLarge: TextStyle(color: AppThemes.color8),
                displayMedium: TextStyle(color: AppThemes.color8),
                displaySmall: TextStyle(color: AppThemes.color8),
                headlineLarge: TextStyle(color: AppThemes.color8),
                headlineMedium: TextStyle(color: AppThemes.color8),
                headlineSmall: TextStyle(color: AppThemes.color8),
                bodyLarge: TextStyle(color: AppThemes.color8),
                labelMedium: TextStyle(color: AppThemes.color8),
                labelSmall: TextStyle(color: AppThemes.color8),
              ),

              inputDecorationTheme: InputDecorationTheme(
                hintStyle: TextStyle(color: Theme.of(_context).secondaryHeaderColor),
                labelStyle: TextStyle(color: Theme.of(_context).secondaryHeaderColor),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Theme.of(_context).secondaryHeaderColor, width: 1.5),
                  borderRadius: BorderRadius.circular(8), // optional rounded corners
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppThemes.commonTabIndicatorColor, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),



            ),
            child: child!,  // The actual DatePicker widget
          );
        },
      );

      if (pickedTime != null) {
        final selectedDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        final isoString = selectedDateTime.toIso8601String();

        _controllers[rowIndex]?.text = isoString;
        notifyListeners();
      }
    }
  }


}

class HeightIndexTwoValues {
  final int heightIndex;
  final double height;

  HeightIndexTwoValues(this.heightIndex, this.height);
}
