import 'package:flutter/material.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';

import 'syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';

class DynamicInsertDataSource extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];

  DynamicInsertDataSource(List<NewDashboardInsertDataModel> data, BuildContext context)
      : _context = context {
    _rows = data.map((map) {
      final jsonData = map.toJson();

      final cells = jsonData.entries.map(
            (e) => DataGridCell(columnName: e.key, value: e.value),
      ).toList();

      return DataGridRow(cells: cells);
    }).toList();
  }

  @override
  List<DataGridRow> get rows => _rows;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final cells = row.getCells();

    return DataGridRowAdapter(
      cells: List.generate(cells.length, (index) {
        final cell = cells[index];
        final isPreviousLast = index == cells.length - 2;
        final isLast = index == cells.length - 1;
        // Regular text cell
        final displayText = (cell.value != null && cell.value.toString().trim().isNotEmpty)
            ? cell.value.toString()
            : '-';

        if(isLast){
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
                //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnName.length)),
                maxLines: 1,
                isEndContainerShow: true,
                height: 25,
                //width: 120,
                textColor: Theme.of(_context).colorScheme.onPrimary,
                contentPadding: const EdgeInsets.only(
                    left: 4.0,
                    top: 4.0,
                    right: 4,
                    bottom: 4),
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
                  /*ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnName: value);
                  BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));*/
                },
              ),
            ),
          );
        }

        if (isPreviousLast) {
          print("cell.value::${cell.value}");
          // Safely handle checkbox value
          final checkboxValue = (cell.value.toString().toUpperCase() == 'YES');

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
                value: checkboxValue,
                onChanged: (value) {},
                width: 14,
                height: 14,
                border: true,
                selectionColor: Theme.of(_context).secondaryHeaderColor,
                unSelectionBorderColor: Theme.of(_context).secondaryHeaderColor,
                selectionTickColor:Theme.of(_context).colorScheme.onPrimary,
              ),
            )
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
              text: displayText,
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
}
