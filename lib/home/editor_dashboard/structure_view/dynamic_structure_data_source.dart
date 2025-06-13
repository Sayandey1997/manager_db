import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/common_screen/common_tooltip.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/new_dashboard_structure_view.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/structure_column_delete_popup.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';




class DynamicStructureDataSource extends DataGridSource {
  final BuildContext _context;
  List<DataGridRow> _rows = [];
  final Function(String)? onEditTap;
  final void Function(bool)? unCheckedRow;
  final ValueNotifier<bool> checkAll;
  Map<DataGridRow, bool> _rowChecked = {};
  // Controller to manage tooltips
  final Map<String, JustTheController> _tooltipControllers = {};
  JustTheController? _tooltipController;
  // Method to get or create a tooltip controller for a given index
  JustTheController _getTooltipController(String index) {
    return _tooltipControllers.putIfAbsent(index, () => JustTheController());
  }
  String editTooltipText="Edit";
  String deleteTooltipText="Drop";


  DynamicStructureDataSource(List<Columns> data, BuildContext context,this.checkAll, {
    this.unCheckedRow,
    this.onEditTap,
  })
      : _context = context {
    _rows = data.map((map) {
      final cells = [
        DataGridCell(columnName: 'Checkbox', value: map),
        DataGridCell(columnName: 'Hash', value: map),
        ...map.toJson().entries
            .where((e) => e.key != 'id' && e.key != 'privileges') // Filter here
            .map((e) => DataGridCell(columnName: e.key, value: e.value)),
        DataGridCell(columnName: 'Action', value: map),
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
    final actualRowIndex = _rows.indexOf(row);
    final rowIndex = _rows.indexOf(row) + 1;
    final isChecked = _rowChecked[row] ?? false;
    final hoverNotifier = ValueNotifier<bool>(false);
    return DataGridRowAdapter(cells: List.generate(row.getCells().length, (index) {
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

            if (cell.columnName == 'Checkbox') {
              return Container(
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  border: Border(
                    bottom: BorderSide(color: AppThemes.color1, width: 2), // Vertical divider color

                  ),
                ),
                child: Padding(
                    padding: const EdgeInsets.only(left:12.0, right: 8.0),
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
                      ],
                    )
                ),
              );
            }
            if (cell.columnName == 'Hash') {
              return Container(
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  border: Border(
                    bottom: BorderSide(color: AppThemes.color1, width: 2), // Vertical divider color

                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left:8.0, right: 8.0),
                  child: RText(
                    text: rowIndex.toString(),
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppThemes.color8,
                    ),
                  ),
                ),
              );
            }
            if (cell.columnName == 'Action') {
              final ValueNotifier<bool> isEditHoveredNotifier = ValueNotifier(false);
              final ValueNotifier<bool> isDropHoveredNotifier = ValueNotifier(false);
              return Container(
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  border: Border(
                    bottom: BorderSide(color: AppThemes.color1, width: 2), // Vertical divider color

                  ),
                ),
                child: Padding(
                    padding: const EdgeInsets.only(left:8.0, right: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MouseRegion(
                          onEnter: (_) => isEditHoveredNotifier.value = true,
                          onExit: (_) => isEditHoveredNotifier.value = false,
                          child: InkWell(
                            onTap: (){
                              onEditTap!("structureEdit");
                              columnModificationType="structureEdit";
                              final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
                              final homeState = homeBloc.state;
                              final data = List<Columns>.from(homeState.structureListMap[Constants.tableId] ?? []);


                              String? rawDefault = data[actualRowIndex].columnDefault?.toString();
                              String columnDefaultDisplay;

                              if (rawDefault == null) {
                                columnDefaultDisplay = "NULL";
                              } else if (rawDefault.trim().isEmpty) {
                                columnDefaultDisplay = "NONE";
                              } else if (rawDefault.toLowerCase().contains("current_timestamp")) {
                                columnDefaultDisplay = "current_timestamp";
                              } else {
                                columnDefaultDisplay = "As defined:";
                              }
                              String rawType = data[actualRowIndex].type.toString().trim();
                              String extractedValue="";

                              final regex = RegExp(r'\(([^)]+)\)$'); // Matches content inside the last parentheses if at the end

                              final match = regex.firstMatch(rawType);
                              if (match != null) {
                                extractedValue = match.group(1)??""; // e.g., "100" or "10,2"
                              }

                              List<ColumnModelClass> newList = [];
                              newList.add(ColumnModelClass(
                                  columnName: data[actualRowIndex].name.toString(),
                                  columnOldName: data[actualRowIndex].name.toString(),
                                  columnId: data[actualRowIndex].id.toString(),
                                  oldColumnId: data[actualRowIndex].id.toString(),
                                  columnType: extractBaseType(data[actualRowIndex].type.toString()),
                                  oldColumnType: extractBaseType(data[actualRowIndex].type.toString()),
                                  columnLength: extractedValue,
                                  oldColumnLength: extractedValue,
                                  columnDefault: data[actualRowIndex].key=="PRI" ? "None": columnDefaultDisplay,
                                  oldColumnDefault: data[actualRowIndex].key=="PRI" ? "None": columnDefaultDisplay,
                                  columnDefaultValue: data[actualRowIndex].columnDefault,
                                  oldColumnDefaultValue: data[actualRowIndex].columnDefault,
                                  columnCollation: data[actualRowIndex].collation?.toString() ?? "",
                                  oldColumnCollation: data[actualRowIndex].collation?.toString() ?? "",
                                  columnAttributes: "",
                                  oldColumnAttributes: "",
                                  columnNull: data[actualRowIndex].columnNull.toString().toLowerCase().contains('yes'),
                                  oldColumnNull: data[actualRowIndex].columnNull.toString().toLowerCase().contains('yes'),
                                  columnIndex: data[actualRowIndex].key.toString(),
                                  oldColumnIndex: data[actualRowIndex].key.toString(),
                                  columnAI: data[actualRowIndex].extra.toString().toLowerCase().contains('auto_increment'),
                                  oldColumnAI: data[actualRowIndex].extra.toString().toLowerCase().contains('auto_increment'),
                                  columnComment: data[actualRowIndex].comment.toString(),
                                  oldColumnComment: data[actualRowIndex].comment.toString(),
                                  columnVirtuality: "",
                                  oldColumnVirtuality: "",
                                  columnVirtualityValue: "",
                                  oldColumnVirtualityValue: "",
                                  columnMoveType: "",
                                  oldColumnMoveType: "",
                                  columnMediaType: "",
                                  oldColumnMediaType: "",
                                  columnDisplayTransformation: "",
                                  oldColumnDisplayTransformation: "",
                                  columnDisplayTransformationOption: "",
                                  oldColumnDisplayTransformationOption: "",
                                  columnInputTransformation: "",
                                  oldColumnInputTransformation: "",
                                  columnInputTransformationOption: "",
                                  oldColumnInputTransformationOption: ""
                              ));

                              BlocProvider.of<HomeBloc>(_context).add(NewDashboardSelectEditListEvent(params: newList));

                            },
                            onHover: (isHovered) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                final controller = _getTooltipController("$index 1");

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
                                valueListenable: isEditHoveredNotifier,
                                builder: (_, isHovered, child) {
                                return CommonToolTip(
                                  key: ValueKey('tooltip_length$index 1'),
                                  controller: _getTooltipController("$index 1"),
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
                                    color: isHovered ? AppThemes.color9 : AppThemes.color9,
                                  ),
                                );
                              }
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        MouseRegion(
                          onEnter: (_) => isDropHoveredNotifier.value = true,
                          onExit: (_) => isDropHoveredNotifier.value = false,
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: _context,
                                builder: (BuildContext context) {
                                  return BlocListener<HomeBloc, HomeState>(
                                    listenWhen: (previous, current) =>
                                    (previous.isStructureLoadingMap[Constants.tableId] ?? false) && !(current.isStructureLoadingMap[Constants.tableId] ?? false),
                                    listener: (context, state) {
                                      Navigator.pop(context);
                                    },
                                    child: StructureColumnDeletePopup(
                                      onCancelTap: () {
                                        Navigator.pop(context);
                                      },
                                      onDeleteTap: () {
                                        final homeBloc = BlocProvider.of<HomeBloc>(_context, listen: false);
                                        final homeState = homeBloc.state;
                                        final data = List<Columns>.from(homeState.structureListMap[Constants.tableId] ?? []);
                                        List<String> columnNames = [];
                                        columnNames.add(data[actualRowIndex].name??"");
                                        homeBloc.add(StructureColumnDeleteEvent(params: {
                                          "inputData": {
                                            "db_name": Constants.dbName,
                                            "table_name": Constants.tableName,
                                            "table_id": Constants.tableId,
                                            "modification_type": "drop",
                                            "action_type": "execute",
                                            "drop_columns": columnNames
                                          }
                                        }));
                                      },
                                      title: "Delete Column?",
                                      message: "Are you sure you want to delete this column?",
                                    ),
                                  );
                                },
                              );
                            },
                            onHover: (isHovered) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                final controller = _getTooltipController("$index 2");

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
                                valueListenable: isDropHoveredNotifier,
                                builder: (_, isHovered, child) {
                                return CommonToolTip(
                                  key: ValueKey('tooltip_length$rowIndex 2'),
                                  controller: _getTooltipController("$index 2"),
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
                                    color: isHovered? AppThemes.redHoverColor : AppThemes.color9,
                                  ),
                                );
                              }
                            ),
                          ),
                        ),
                      ],
                    )
                ),
              );
            }

            return Container(
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: backgroundColor,
                border: Border(
                  bottom: BorderSide(color: AppThemes.color1, width: 2),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                child: RText(
                  text: cell.value.toString(),
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppThemes.color8,
                  ),
                ),
              ),
            );

          },
        ),
      );
    }),




    );

  }
  void toggleAll(bool value) {
    _rowChecked.updateAll((key, _) => value);
    notifyListeners();
  }
  String extractBaseType(String rawType) {
    final match = RegExp(r'^([a-zA-Z]+)').firstMatch(rawType);
    return match != null ? match.group(1)! : rawType;
  }
}

