import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/model/browse_data_model.dart';
import 'package:quick_diagram/home/model/new_column_model.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';




class DynamicInsertDataSource extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];

  DynamicInsertDataSource(List<Columns> data, BuildContext context)
      : _context = context {
    _rows = data.map((map) {
      final cells = [
        ...map.toJson().entries
            .where((e) => e.key != 'id' && e.key != 'privileges' && e.key!='collation' &&
            e.key!='key' && e.key!='default' && e.key!='extra' && e.key!='comment') // Filter here
            .map((e) => DataGridCell(columnName: e.key, value: e.value)),
        DataGridCell(columnName: 'Action', value: map),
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
      ...row.getCells().skip(1).map((cell) => Container(
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: Theme.of(_context).colorScheme.onSurface,
          border: Border(
            bottom: BorderSide(color: Theme.of(_context).scaffoldBackgroundColor, width: 2), // Vertical divider color

          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left:8.0, right:8),
          child: RText(
            text: cell.value?.toString() ?? '',
            style: TextStyleTypography.typoNormalStyle14.copyWith(
              fontWeight: FontWeight.w400,
              color: Theme.of(_context).secondaryHeaderColor,
            ),
          ),
        ),
      )),
      Container(
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color:Theme.of(_context).colorScheme.onSurface,
          border: Border(
            bottom: BorderSide(color: Theme.of(_context).scaffoldBackgroundColor, width: 2), // Vertical divider color

          ),
        ),
        child: Padding(
            padding: const EdgeInsets.only(left:8.0, right: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: (){},
                  child: RSVGIcon(
                    imageName: "edit_icon",
                    imagePath: "svg",
                    width: 15,
                    height: 15,
                    color: Theme.of(_context).colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(width: 14),
                InkWell(
                  onTap: (){},
                  child: RSVGIcon(
                    imageName: "deletes",
                    imagePath: "svg",
                    width: 15,
                    height: 15,
                    color: Theme.of(_context).colorScheme.onPrimary,
                  ),
                ),
              ],
            )
        ),
      ),
    ]);
  }
}

