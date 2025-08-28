import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/Common/common_all/common_tooltip.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/browser_delete_popup.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/new_dashboard_common_browser_view.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

var browserCopy = false;
var browserEdit = false;
var browserOperationType = "";

var lastEditingCellIndex = null;
var lastEditingRowIndex = null;
class DynamicDataSource extends DataGridSource {
  final BuildContext _context;
  final Function(String)? onEditTap;
  final Function(String)? onCopyTap;
  final void Function(bool)? unCheckedRow;
  final ValueNotifier<bool> checkAll;
  List<DataGridRow> _rows = [];
  Map<DataGridRow, bool> _rowChecked = {};
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, FocusNode> _focusNodes = {};


  // Controller to manage tooltips
  final Map<String, JustTheController> _tooltipControllers = {};
  JustTheController? _tooltipController;
  // Method to get or create a tooltip controller for a given index
  JustTheController _getTooltipController(String index) {
    return _tooltipControllers.putIfAbsent(index, () => JustTheController());
  }
  String editTooltipText="Edit";
  String copyTooltipText="Copy";
  String deleteTooltipText="Delete";

  DynamicDataSource(
      List<BrowseData> data,
      BuildContext context,
      this.checkAll, {
        this.unCheckedRow,
        this.onEditTap,
        this.onCopyTap,
      }) : _context = context {
    _rows = data.map((map) {
      final cells = [
        DataGridCell(columnName: 'action', value: map),
        ...map.toJson().entries.map(
                (e) => DataGridCell(columnName: e.key, value: e.value)),
      ];
      final row = DataGridRow(cells: cells);
      _rowChecked[row] = checkAll.value;
      return row;
    }).toList();
  }

  @override
  List<DataGridRow> get rows => _rows;

  Map<DataGridRow, bool> get rowChecked => _rowChecked;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final rowIndex = _rows.indexOf(row) + 1;
    final isChecked = _rowChecked[row] ?? false;
    final hoverNotifier = ValueNotifier<bool>(false);

    // track which cell is being edited in this row
    final ValueNotifier<int?> editingCellIndex = ValueNotifier<int?>(null);

    return DataGridRowAdapter(
      cells: List.generate(row.getCells().length, (index) {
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

              if (cell.columnName == 'action') {
                return _buildActionCell(row, isChecked, backgroundColor, index);
              }

              return ValueListenableBuilder<int?>(
                valueListenable: editingCellIndex,
                builder: (context, editingIndex, __) {

                  final isEditing = editingIndex == index;

                  if (isEditing) {
                    lastEditingCellIndex=editingIndex;
                    lastEditingRowIndex=rowIndex;
                    final key = '${rowIndex}_$index';

                    final controller = _controllers.putIfAbsent(
                      key, () => TextEditingController(
                        text: cell.value?.toString() ?? '',
                      ),
                    );

                    final focusNode = _focusNodes.putIfAbsent(
                      key, () => FocusNode(),
                    );

                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (focusNode.canRequestFocus) {
                        focusNode.requestFocus();
                      }
                    });


                    final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                    final homeState = homeBloc.state;
                    final columns = List<Columns>.from(
                      homeState.columnListMap[Constants.tableId] ?? [],
                    );
                    final cells = row.getCells()[index];
                    final cellColumnName = cells.columnName;
                    final columnInfo = columns.firstWhere(
                          (c) => c.name == cellColumnName,
                      orElse: () => Columns(),
                    );
                    final columnType = columnInfo.type ?? "";

                    print("Column: $cellColumnName, Type: $columnType, Value: ${cells.value}");

                    if (columnType.toLowerCase().contains('varchar')) {
                      return Container(
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: backgroundColor,
                            border: Border.all(color: AppThemes.fixColor3, width: 1),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: buildInputField(showType:"varchar",backgroundColor: backgroundColor,
                              controller: controller,focusNode: focusNode,
                              cell: cell, index: index, row: row,key: key,editingCellIndex: editingCellIndex,rowIndex:rowIndex)
                      );
                    } else if (columnType.toLowerCase().contains('datetime') ||
                        columnType.toLowerCase().contains('timestamp')|| columnType.toLowerCase().contains('date')) {
                      return Container(
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          border: Border.all(color: AppThemes.fixColor3, width: 1),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: buildInputField(showType: "datetime",backgroundColor: backgroundColor,
                            controller: controller,focusNode: focusNode,
                            cell: cell, index: index, row: row,key: key,editingCellIndex: editingCellIndex,rowIndex:rowIndex),
                      );
                    }else if (columnType.toLowerCase().contains('int') ||
                        columnType.toLowerCase().contains('tinyint')) {
                      return Container(
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          border: Border.all(color: AppThemes.fixColor3, width: 1),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: buildInputField(showType: "int",backgroundColor: backgroundColor,
                            controller: controller,focusNode: focusNode,
                            cell: cell, index: index, row: row,key: key,editingCellIndex: editingCellIndex,rowIndex:rowIndex),
                      );
                    }else if (columnType.toLowerCase().contains('decimal')) {
                      return Container(
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          border: Border.all(color: AppThemes.fixColor3, width: 1),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: buildInputField(showType: "decimal",backgroundColor: backgroundColor,
                            controller: controller,focusNode: focusNode,dataType: columnType.toLowerCase(),
                            cell: cell, index: index, row: row,key: key,editingCellIndex: editingCellIndex,rowIndex:rowIndex),
                      );
                    }
                    else {
                      return Container(
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          border: Border.all(color: AppThemes.fixColor3, width: 1),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: buildInputField(backgroundColor: backgroundColor,
                            controller: controller,focusNode: focusNode,
                            cell: cell, index: index, row: row,key: key,editingCellIndex: editingCellIndex,rowIndex:rowIndex),
                      );
                    }
                  }

                  // Normal cell (view mode)
                  return GestureDetector(
                    onDoubleTap: () {
                      // Set the new editing index
                      editingCellIndex.value = index;
                    },
                    child: Container(
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        border: Border(
                          bottom:
                          BorderSide(color: AppThemes.color4, width: 1),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: RText(
                        text: cell.value?.toString() ?? '',
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      }),
    );
  }


  Widget _buildActionCell(DataGridRow row, bool isChecked, Color backgroundColor, int rowIndex) {
    return Container(
      width: 160,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(bottom: BorderSide(color: AppThemes.color4, width: 1)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 12.0, right: 8.0),
        child: Row(
          children: [
            RCheckBox(
              value: isChecked,
              onChanged: (value) {
                final newValue = value ?? false;
                _rowChecked[row] = newValue;

                if (unCheckedRow != null) {
                  final anyUnchecked = _rowChecked.values.any((v) => !v);
                  unCheckedRow!(anyUnchecked);
                }

                notifyListeners();
              },
              width: 14,
              height: 14,
              border: true,
              selectionColor: AppThemes.appBlueColor,
              unSelectionBorderColor: AppThemes.color9,
              selectionTickColor: AppThemes.notificationCountColor,
            ),
            SizedBox(width: 14),
            _buildEditIcon(row, rowIndex),
            SizedBox(width: 14),
            _buildCopyIcon(row, rowIndex),
            SizedBox(width: 14),
            _buildDeleteIcon(row, rowIndex),
          ],
        ),
      ),
    );
  }


  Widget _buildEditIcon(DataGridRow row, int rowIndex) {
    final ValueNotifier<bool> isHoveredNotifier = ValueNotifier(false);
    return MouseRegion(
      onEnter: (_) => isHoveredNotifier.value = true,
      onExit: (_) => isHoveredNotifier.value = false,
      child: InkWell(
        onTap: () {
          final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
          final homeState = homeBloc.state;
          final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
          if(primaryKeyList.isEmpty){
            showToastMessage(ctx!, false, "Current selection does not contain a unique column. Grid edit features are not available. ");
          }else{
            browserOperationType = "edit";
            browserEdit = true;
            onEditTap!("edit");
            final browseData = row.getCells().first.value as BrowseData;
            final data = List<Columns>.from(homeState.columnListMap[Constants.tableId] ?? []);
            final newDashboardInsertList = data.map((column) => NewDashboardInsertDataModel(
              column: column.name,
              type: column.type,
              isNull: "No",
              value: browseData.toJson()[column.name]?.toString() ?? "",
            )).toList();

            BlocProvider.of<HomeBloc>(_context).add(
              NewDashboardInsertListEvent(
                params: [newDashboardInsertList],
              ),
            );
          }
        },
        onHover: (isHovered) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final controller = _getTooltipController("$rowIndex 1");

            try {
              if (isHovered) {
                if (_tooltipController != null && _tooltipController != controller) {
                  try {
                    _tooltipController?.hideTooltip();
                  } catch (_) {
                    // Ignore if previous tooltip wasn't ready
                  }
                }
                controller.showTooltip();
                _tooltipController = controller;
              } else {
                controller.hideTooltip();
                if (_tooltipController == controller) {
                  _tooltipController = null;
                }
              }
            } catch (e) {
              // Tooltip hasn't been attached yet — ignore
            }
          });
        },
        child:ValueListenableBuilder<bool>(
            valueListenable: isHoveredNotifier,
            builder: (_, isHovered, child) {
            return CommonToolTip(
              key: ValueKey('tooltip_length$rowIndex 1'),
              controller: _getTooltipController("$rowIndex 1"),
              backgroundColor: AppThemes.color4,
              text: editTooltipText,
              preferredDirection: AxisDirection.up,
              borderRadius: BorderRadius.circular(10),
              elevation: 0.0,
              boxShadow: [],
              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                fontWeight: FontWeight.w400,
                color: AppThemes.color9,
              ),
              child: RSVGIcon(
                imageName: "edit_icon",
                imagePath: "svg",
                width: 15,
                height: 15,
                color: isHovered? AppThemes.color9 : AppThemes.color9,
              ),
            );
          }
        ),
      ),
    );
  }

  Widget _buildCopyIcon(DataGridRow row, int rowIndex) {
    final ValueNotifier<bool> isHoveredNotifier = ValueNotifier(false);
    return MouseRegion(
      onEnter: (_) => isHoveredNotifier.value = true,
      onExit: (_) => isHoveredNotifier.value = false,
      child: InkWell(
        onTap: () {
          final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
          final homeState = homeBloc.state;
          final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
          if(primaryKeyList.isEmpty){
            showToastMessage(ctx!, false, "Current selection does not contain a unique column. Grid Copy features are not available. ");
          }
          else{
            browserCopy = true;
            browserOperationType = "copy";
            onCopyTap!("copy");
            final browseData = row.getCells().first.value as BrowseData;
            final data = List<Columns>.from(homeState.columnListMap[Constants.tableId] ?? []);

            final newDashboardInsertList = data.map((column) => NewDashboardInsertDataModel(
              column: column.name,
              type: column.type,
              isNull: "No",
              value: browseData.toJson()[column.name]?.toString() ?? "",
            )).toList();

            BlocProvider.of<HomeBloc>(_context).add(
              NewDashboardInsertListEvent(
                params: [newDashboardInsertList],
              ),
            );
          }
        },
        onHover: (isHovered) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final controller = _getTooltipController("$rowIndex 2");

            try {
              if (isHovered) {
                if (_tooltipController != null && _tooltipController != controller) {
                  try {
                    _tooltipController?.hideTooltip();
                  } catch (_) {
                    // Ignore if previous tooltip wasn't ready
                  }
                }
                controller.showTooltip();
                _tooltipController = controller;
              } else {
                controller.hideTooltip();
                if (_tooltipController == controller) {
                  _tooltipController = null;
                }
              }
            } catch (e) {
              // Tooltip hasn't been attached yet — ignore
            }
          });
        },
        child: ValueListenableBuilder<bool>(
            valueListenable: isHoveredNotifier,
            builder: (_, isHovered, child) {
            return CommonToolTip(
              key: ValueKey('tooltip_length$rowIndex 2'),
              controller: _getTooltipController("$rowIndex 2"),
              backgroundColor: AppThemes.color4,
              text: copyTooltipText,
              preferredDirection: AxisDirection.up,
              borderRadius: BorderRadius.circular(10),
              elevation: 0.0,
              boxShadow: [],
              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                fontWeight: FontWeight.w400,
                color: AppThemes.color9,
              ),
              child: RSVGIcon(
                imageName: "copy",
                imagePath: "svg",
                width: 9,
                height: 17,
                color: isHovered?AppThemes.color9:AppThemes.color9,
              ),
            );
          }
        ),
      ),
    );
  }

  Widget _buildDeleteIcon(DataGridRow row, int rowIndex) {
    final ValueNotifier<bool> isHoveredNotifier = ValueNotifier(false);

    return MouseRegion(
      onEnter: (_) => isHoveredNotifier.value = true,
      onExit: (_) => isHoveredNotifier.value = false,
      child: InkWell(
        onTap: () {
          final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
          final homeState = homeBloc.state;
          final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
          if(primaryKeyList.isEmpty){
            showToastMessage(ctx!, false, "Current selection does not contain a unique column. Grid delete features are not available. ");
          }else{
            showDialog(
              context: _context,
              builder: (BuildContext context) {
                return BlocListener<HomeBloc, HomeState>(
                  listenWhen: (previous, current) =>
                  (previous.isBrowseLoadingMap[Constants.tableId] ?? false) && !(current.isBrowseLoadingMap[Constants.tableId] ?? false),
                  listener: (context, state) {Navigator.pop(context);},
                  child: BrowserDeletePopup(
                    onCancelTap: () {
                      Navigator.pop(context);
                    },
                    onDeleteTap: () {
                      final browseData = row.getCells().first.value as BrowseData;
                      final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
                      final homeState = homeBloc.state;
                      final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
                      final columnList = List<Columns>.from(homeState.columnListMap[Constants.tableId] ?? []);

                      final newDashboardInsertList = columnList.map((col) => NewDashboardInsertDataModel(
                        column: col.name,
                        type: col.type,
                        isNull: "No",
                        value: browseData.toJson()[col.name]?.toString() ?? "",
                      )).toList();

                      final tableRecords = newDashboardInsertList.map((e) => e.toJson()).toList();

                      final primaryKeyColumn = primaryKeyList.isNotEmpty
                          ? primaryKeyList[0].columnName
                          : "";
                      final processedTableRecord = {
                        for (var rec in tableRecords)
                          if (rec["column"] == primaryKeyColumn)
                            rec["column"]: rec["value"]
                      };

                      homeBloc.add(BrowserDeleteEvent(params: {
                        "inputData": {
                          "db_name": Constants.dbName,
                          "table_name": Constants.tableName,
                          "table_id": Constants.tableId,
                          "primary_key_column": primaryKeyColumn,
                          "table_records": [processedTableRecord]
                        }
                      }));
                    },
                  ),
                );
              },
            );
          }
        },
        onHover: (hover) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final controller = _getTooltipController("$rowIndex 3");
            try {
              if (hover) {
                if (_tooltipController != null && _tooltipController != controller) {
                  try {
                    _tooltipController?.hideTooltip();
                  } catch (_) {}
                }
                controller.showTooltip();
                _tooltipController = controller;
              } else {
                controller.hideTooltip();
                if (_tooltipController == controller) {
                  _tooltipController = null;
                }
              }
            } catch (_) {}
          });
        },
        child: ValueListenableBuilder<bool>(
          valueListenable: isHoveredNotifier,
          builder: (_, isHovered, child) {
            return CommonToolTip(
              key: ValueKey('tooltip_length$rowIndex 3'),
              controller: _getTooltipController("$rowIndex 3"),
              backgroundColor: AppThemes.color4,
              text: deleteTooltipText,
              preferredDirection: AxisDirection.up,
              borderRadius: BorderRadius.circular(10),
              elevation: 0.0,
              boxShadow: [],
              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                fontWeight: FontWeight.w400,
                color: AppThemes.color9,
              ),
              child: RSVGIcon(
                imageName: "deletes",
                imagePath: "svg",
                width: 15,
                height: 15,
                color: isHovered ? AppThemes.redHoverColor:AppThemes.color9,
              ),
            );
          },
        ),
      ),
    );
  }



  void toggleAll(bool value) {
    _rowChecked.updateAll((key, _) => value);
    notifyListeners();
  }

  Widget buildInputField({String showType = "",required Color backgroundColor, required TextEditingController controller,
    required FocusNode focusNode,  required int index, required DataGridRow row, required DataGridCell cell,
    required String key, required ValueNotifier<int?> editingCellIndex, required int rowIndex, String dataType = ""}) {
    Widget inputWidget;

    switch (showType) {
      case "varchar":
        inputWidget = TextField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.text,
          onSubmitted: (newValue) async {
            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");
            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: newValue,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = newValue;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }





              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: newValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }

            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
          },
          onTapOutside: (_) async {
            /*editingCellIndex.value = null;

            final key = '${rowIndex}_$index';
            _controllers.remove(key);
            _focusNodes.remove(key);*/

            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");
            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: controller.text,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = controller.text;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }





              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: controller.text,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }

            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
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
        );
        break;


      case "datetime":
        inputWidget = TextField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.datetime,
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r'^\d{0,4}-\d{0,2}-\d{0,2}T\d{0,2}:\d{0,2}:\d{0,2}\.\d{0,3}Z$'),
            ),
          ],
          textAlignVertical: TextAlignVertical.center,
          onSubmitted: (newValue) async {
            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");
            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: newValue,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = newValue;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }





              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: newValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }

            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
          },
          onTapOutside: (_) async {
            /*editingCellIndex.value = null;

            final key = '${rowIndex}_$index';
            _controllers.remove(key);
            _focusNodes.remove(key);*/

            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");
            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: controller.text,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = controller.text;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }





              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: controller.text,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }

            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
          },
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
              onTap: () async => await _pickDateTime(rowIndex: rowIndex, controller: controller,
                editingCellIndex: editingCellIndex,index: index,),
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
        );
        break;
      case "int":
        inputWidget = TextField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          onSubmitted: (newValue) async {
            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");
            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: newValue,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = newValue;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: newValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }

            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
          },
          onTapOutside: (_) async {
            /*editingCellIndex.value = null;

            final key = '${rowIndex}_$index';
            _controllers.remove(key);
            _focusNodes.remove(key);*/

            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");
            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: controller.text,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = controller.text;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }





              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: controller.text,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }

            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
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
        );
        break;
      case "decimal":
        String input = dataType;

        final regex = RegExp(r'decimal\((\d+),\s*(\d+)\)');
        final match = regex.firstMatch(input);

        int? precision;
        int? scale;

        if (match != null) {
          precision = int.parse(match.group(1)!); // total digits
          scale = int.parse(match.group(2)!);     // digits after decimal
          print("Precision: $precision");
          print("Scale: $scale");
        }

        final int digitsBeforeDecimal = (precision ?? 10) - (scale ?? 0);

        inputWidget = TextField(
          controller: controller,
          focusNode: focusNode,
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
          onSubmitted: (newValue) async {
            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");

            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: newValue,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            print("status:: $status");
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = newValue;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: newValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }

            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
          },
          onTapOutside: (_) async {
            /*editingCellIndex.value = null;

            final key = '${rowIndex}_$index';
            _controllers.remove(key);
            _focusNodes.remove(key);*/

            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");

            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: controller.text,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            print("status:: $status");
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = controller.text;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: controller.text,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }

            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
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
        );
        break;
      default:
        inputWidget = TextField(
          controller: controller,
          focusNode: focusNode,
          onSubmitted: (newValue) async {
            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");
            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: newValue,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = newValue;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }





              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: newValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
          },
          onTapOutside: (_) async {
            /*editingCellIndex.value = null;

            final key = '${rowIndex}_$index';
            _controllers.remove(key);
            _focusNodes.remove(key);*/
            final oldValue = row.getCells()[index].value;
            print("oldValue $oldValue");
            row.getCells()[index] = DataGridCell<Object>(
              columnName: cell.columnName,
              value: controller.text,
            );

            final processedRow = {
              for (final c in row.getCells())
                if (c.columnName != 'action') c.columnName: c.value
            };

            final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
            final homeState = homeBloc.state;
            final primaryKeyList =
            List<PrimaryKeys>.from(homeState.primaryKeyListMap[
            Constants.tableId] ??
                []);
            final primaryKeyColumn = primaryKeyList.isNotEmpty
                ? primaryKeyList[0].columnName
                : "";
            final processedTableRecords = [processedRow];

            final completer = Completer<bool>();
            homeBloc.add(BrowserCellEditEvent(params: {
              "inputData": {
                "db_name": Constants.dbName,
                "table_name": Constants.tableName,
                "table_id": Constants.tableId,
                "action_type": "edit",
                "primary_key_column": primaryKeyColumn,
                "table_records": processedTableRecords
              }
            }, completer: completer));
            bool status = await completer.future;
            if (status) {

              final filteredBrowseDataNotifierLists =
              List<BrowseData>.from(
                filteredBrowseDataNotifier.value ?? [],
              );
              final primaryKeyValue = row
                  .getCells()
                  .firstWhere((c) => c.columnName == primaryKeyColumn)
                  .value;
              print("primaryKeyValue $primaryKeyValue");

              final rowIndex = filteredBrowseDataNotifierLists.indexWhere(
                    (data) => data.toJson()[primaryKeyColumn] == primaryKeyValue,
              );
              print("rowIndex $rowIndex");
              if (rowIndex != -1) {
                // Example: update the row at that index
                final updatedRow = filteredBrowseDataNotifierLists[rowIndex];
                updatedRow.toJson()[cell.columnName] = controller.text;

                filteredBrowseDataNotifierLists[rowIndex] = updatedRow;
                filteredBrowseDataNotifier.value = filteredBrowseDataNotifierLists;

                print("Updated row at index $rowIndex");
              }





              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: controller.text,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] =
                  DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            else{
              print("Rollback to old value: $oldValue");

              row.getCells()[index] = DataGridCell<Object>(
                columnName: cell.columnName,
                value: oldValue,
              );

              final rowIndexInSource = _rows.indexOf(row);
              _rows[rowIndexInSource] = DataGridRow(cells: row.getCells());
              notifyListeners();
            }
            // cleanup controller + focusNode
            _controllers.remove(key);
            _focusNodes.remove(key);

            editingCellIndex.value = null;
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
        );
        break;
    }

    return inputWidget;
  }
  Future<void> _pickDateTime(
      {required int rowIndex, required TextEditingController controller, required ValueNotifier<int?> editingCellIndex,
        required int index}) async {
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
        controller.text = isoString;


      }
    }
  }
}
