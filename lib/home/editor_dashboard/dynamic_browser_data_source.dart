import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/model/browse_data_model.dart';
import 'package:quick_diagram/home/model/new_column_model.dart';
import 'package:quick_diagram/home/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


var browserCopy=false;
var browserEdit=false;
var browserOperationType="";
class DynamicDataSource extends DataGridSource {
  final BuildContext _context;
  final Function(String)? onEditTap;
  final Function(String)? onCopyTap;
  final void Function(bool)? unCheckedRow;
  List<DataGridRow> _rows = [];
  Map<DataGridRow, bool> _rowChecked = {};
  Color? rowHoverColor;
  //final bool checkAlls;
  final ValueNotifier<bool> checkAll;

  DynamicDataSource( List<BrowseData> data, BuildContext context, this.checkAll, {this.unCheckedRow,this.onEditTap,this.onCopyTap})
      : _context = context {
    _rows = data.map((map) {
      final cells = [
        DataGridCell(columnName: 'action', value: map),
        ...map.toJson().entries.map((e) => DataGridCell(columnName: e.key, value: e.value)),
      ];
      final row = DataGridRow(cells: cells);
      print("checkAlls::$checkAll");
      _rowChecked[row] = checkAll.value; // Initialize row checkboxes with checkAlls
      return row;
    }).toList();
  }

  @override
  List<DataGridRow> get rows => _rows;



  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final rowIndex = _rows.indexOf(row) + 1;
    final isChecked = _rowChecked[row] ?? false;

    return DataGridRowAdapter(cells: [
      MouseRegion(
        onEnter: (event) {
          rowHoverColor=Theme.of(_context).hoverColor;
        },
        onExit: (event) {
          rowHoverColor=ColorConstants.transparent;
        },
        child: Container(
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: rowIndex % 2 == 0 ? Theme.of(_context).colorScheme.shadow : Theme.of(_context).colorScheme.onSurface,
            border: Border(
              bottom: BorderSide(color: Theme.of(_context).scaffoldBackgroundColor, width: 2), // Vertical divider color

            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left:25.0, right: 8.0),
            child: Row(
              children: [
                RCheckBox(
                  value: isChecked,
                  onChanged: (value) {
                    /*final newValue = value ?? false;
                    _rowChecked[row] = newValue;

                    // Handle partial check
                    if (unCheckedRow != null) {
                      final anyUnchecked = _rowChecked.values.any((v) => !v);
                      unCheckedRow!(anyUnchecked);
                    }

                    notifyListeners();*/

                    final newValue = value ?? false;
                    _rowChecked[row] = newValue;

                    // 🔔 Return true or false to parent
                    if (unCheckedRow != null) {
                      unCheckedRow!(newValue); // ✅ Just return the value
                    }

                    // Update "anyUnchecked" logic
                    if (unCheckedRow != null) {
                      final anyUnchecked = _rowChecked.values.any((v) => !v);
                      unCheckedRow!(anyUnchecked);
                    }

                    notifyListeners();
                  },
                  width: 14,
                  height: 14,
                  border: true,
                  selectionColor: Theme.of(_context).secondaryHeaderColor,
                  unSelectionBorderColor: Theme.of(_context).secondaryHeaderColor,
                  selectionTickColor: Theme.of(_context).colorScheme.onPrimary,
                ),
                SizedBox(width: 14),
                InkWell(
                  onTap: (){
                    browserOperationType="edit";
                    browserEdit=true;
                    onCopyTap!("edit");
                    print("Ontap::${row.getCells().first.value}");
                    final browseData = row.getCells().first.value as BrowseData;
                    HomeBloc homeBloc= BlocProvider.of<HomeBloc>(_context,listen: false);
                    var homeState = homeBloc.state;
                    List<Columns> data=[];
                    data = List<Columns>.from(homeState.columnListMap[tableId]??[]);
                    List<NewDashboardInsertDataModel> newDashboardInsertList=[];
                    for(int i=0; i<data.length; i++){
                      NewDashboardInsertDataModel  newDashboardInsertDataModel=
                      NewDashboardInsertDataModel(column: data[i].name, type: data[i].type, isNull: data[i].columnNull,value:browseData.toJson()[data[i].name]?.toString() ?? "");
                      newDashboardInsertList.add(newDashboardInsertDataModel);
                    }
                    BlocProvider.of<HomeBloc>(_context)
                        .add(NewDashboardInsertListEvent(params: newDashboardInsertList));
                    },
                  child: RSVGIcon(
                    imageName: "edit_icon",
                    imagePath: "svg",
                    width: 15,
                    height: 15,
                    color: Theme.of(_context).colorScheme.onPrimary,
                  ),
                ),
                SizedBox(width: 14),
                InkWell(
                  onTap: (){
                    browserCopy=true;
                    browserOperationType="copy";
                    onEditTap!("copy");
                    print("Ontap::${row.getCells().first.value}");
                    final browseData = row.getCells().first.value as BrowseData;
                    HomeBloc homeBloc= BlocProvider.of<HomeBloc>(_context,listen: false);
                    var homeState = homeBloc.state;
                    List<Columns> data=[];
                    data = List<Columns>.from(homeState.columnListMap[tableId]??[]);
                    List<NewDashboardInsertDataModel> newDashboardInsertList=[];
                    for(int i=0; i<data.length; i++){
                      NewDashboardInsertDataModel  newDashboardInsertDataModel=
                      NewDashboardInsertDataModel(column: data[i].name, type: data[i].type, isNull: data[i].columnNull,value:browseData.toJson()[data[i].name]?.toString() ?? "");
                      newDashboardInsertList.add(newDashboardInsertDataModel);
                    }
                    BlocProvider.of<HomeBloc>(_context)
                        .add(NewDashboardInsertListEvent(params: newDashboardInsertList));
                  },
                  child: RSVGIcon(
                    imageName: "copy",
                    imagePath: "svg",
                    width: 9,
                    height: 17,
                    color: Theme.of(_context).colorScheme.onPrimary,
                  ),
                ),
                SizedBox(width: 14),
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
            ),
          ),
        ),
      ),
      ...row.getCells().skip(1).map((cell) => Container(
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: rowIndex % 2 == 0 ? Theme.of(_context).colorScheme.shadow : Theme.of(_context).colorScheme.onSurface,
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
            textAlign: TextAlign.center,

          ),
        ),
      )),
    ]);
  }

  void toggleAll(bool value) {
    _rowChecked.updateAll((key, _) => value);
    notifyListeners();
  }
}

