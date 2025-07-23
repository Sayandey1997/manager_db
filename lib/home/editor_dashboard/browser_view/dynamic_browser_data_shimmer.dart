import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';




class DynamicDataShimmer extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];

  DynamicDataShimmer(List<Map<String, dynamic>> data, BuildContext context)
      : _context = context {
    _rows = data.map((map) {
      final cells = [
        DataGridCell(columnName: 'actionactionactionaction', value: map), // full row for icon actions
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
      Container(
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color:AppThemes.color5,
          border: Border(
            bottom: BorderSide( color:AppThemes.color2, width: 2), // Vertical divider color

          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left:12.0, right: 8.0),
          child: Row(
            children: [
              Container(
                width: 11,
                height: 10,
                decoration: BoxDecoration(
                  color:AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              SizedBox(width: 14),
              Container(
                width: 9,
                height: 10,
                decoration: BoxDecoration(
                  color:AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              SizedBox(width: 14),
              Container(
                width: 9,
                height: 10,
                decoration: BoxDecoration(
                  color:AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              SizedBox(width: 14),
              Container(
                width: 9,
                height: 10,
                decoration: BoxDecoration(
                  color:AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ),
      ),
      ...row.getCells().skip(1).map((cell) => Container(
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color:AppThemes.color5,
          border: Border(
            bottom: BorderSide( color:AppThemes.color2, width: 2), // Vertical divider color

          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left:8.0, right:8),
          child: Container(
            width: 29,
            height: 10,
            decoration: BoxDecoration(
              color:AppThemes.color4,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      )),
    ]);
  }
}

