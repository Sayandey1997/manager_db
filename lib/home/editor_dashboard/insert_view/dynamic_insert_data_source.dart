import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/editor_dashboard/insert_view/new_dashboard_common_insert_view.dart';
import 'package:quick_diagram/home/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';
import '../syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';

class DynamicInsertDataSource extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];
  int? tableIndex;
  final Map<int, double> _rowHeights = {};



  // ✅ Store controllers and debounce timers per row
  final Map<int, TextEditingController> _controllers = {};
  final Map<int, Timer?> _debounceTimers = {};

  DynamicInsertDataSource(
      List<NewDashboardInsertDataModel> data,
      BuildContext context,
      int tableIndex, Map<int, TextEditingController> controllers,
      )   : _context = context,
        tableIndex = tableIndex {
    if (controllers != null) {
      _controllers.addAll(controllers!);
    }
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
    final cells = row.getCells();
    final rowIndex = _rows.indexOf(row);
    final headerSkipRowIndex = rowIndex+1;
    print("rowIndex $rowIndex");

    // ✅ create controller once per row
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

    String checkValue = _getCheckValue(rowIndex); // "YES" or "NO"
    bool isChecked = checkValue.toUpperCase() == "YES";


    Widget buildInputField({String showType = ""}) {
      Widget inputWidget;

      switch (showType) {
        case "varchar":
          inputWidget = Expanded(
            child:  Stack(
              children: [
                SizedBox.expand(
                  child: Padding(
                    padding: const EdgeInsets.only(top:3.0, bottom: 3.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(_context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: Theme.of(_context).dividerColor,
                        ),
                      ),
                      padding: EdgeInsets.only(
                        left: 8,
                        right: 8, // Extra right padding to avoid overlapping icon
                        top: 4,
                        bottom: 8,
                      ),
                      child: TextField(
                        controller: controller,
                        maxLines: null,
                        expands: true,
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(_context).colorScheme.onPrimary,
                          height: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration.collapsed(hintText: ""),
                        onChanged: (value) {
                          _debounceTimers[rowIndex]?.cancel();
                          _debounceTimers[rowIndex] = Timer(Duration(milliseconds: 500), () {
                            _updateCellValue(rowIndex, value);
                          });
                        },
                        cursorColor: Theme.of(_context).colorScheme.onPrimary,
                      ),
                    ),
                  )
                ),
                Positioned(
                  right: 0,
                  bottom: 3,
                  child: GestureDetector(
                    onVerticalDragUpdate: (details) {
                      double newHeight =
                      (getRowHeight(headerSkipRowIndex) + details.primaryDelta!)
                          .clamp(50.0, MediaQuery.of(_context).size.height - 100);
                      updateRowHeight(headerSkipRowIndex, newHeight);
                    },
                    child: RSVGIcon(
                      imageName: "left_angle_triangle",
                      imagePath: "svg",
                      height: 14.0,
                      width: 12.0,
                      color: Theme.of(_context).dividerColor,
                    ),
                  ),
                ),
              ],
            ),
          );
          break;


        case "datetime":
          inputWidget = Expanded(
            child: Row(
              children: [
                Expanded(
                  child: RInputText(
                    labelText: '',
                    controller: controller,
                    maxLines: 1,
                    isEndContainerShow: true,
                    height: 35,
                    textColor: Theme.of(_context).colorScheme.onPrimary,
                    contentPadding: const EdgeInsets.only(left: 4, top: 4, right: 4, bottom: 4),
                    enabled: true,
                    cursorColor: Theme.of(_context).colorScheme.onPrimary,
                    bgColor: ColorConstants.transparent,
                    hintTextColor: Theme.of(_context).hintColor,
                    fontSize: 13,
                    verticalGap: 14,
                    cornerRadius: 4,
                    hintTextString: "",
                    borderWidth: 0,
                    borderColor: Theme.of(_context).colorScheme.onPrimary,
                    focusColor: Theme.of(_context).colorScheme.onPrimary,
                    fontWeight: FontWeight.w500,
                    inputType: InputType.Text,
                    isDropDownShow: false,
                    inputTextSuffixShow: false,
                    onEditingComplete: () {},
                    onValued: (val) {},
                    onChange: (String value) async {
                      _debounceTimers[rowIndex]?.cancel();
                      _debounceTimers[rowIndex] = Timer(Duration(milliseconds: 500), () {
                        _updateCellValue(rowIndex, value);
                      });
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
                    color: Theme.of(_context).colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          );
          break;
        case "int":
          inputWidget = Expanded(
            child: Row(
              children: [
                Expanded(
                  child: RInputText(
                    labelText: '',
                    controller: controller,
                    maxLines: 1,
                    isEndContainerShow: true,
                    height: 35,
                    textColor: Theme.of(_context).colorScheme.onPrimary,
                    contentPadding: const EdgeInsets.only(left: 4, top: 4, right: 4, bottom: 4),
                    enabled: true,
                    cursorColor: Theme.of(_context).colorScheme.onPrimary,
                    bgColor: ColorConstants.transparent,
                    hintTextColor: Theme.of(_context).hintColor,
                    fontSize: 13,
                    verticalGap: 14,
                    cornerRadius: 4,
                    hintTextString: "",
                    borderWidth: 0,
                    borderColor: Theme.of(_context).colorScheme.onPrimary,
                    focusColor: Theme.of(_context).colorScheme.onPrimary,
                    fontWeight: FontWeight.w500,
                    inputType: InputType.Number,
                    isDropDownShow: false,
                    inputTextSuffixShow: false,
                    onEditingComplete: () {},
                    onValued: (val) {},
                    onChange: (String value) async {
                      _debounceTimers[rowIndex]?.cancel();
                      _debounceTimers[rowIndex] = Timer(Duration(milliseconds: 500), () {
                        _updateCellValue(rowIndex, value);
                      });
                    },
                  ),
                ),
              ],
            ),
          );
          break;

        default:
          inputWidget = Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top:4.0, bottom: 4.0),
              child: Container(
                height: 49,
                child: RInputText(
                  labelText: '',
                  controller: controller,
                  maxLines: 1,
                  isEndContainerShow: true,
                  height: 35,
                  textColor: Theme.of(_context).colorScheme.onPrimary,
                  contentPadding: const EdgeInsets.only(left: 4, top: 4, right: 4, bottom: 4),
                  enabled: true,
                  cursorColor: Theme.of(_context).colorScheme.onPrimary,
                  bgColor: ColorConstants.transparent,
                  hintTextColor: Theme.of(_context).hintColor,
                  fontSize: 13,
                  verticalGap: 14,
                  cornerRadius: 4,
                  hintTextString: "",
                  borderWidth: 0,
                  borderColor: Theme.of(_context).colorScheme.onPrimary,
                  focusColor: Theme.of(_context).colorScheme.onPrimary,
                  fontWeight: FontWeight.w500,
                  inputType: InputType.Text,
                  maxLength:500,
                  isDropDownShow: false,
                  inputTextSuffixShow: false,
                  onEditingComplete: () {},
                  onValued: (val) {},
                  onChange: (String value) async {
                    _debounceTimers[rowIndex]?.cancel();
                    _debounceTimers[rowIndex] = Timer(Duration(milliseconds: 500), () {
                      _updateCellValue(rowIndex, value);
                    });
                  },
                ),
              ),
            ),
          );
          break;
      }

      return Container(
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: Theme.of(_context).colorScheme.onSurface,
          border: Border(
            bottom: BorderSide(
              color: Theme.of(_context).scaffoldBackgroundColor,
              width: 2,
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

        if (isLastCell) {
          if (secondLastValue.toLowerCase().contains('varchar')) {
            return Container(
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: Theme.of(_context).colorScheme.onSurface,
                ),
                child: buildInputField(showType:"varchar")
            );
          } else if (secondLastValue.toLowerCase().contains('datetime') ||
              secondLastValue.toLowerCase().contains('timestamp')) {
            return Container(
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: Theme.of(_context).colorScheme.onSurface,
              ),
              child: buildInputField(showType: "datetime"),
            );
          }else if (secondLastValue.toLowerCase().contains('int') ||
              secondLastValue.toLowerCase().contains('tinyint')) {
            return Container(
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: Theme.of(_context).colorScheme.onSurface,
              ),
              child: buildInputField(showType: "int"),
            );
          }
          else {
            return Container(
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: Theme.of(_context).colorScheme.onSurface,
              ),
              child: buildInputField(),
            );
          }
        }

        if (isSecondLast) {
          return Container(
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: Theme.of(_context).colorScheme.onSurface,
              border: Border(
                bottom: BorderSide(
                  color: Theme.of(_context).scaffoldBackgroundColor,
                  width: 2,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: RCheckBox(
                value: isChecked,
                onChanged: (value) {
                  _updateCheckValue(rowIndex, value == true ? "YES" : "NO");
                },
                width: 14,
                height: 14,
                border: true,
                selectionColor: Theme.of(_context).secondaryHeaderColor,
                unSelectionBorderColor: Theme.of(_context).secondaryHeaderColor,
                selectionTickColor: Theme.of(_context).colorScheme.onPrimary,
              ),
            ),
          );
        }

        return Container(
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: Theme.of(_context).colorScheme.onSurface,
            border: Border(
              bottom: BorderSide(
                color: Theme.of(_context).scaffoldBackgroundColor,
                width: 2,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8.0),
            child: RText(
              text: (cell.value != null && cell.value.toString().trim().isNotEmpty)
                  ? cell.value.toString()
                  : '-',
              style: TextStyleTypography.typoNormalStyle14.copyWith(
                fontWeight: FontWeight.w400,
                color: Theme.of(_context).secondaryHeaderColor,
              ),
              maxLines: 2,    // Allow unlimited lines
              overflow: TextOverflow.ellipsis,
                 // Enable wrapping
            ),
          ),
        );
      }),
    );
  }



  double getRowHeight(int rowIndex) {
    return _rowHeights[rowIndex] ?? 49.0;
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
      final oldRow = _rows[rowIndex];
      final oldCells = oldRow.getCells();
      final jsonData =
      Map.fromEntries(oldCells.map((cell) => MapEntry(cell.columnName, cell.value)));

      var updatedModel =
      NewDashboardInsertDataModel.fromJson(jsonData).copyWith(isNull: newCheckValue);

      if (newCheckValue == "YES") {
        updatedModel = updatedModel.copyWith(value: "");
        _controllers[rowIndex]?.text = ""; // clear controller if checked
      }

      final updatedCells = updatedModel.toJson().entries
          .map((e) => DataGridCell(columnName: e.key, value: e.value))
          .toList();

      _rows[rowIndex] = DataGridRow(cells: updatedCells);

      final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
      final homeState = homeBloc.state;
      final modelLists =
      List<List<NewDashboardInsertDataModel>>.from(homeState.newDashboardInsertModelList ?? []);

      if (tableIndex! >= 0 && tableIndex! < modelLists.length) {
        final modelList = List<NewDashboardInsertDataModel>.from(modelLists[tableIndex!]);
        modelList[rowIndex] = updatedModel;
        modelLists[tableIndex!] = modelList;

        homeBloc.add(NewDashboardCellUpdateEvent(params: modelLists));
      }

      //notifyListeners();
    }
  }

  void _updateCellValue(int rowIndex, String newValue) {
    if (rowIndex >= 0 && rowIndex < _rows.length) {
      final oldRow = _rows[rowIndex];
      final oldCells = oldRow.getCells();
      final jsonData =
      Map.fromEntries(oldCells.map((cell) => MapEntry(cell.columnName, cell.value)));

      var updatedModel =
      NewDashboardInsertDataModel.fromJson(jsonData).copyWith(value: newValue);

      if (newValue.trim().isNotEmpty) {
        updatedModel = updatedModel.copyWith(isNull: "NO");
      }

      final updatedCells = updatedModel.toJson().entries
          .map((e) => DataGridCell(columnName: e.key, value: e.value))
          .toList();

      _rows[rowIndex] = DataGridRow(cells: updatedCells);

      final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
      final homeState = homeBloc.state;
      final modelLists =
      List<List<NewDashboardInsertDataModel>>.from(homeState.newDashboardInsertModelList ?? []);

      if (tableIndex! >= 0 && tableIndex! < modelLists.length) {
        final modelList = List<NewDashboardInsertDataModel>.from(modelLists[tableIndex!]);
        modelList[rowIndex] = updatedModel;
        modelLists[tableIndex!] = modelList;

        homeBloc.add(NewDashboardCellUpdateEvent(params: modelLists));
      }

      notifyListeners();
    }
  }

  void disposeControllers() {
    _controllers.values.forEach((c) => c.dispose());
    _debounceTimers.values.forEach((t) => t?.cancel());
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
              bodyMedium: TextStyle(
                color: Theme.of(_context).secondaryHeaderColor, // Text color inside the calendar
              ),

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
                bodyMedium: TextStyle(
                  color: Theme.of(_context).secondaryHeaderColor, // Text color inside the calendar
                ),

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
        _updateCellValue(rowIndex, isoString);
      }
    }
  }


}

class HeightIndexTwoValues {
  final int heightIndex;
  final double height;

  HeightIndexTwoValues(this.heightIndex, this.height);
}
