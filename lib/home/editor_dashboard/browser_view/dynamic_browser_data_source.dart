import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/common_screen/common_tooltip.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/browser_delete_popup.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:quick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';

var browserCopy = false;
var browserEdit = false;
var browserOperationType = "";

/*class DynamicDataSource extends DataGridSource {
  final BuildContext _context;
  final Function(String)? onEditTap;
  final Function(String)? onCopyTap;
  final void Function(bool)? unCheckedRow;
  List<DataGridRow> _rows = [];
  final ValueNotifier<bool> checkAll;
  Map<DataGridRow, bool> _rowChecked = {};
  Color? rowHoverColor;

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
        ...map.toJson().entries.map((e) => DataGridCell(columnName: e.key, value: e.value)),
      ];
      final row = DataGridRow(cells: cells);
      _rowChecked[row] = checkAll.value;
      return row;
    }).toList();
  }

  @override
  List<DataGridRow> get rows => _rows;

  /// ✅ Getter to access selected rows from outside
  Map<DataGridRow, bool> get rowChecked => _rowChecked;


  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final rowIndex = _rows.indexOf(row) + 1;
    final isChecked = _rowChecked[row] ?? false;

    return DataGridRowAdapter(cells: [
      HoverBuilder(
        builder: (isHovered) {
          return Container(
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: rowIndex % 2 == 0
                  ? isHovered? AppThemes.color7 : AppThemes.color5
                  : isHovered? AppThemes.color7 : AppThemes.color5,
              border: Border(
                bottom: BorderSide(
                    color: AppThemes.color1, width: 2),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 25.0, right: 8.0),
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
                    unSelectionBorderColor: AppThemes.color8,
                    selectionTickColor: AppThemes.notificationCount,
                  ),
                  SizedBox(width: 14),
                  InkWell(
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
                    child: RSVGIcon(
                      imageName: "edit_icon",
                      imagePath: "svg",
                      width: 15,
                      height: 15,
                      color: AppThemes.color9,
                    ),
                  ),
                  SizedBox(width: 14),
                  InkWell(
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
                    child: RSVGIcon(
                      imageName: "copy",
                      imagePath: "svg",
                      width: 9,
                      height: 17,
                      color: AppThemes.color9,
                    ),
                  ),
                  SizedBox(width: 14),
                  InkWell(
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
                    child: RSVGIcon(
                      imageName: "deletes",
                      imagePath: "svg",
                      width: 15,
                      height: 15,
                      color: AppThemes.color9,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      ),
      ...row.getCells().skip(1).map(
            (cell) => HoverBuilder(
              builder: (isHovered) {
                return Container(
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                color: rowIndex % 2 == 0
                    ? isHovered? AppThemes.color7 : AppThemes.color5
                    : isHovered? AppThemes.color7 : AppThemes.color5,
                border: Border(
                  bottom: BorderSide(
                      color: AppThemes.color1,
                      width: 2),
                ),
                          ),
                          child: Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: RText(
                  text: cell.value?.toString() ?? '',
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppThemes.color8,
                  ),
                  textAlign: TextAlign.center,
                ),
                          ),
                        );
              }
            ),
      ),
    ]);
  }

  void toggleAll(bool value) {
    _rowChecked.updateAll((key, _) => value);
    notifyListeners();
  }
}*/

class DynamicDataSource extends DataGridSource {
  final BuildContext _context;
  final Function(String)? onEditTap;
  final Function(String)? onCopyTap;
  final void Function(bool)? unCheckedRow;
  final ValueNotifier<bool> checkAll;
  List<DataGridRow> _rows = [];
  Map<DataGridRow, bool> _rowChecked = {};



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
                  ? (isHovered ? AppThemes.color7 : AppThemes.color5)
                  : (isHovered ? AppThemes.color7 : AppThemes.color5);

              if (cell.columnName == 'action') {
                return _buildActionCell(row, isChecked, backgroundColor, index);
              }

              return Container(
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  border: Border(
                      bottom: BorderSide(color: AppThemes.color1, width: 2)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: RText(
                  text: cell.value?.toString() ?? '',
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppThemes.color8,
                  ),
                ),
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
        border: Border(bottom: BorderSide(color: AppThemes.color1, width: 2)),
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
              unSelectionBorderColor: AppThemes.color8,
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
}
