import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/new_dashboard_common_insert_view.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/grid_common/row_column_index.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';

class DynamicInsertDataSource extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];
  int? tableIndex;
  final Map<int, double> _rowHeights = {};
  final Map<int, ValueNotifier<bool>> _checkboxStates = {};
  Timer? _resizeDebounce;
  final Map<int, TextEditingController> _controllers;


  DynamicInsertDataSource(
      List<NewDashboardInsertDataModel> data,
      BuildContext context,
      int tableIndex,
      Map<int, TextEditingController> controllers,
      )  : _controllers = controllers,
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

    final controller = _controllers[rowIndex]!;

    final secondLastIndex = cells.length - 3;
    final secondLastValue = (secondLastIndex >= 0)
        ? (cells[secondLastIndex].value?.toString() ?? '')
        : '';
    final thirdLastIndex = cells.length - 2;
    final thirdLastValue = (thirdLastIndex >= 1)
        ? (cells[thirdLastIndex].value?.toString() ?? '')
        : '';
    final lastValue = cells.last.value?.toString() ?? '';
    print("thirdLastValue:$thirdLastValue");
    print("lastValue:$lastValue");
    print("browserOperationType:$browserOperationType");
    /*if(browserOperationType=="insert"){
      controller.text="";
    }*/


    _checkboxStates.putIfAbsent(rowIndex, () {
      var checkValue = _getCheckValue(rowIndex);
      if(controller.text.isNotEmpty){
        checkValue="NO";
      }
      return ValueNotifier<bool>(checkValue.toUpperCase() == "YES");
    });
    final checkboxNotifier = _checkboxStates[rowIndex]!;


    Widget buildInputField({String showType = "",required Color backgroundColor, String dataType = ""}) {
      Widget inputWidget;

      switch (showType) {
        case "varchar":
          inputWidget = Expanded(
            child:  HoverBuilder(
                builder: (isHovered) {
                return Stack(
                  children: [
                    SizedBox.expand(
                      child: Padding(
                        padding: const EdgeInsets.only(top:8, bottom: 8),
                        child: Container(
                          height: 25,
                          decoration: BoxDecoration(
                            color: ColorConstants.transparent,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: isHovered? AppThemes.blueHoverColor : AppThemes.color9,
                            ),
                          ),
                          padding: EdgeInsets.only(
                            left: 8,
                            right: 12, // Extra right padding to avoid overlapping icon
                            top: 0,
                            bottom: 0,
                          ),
                          child: TextField(
                            controller: controller,
                            maxLines: null,
                            expands: true,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppThemes.color9,
                              height: 1.5,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                            ),
                            onChanged: (value) {
                              _checkboxStates[rowIndex]!.value = false;
                            },
                            cursorColor: AppThemes.color9,
                          ),
                        ),
                      )
                    ),
                    Positioned(
                      right: 3,
                      bottom: 10,
                      child: GestureDetector(
                        onVerticalDragUpdate: (details) {
                          double newHeight =
                          (getRowHeight(headerSkipRowIndex) + details.primaryDelta!)
                              .clamp(44.0, MediaQuery.of(_context).size.height - 100);
                          updateRowHeight(_rows.indexOf(row)+1, newHeight);
                        },
                        child: Container(
                          child: Padding(
                            padding: const EdgeInsets.only(top:8.0, left: 8.0),
                            child: RSVGIcon(
                              imageName: "drag_icon",
                              imagePath: "svg",
                              height: 16.0,
                              width: 16.0,
                              color: isHovered? AppThemes.blueHoverColor : AppThemes.color9,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
            ),
          );
          break;


        case "datetime":
          inputWidget = Expanded(
            child: HoverBuilder(
                builder: (isHovered) {
                return Padding(
                  padding: const EdgeInsets.only(top:8, bottom: 8),
                  child: Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: isHovered? AppThemes.blueHoverColor : AppThemes.color9, width: 1),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: TextField(
                      controller: controller,
                      onChanged: (String value) async {
                        _checkboxStates[rowIndex]!.value = false;
                      },
                      keyboardType: TextInputType.datetime,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d{0,4}-\d{0,2}-\d{0,2}T\d{0,2}:\d{0,2}:\d{0,2}\.\d{0,3}Z$'),
                        ),
                      ],
                      textAlignVertical: TextAlignVertical.center,
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.color9,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        suffixIconConstraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        suffixIcon: InkWell(
                          onTap: () async => await _pickDateTime(rowIndex),
                          child: HoverBuilder(
                              builder: (isHovered) {
                                return RSVGIcon(
                                  imageName: "calendar",
                                  imagePath: "svg",
                                  width: 14,
                                  height: 14,
                                  color: isHovered?AppThemes.blueHoverColor:AppThemes.color9,
                                );
                              }
                          ),
                        ),
                      ),
                    ),
                  ),
                );

                 /* Row(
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
                          _checkboxStates[rowIndex]!.value = false;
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
                );*/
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
                          inputType: InputType.Number,
                          maxLength: 10000,
                          isDropDownShow: false,
                          inputTextSuffixShow: false,
                          onEditingComplete: () {},
                          onValued: (val) {},
                          onChange: (String value) async {
                            _checkboxStates[rowIndex]!.value = false;
                          },
                        );
                      }
                  ),
                ),
              ],
            ),
          );
          break;
        case "decimal":
          String input = dataType;

          final regex = RegExp(r'decimal\((\d+),\s*(\d+)\)');
          final match = regex.firstMatch(input);

          int? precision;
          int? scale;

          if (match != null) {
            precision = int.parse(match.group(1)!);
            scale = int.parse(match.group(2)!);
          }

          final int digitsBeforeDecimal = (precision ?? 10) - (scale ?? 0);
          inputWidget = Expanded(
            child: HoverBuilder(
                builder: (isHovered) {
                  return Padding(
                    padding: const EdgeInsets.only(top:8, bottom: 8),
                  child: Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: isHovered? AppThemes.blueHoverColor : AppThemes.color9, width: 1),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: TextField(
                      controller: controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(
                            r'^\d{0,' +
                                digitsBeforeDecimal.toString() +
                                r'}(\.\d{0,' +
                                (scale ?? 0).toString() +
                                r'})?$',
                          ),
                        ),
                      ],
                      onChanged: (String value) async {
                        _checkboxStates[rowIndex]!.value = false;
                      },
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.color9,
                      ),
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                );
              }
            )

            /*HoverBuilder(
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
                    inputType: InputType.Amount,
                    isDropDownShow: false,
                    inputTextSuffixShow: false,
                    onEditingComplete: () {},
                    onValued: (val) {},
                    onChange: (String value) async {
                      _checkboxStates[rowIndex]!.value = false;
                    },
                  );
                }
            ),*/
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
                      _checkboxStates[rowIndex]!.value = false;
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
                color: AppThemes.color4, width: 1
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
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
                    secondLastValue.toLowerCase().contains('timestamp')|| secondLastValue.toLowerCase().contains('date')) {
                  return Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: backgroundColor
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
                }else if (secondLastValue.toLowerCase().contains('decimal')) {
                  return Container(
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                        color: backgroundColor
                    ),
                    child: buildInputField(showType: "decimal",backgroundColor: backgroundColor,dataType: secondLastValue.toLowerCase()),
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
                return thirdLastValue.toLowerCase().contains('yes')?
                ValueListenableBuilder<bool>(
                  valueListenable: checkboxNotifier,
                  builder: (context, isChecked, _) {
                    final backgroundColor = rowIndex % 2 == 0
                        ? (hoverNotifier.value ? AppThemes.color5 : AppThemes.color3)
                        : (hoverNotifier.value ? AppThemes.color5 : AppThemes.color3);

                    return Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        border: Border(
                          bottom: BorderSide(
                              color: AppThemes.color4, width: 1
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: RCheckBox(
                          key: ValueKey('checkbox_${rowIndex}'),
                          value: isChecked,
                          onChanged: (value) {
                            checkboxNotifier.value = value ?? false;
                            _updateCheckValue(rowIndex, value == true ? "YES" : "NO");
                          },
                          width: 14,
                          height: 14,
                          border: true,
                          selectionColor: AppThemes.appBlueColor,
                          unSelectionBorderColor: AppThemes.color9,
                          selectionTickColor: AppThemes.notificationCountColor,
                        ),
                      ),
                    );
                  },
                ):
                Container(alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    border: Border(
                      bottom: BorderSide(
                          color: AppThemes.color4, width: 1
                      ),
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
                        color: AppThemes.color4, width: 1
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 12.0, right: 8,top: 8, bottom: 8),
                  child: RText(
                    text: (cell.value != null && cell.value.toString().trim().isNotEmpty)
                        ? cell.value.toString()
                        : '',
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      color:  AppThemes.color9,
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
    return _rowHeights[rowIndex] ?? 44.0;
  }

  void updateRowHeight(int rowIndex, double height) {
    _rowHeights[rowIndex] = height;
    notifyListeners();
  }

  String _getCheckValue(int rowIndex) {
    if (rowIndex >= 0 && rowIndex < _rows.length) {
      final jsonData = Map.fromEntries(
          _rows[rowIndex].getCells().map((cell) => MapEntry(cell.columnName, cell.value)));
      final model = NewDashboardInsertDataModel.fromJson(jsonData);
      return model.isNull ?? "NO"; // default to "NO"
    }
    return "NO";
  }

  void _updateCheckValue(int rowIndex, String newCheckValue) {
    if (rowIndex >= 0 && rowIndex < _rows.length) {
      if (newCheckValue == "YES") {
        _controllers[rowIndex]?.text = ""; // clear controller if checked
      }
    }
  }



  void disposeControllers() {
    for (var c in _controllers.values) {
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
              timePickerTheme: TimePickerThemeData(
                dialTextColor: AppThemes.color8, // <-- Clock number color
                hourMinuteTextColor: AppThemes.color8, // <-- Text color for hour & minute
                //hourMinuteColor: Colors.red, // <-- Background of hour/minute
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

        final isoString = selectedDateTime.toUtc().toIso8601String();
        _checkboxStates[rowIndex]!.value = false;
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
