import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';




class DynamicSearchDataSourceShimmer extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];

  DynamicSearchDataSourceShimmer(List<Map<String, dynamic>> data, BuildContext context)
      : _context = context {
    _rows = data.map((map) {
      final cells = [
        ...map.entries.map((e) => DataGridCell(columnName: e.key, value: e.value)),
      ];
      return DataGridRow(cells: cells);
    }).toList();
  }

  @override
  List<DataGridRow> get rows => _rows;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final rowIndex = _rows.indexOf(row) + 1;
    return DataGridRowAdapter(cells: [
      ...row.getCells().map((cell) => Container(
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color:AppThemes.color5,
          border: Border(
            bottom: BorderSide( color:AppThemes.color2, width: 2), // Vertical divider color

          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left:12.0, right:8),
          child: Container(
            width: 29,
            height: 10,
            decoration: BoxDecoration(
              color: AppThemes.color4,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      )),
    ]);
  }
}

