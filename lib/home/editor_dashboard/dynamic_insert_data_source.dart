import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';
import 'syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';

class DynamicInsertDataSource extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];
  int? tableIndex;


  DynamicInsertDataSource(
      List<NewDashboardInsertDataModel> data,
      BuildContext context,
      int tableIndex,
      )   : _context = context,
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
    final cells = row.getCells();
    final rowIndex = _rows.indexOf(row);

    return DataGridRowAdapter(
      cells: List.generate(cells.length, (index) {
        final cell = cells[index];
        final isPreviousLast = index == cells.length - 2;
        final isLast = index == cells.length - 1;

        String checkValue = _getCheckValue(rowIndex); // "YES" or "NO"
        bool isChecked = checkValue.toUpperCase() == "YES";

        String originalValue = cells[index].value?.toString() ?? '';
        String displayText = (!isChecked)
            ? (originalValue.isNotEmpty ? originalValue : '')
            : ''; // Clear if checked

        if (isLast) {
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
              child: RInputText(
                labelText: '',
                controller: TextEditingController(text: displayText)
                  ..selection = TextSelection.fromPosition(
                    TextPosition(offset: displayText.length),
                  ),
                maxLines: 1,
                isEndContainerShow: true,
                height: 25,
                textColor: Theme.of(_context).colorScheme.onPrimary,
                contentPadding: const EdgeInsets.only(
                    left: 4.0, top: 4.0, right: 4, bottom: 4),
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
                  _updateCellValue(rowIndex, value);
                },
              ),
            ),
          );
        }

        if (isPreviousLast) {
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
                unSelectionBorderColor:
                Theme.of(_context).secondaryHeaderColor,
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
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: RText(
              text: (cell.value != null && cell.value.toString().trim().isNotEmpty)
                  ? cell.value.toString()
                  : '-',
              style: TextStyleTypography.typoNormalStyle14.copyWith(
                fontWeight: FontWeight.w400,
                color: Theme.of(_context).secondaryHeaderColor,
              ),
              textAlign: TextAlign.left,
              maxLines: 1,
            ),
          ),
        );
      }),
    );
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
      final jsonData = Map.fromEntries(
          oldCells.map((cell) => MapEntry(cell.columnName, cell.value)));

      var updatedModel = NewDashboardInsertDataModel.fromJson(jsonData)
          .copyWith(isNull: newCheckValue);

      // ✅ if checkbox is checked → clear value
      if (newCheckValue == "YES") {
        updatedModel = updatedModel.copyWith(value: "");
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

  void _updateCellValue(int rowIndex, String newValue) {
    if (rowIndex >= 0 && rowIndex < _rows.length) {
      final oldRow = _rows[rowIndex];
      final oldCells = oldRow.getCells();
      final jsonData = Map.fromEntries(
          oldCells.map((cell) => MapEntry(cell.columnName, cell.value)));

      var updatedModel = NewDashboardInsertDataModel.fromJson(jsonData)
          .copyWith(value: newValue);

      // ✅ if typing → force uncheck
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
}


