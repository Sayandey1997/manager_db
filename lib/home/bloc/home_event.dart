import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/home/editor_dashboard/search_view/model/NewDashboardSearchDataModel.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/database_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/dot_pan_end_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/hover_arrow_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_database_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/node_tap_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/path_relationShip_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/position_dot_type_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/selection_arrow_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_position_model.dart';



class HomeEvent extends Equatable {

  @override
  List<Object?> get props => [];
}


class SelectTableEvent extends HomeEvent {
  final TableDetails? selectedSchemaTableModel;
  SelectTableEvent({this.selectedSchemaTableModel});

  @override
  List<Object?> get props => [selectedSchemaTableModel];
}

class DatabaseToggleExpansionEvent extends HomeEvent {
  final String nodeId;
  DatabaseToggleExpansionEvent(this.nodeId);
  @override
  List<Object?> get props => [nodeId];
}
class ToggleExpansionEvent extends HomeEvent {
  final String nodeId;
  ToggleExpansionEvent(this.nodeId);
  @override
  List<Object?> get props => [nodeId];
}
class SqlColumnSelectionEvent extends HomeEvent {
  final String nodeId;
  final bool nodeValue;
  SqlColumnSelectionEvent(this.nodeId, this.nodeValue);
  @override
  List<Object?> get props => [nodeId, nodeValue];
}
class HoverNodeEvent extends HomeEvent {
  final String nodeId;
  final bool isEntering;
  HoverNodeEvent(this.nodeId, this.isEntering);
  @override
  List<Object?> get props => [nodeId, isEntering];
}
class HoverTableEvent extends HomeEvent {
  final String dbId;
  final String tableId;
  final bool isEntering;
  HoverTableEvent(this.dbId, this.tableId, this.isEntering);
  @override
  List<Object?> get props => [dbId, tableId, isEntering];
}

class SelectColumnEvent extends HomeEvent{
  final String? selectedRowId;
  SelectColumnEvent(this.selectedRowId);
  @override
  List<Object?> get props => [selectedRowId];
}

class SelectBothColumnAndTable extends HomeEvent{
  final String? selectedRowId;
  final TableDetails? selectedSchemaTableModel;
  SelectBothColumnAndTable(this.selectedRowId, this.selectedSchemaTableModel);
  @override
  List<Object?> get props => [selectedRowId,selectedSchemaTableModel];
}

class HoverArrow extends HomeEvent{
  final HoverArrowModel? hoverArrowTapModel;
  HoverArrow(this.hoverArrowTapModel);
  @override
  List<Object?> get props => [hoverArrowTapModel];
}

class HoverPullingArrow extends HomeEvent{
  final HoverArrowModel? hoverArrowPullModel;
  HoverPullingArrow(this.hoverArrowPullModel);
  @override
  List<Object?> get props => [hoverArrowPullModel];
}

class PathRelation extends HomeEvent{
  final String dbId;
  final PathRelationShipModel? pathRelationShipModel;
  PathRelation({required this.pathRelationShipModel, required this.dbId});
  @override
  List<Object?> get props => [pathRelationShipModel,dbId];
}
class NodeTapModelWithRelationPathEvent extends HomeEvent{
  final String dbId;
  final List<List<NodeTapModel?>>? nodeTapModelWithRelationPath;
  NodeTapModelWithRelationPathEvent({required this.nodeTapModelWithRelationPath,required this.dbId});
  @override
  List<Object?> get props => [nodeTapModelWithRelationPath, dbId];
}

class UpdateRelationEvent extends HomeEvent{
  final  int relationIndex;
  final String relation;
  final String type;
  final String dbId;
  UpdateRelationEvent({
    required this.relationIndex,
    required this.relation,
    required this.type,
    required this.dbId
  });
  @override
  List<Object?> get props => [relationIndex,relation,type,dbId];
}
class TablePositionsEvent extends HomeEvent{
  final String dbId;
  final  Map<String, List<TablePositionModel>>? tablePositions;
  TablePositionsEvent({required this.tablePositions,required this.dbId,});
  @override
  List<Object?> get props => [tablePositions,dbId];
}
class UpdateSingleTablePositionEvent extends HomeEvent {
  final String dbId;
  final String tableId;
  final Offset newOffset;

  UpdateSingleTablePositionEvent({
    required this.dbId,
    required this.tableId,
    required this.newOffset,
  });

  @override
  List<Object?> get props => [dbId, tableId, newOffset];
}


class RemoveTablePosition extends HomeEvent{
  final TablePositionModel tablePositionModel;
  final String dbId;
  RemoveTablePosition(this.tablePositionModel, this.dbId);
  @override
  List<Object?> get props => [tablePositionModel, dbId];
}


class TableColumnHeightWidthEvent extends HomeEvent{
  final  List<TableColumnHeightWidthModel>? tableColumnHeightWidth;
  TableColumnHeightWidthEvent({required this.tableColumnHeightWidth});
  @override
  List<Object?> get props => [tableColumnHeightWidth];
}
class RemoveTableColumnHeightWidth extends HomeEvent{
  final TableColumnHeightWidthModel tableColumnHeightWidthModel;
  RemoveTableColumnHeightWidth(this.tableColumnHeightWidthModel);
  @override
  List<Object?> get props => [tableColumnHeightWidthModel];
}

class RemoveTableNodeTapModelWithRelationPath extends HomeEvent{
  final List<NodeTapModel> nodeTapModelWithRelationPath;
  RemoveTableNodeTapModelWithRelationPath(this.nodeTapModelWithRelationPath);
  @override
  List<Object?> get props => [nodeTapModelWithRelationPath];
}
class RemoveColumnNodeTapModelWithRelationPath extends HomeEvent{
  final List<NodeTapModel> nodeTapModelWithRelationPath;
  RemoveColumnNodeTapModelWithRelationPath(this.nodeTapModelWithRelationPath);
  @override
  List<Object?> get props => [nodeTapModelWithRelationPath];
}


class DotPanStartNotifierEvent extends HomeEvent{
  final  List<DotPanEndModel?>? dotPanStartNotifierList;
  DotPanStartNotifierEvent(this.dotPanStartNotifierList);
  @override
  List<Object?> get props => [dotPanStartNotifierList];
}
class DotPanEndNotifierEvent extends HomeEvent{
  final  List<DotPanEndModel?>? dotPanEndNotifierList;
  DotPanEndNotifierEvent(this.dotPanEndNotifierList);
  @override
  List<Object?> get props => [dotPanEndNotifierList];
}
class DotPositionsNotifierEvent extends HomeEvent{
  final  List<List<PositionDotTypeModel>> dotPositionsNotifierList;
  DotPositionsNotifierEvent(this.dotPositionsNotifierList);
  @override
  List<Object?> get props => [dotPositionsNotifierList];
}

class SelectionTapArrow extends HomeEvent{
  final SelectionArrowModel? selectionArrowTapModel;
  SelectionTapArrow(this.selectionArrowTapModel);
  @override
  List<Object?> get props => [selectionArrowTapModel];
}

class SelectionPullingArrow extends HomeEvent{
  final SelectionArrowModel? selectionArrowPullModel;
  SelectionPullingArrow(this.selectionArrowPullModel);
  @override
  List<Object?> get props => [selectionArrowPullModel];
}

class UpdateScalableEvent extends HomeEvent{
  final bool? isScalable;
  UpdateScalableEvent({this.isScalable});
  @override
  List<Object?> get props => [isScalable];
}

class CreateNewTable extends HomeEvent{
  final TableModelClass tableModelClass;
  CreateNewTable(this.tableModelClass);
  @override
  List<Object?> get props => [tableModelClass];
}


class UpdateTableColumn extends HomeEvent{
  final ColumnModelClass columnModelClass;
  UpdateTableColumn(this.columnModelClass);
  @override
  List<Object?> get props => [columnModelClass];
}

class UpdateTable extends HomeEvent{
  final TableModelClass tableModelClass;
  UpdateTable(this.tableModelClass);
  @override
  List<Object?> get props => [tableModelClass];
}

class RemoveTable extends HomeEvent{
  final TableModelClass tableModelClass;
  RemoveTable(this.tableModelClass);
  @override
  List<Object?> get props => [tableModelClass];
}

class RemoveTableColumn extends HomeEvent {
  final String columnId;
  RemoveTableColumn(this.columnId);

  @override
  List<Object?> get props => [columnId];
}
class DatabaseSchemaEvent extends HomeEvent{
  final Map<String, dynamic> params;
  DatabaseSchemaEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class DatabaseDetailsEvent extends HomeEvent{
  final Map<String, dynamic> params;
  DatabaseDetailsEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class DatabaseDetailsRefreshEvent extends HomeEvent{
  final Map<String, dynamic> params;
  DatabaseDetailsRefreshEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class SchemaLoadingEvent extends HomeEvent{
  final bool? isSchemaLoading;
  SchemaLoadingEvent(this.isSchemaLoading);
  @override
  List<Object?> get props => [isSchemaLoading];
}
class SchemaSaveLoadingEvent extends HomeEvent{
  final bool? isSchemaSaveLoading;
  SchemaSaveLoadingEvent(this.isSchemaSaveLoading);
  @override
  List<Object?> get props => [isSchemaSaveLoading];
}

class DatabaseListEvent extends HomeEvent{
  final Map<String, dynamic> params;
  DatabaseListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class DatabaseLoadingEvent extends HomeEvent{
  final bool? isDBLoading;
  DatabaseLoadingEvent(this.isDBLoading);
  @override
  List<Object?> get props => [isDBLoading];
}
class TablesListEvent extends HomeEvent{
  final Map<String, dynamic> params;
  TablesListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class TablesLoadingEvent extends HomeEvent{
  final bool? isTablesLoading;
  TablesLoadingEvent(this.isTablesLoading);
  @override
  List<Object?> get props => [isTablesLoading];
}


class ColumnsListEvent extends HomeEvent{
  final Map<String, dynamic> params;
  ColumnsListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class StructureListEvent extends HomeEvent{
  final Map<String, dynamic> params;
  StructureListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class SelectNewTableEvent extends HomeEvent {
  final Tables? selectedTable;
  SelectNewTableEvent({this.selectedTable});

  @override
  List<Object?> get props => [selectedTable];
}
class SelectBothNewColumnAndTable extends HomeEvent{
  final String? selectedRowId;
  final  Tables? selectedTable;
  SelectBothNewColumnAndTable(this.selectedRowId, this.selectedTable);
  @override
  List<Object?> get props => [selectedRowId,selectedTable];
}

class BrowseDataEvent extends HomeEvent{
  final Map<String, dynamic> params;
  BrowseDataEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class SQLDataEvent extends HomeEvent{
  final Map<String, dynamic> params;
  SQLDataEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class BottomPanelHeight extends HomeEvent {
  final double height;
  BottomPanelHeight({required this.height});
  @override
  List<Object?> get props => [height];
}


class NewDashboardInsertListEvent extends HomeEvent{
  final  List<List<NewDashboardInsertDataModel>> params;
  NewDashboardInsertListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class NewDashboardInsertListUpdateEvent extends HomeEvent{
  final List<List<NewDashboardInsertDataModel>>  params;
  NewDashboardInsertListUpdateEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class BrowserEditEvent extends HomeEvent{
  final Map<String, dynamic> params;
  BrowserEditEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class BrowserCellEditEvent extends HomeEvent{
  final Map<String, dynamic> params;
  final Completer<bool> completer;
  BrowserCellEditEvent({required this.params, required this.completer});
  @override
  List<Object?> get props => [params, completer];
}

class BrowserDeleteEvent extends HomeEvent{
  final Map<String, dynamic> params;
  BrowserDeleteEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class AddNewTable extends HomeEvent{
  final TableModelClass tableModelClass;
  AddNewTable(this.tableModelClass);
  @override
  List<Object?> get props => [tableModelClass];
}
class UpdateNewTable extends HomeEvent{
  final List<TableModelClass> addTableModelClassList;
  UpdateNewTable(this.addTableModelClassList);
  @override
  List<Object?> get props => [addTableModelClassList];
}

class NewDashboardSelectEditListEvent extends HomeEvent{
  final  List<ColumnModelClass> params;
  NewDashboardSelectEditListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class NewDashboardUpdateSelectEditListEvent extends HomeEvent{
  final  List<ColumnModelClass> params;
  NewDashboardUpdateSelectEditListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class CreateDBEvent extends HomeEvent{
  final Map<String, dynamic> params;
  CreateDBEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class EditTableEvent extends HomeEvent{
  final Map<String, dynamic> params;
  EditTableEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class RenameTableEvent extends HomeEvent{
  final Map<String, dynamic> params;
  RenameTableEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class CreateTableDropDownListEvent extends HomeEvent{
  final Map<String, dynamic> params;
  CreateTableDropDownListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class CreateTableEvent extends HomeEvent{
  final Map<String, dynamic> params;
  CreateTableEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class CreateTablePreviewQuery extends HomeEvent{
  final Map<String, dynamic> params;
  CreateTablePreviewQuery({required this.params});
  @override
  List<Object?> get props => [params];
}
class CopyTableEvent extends HomeEvent{
  final Map<String, dynamic> params;
  CopyTableEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class TableDeleteEvent extends HomeEvent{
  final Map<String, dynamic> params;
  TableDeleteEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class StructureColumnDeleteEvent extends HomeEvent{
  final Map<String, dynamic> params;
  StructureColumnDeleteEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class StructureColumnEditEvent extends HomeEvent{
  final Map<String, dynamic> params;
  StructureColumnEditEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class StructurePreviewSQLEvent extends HomeEvent{
  final Map<String, dynamic> params;
  StructurePreviewSQLEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class StructureMoveColumnEvent extends HomeEvent{
  final Map<String, dynamic> params;
  StructureMoveColumnEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class StructureMoveColumnPreviewEvent extends HomeEvent{
  final Map<String, dynamic> params;
  StructureMoveColumnPreviewEvent({required this.params});
  @override
  List<Object?> get props => [params];
}


class NewDashboardSearchListEvent extends HomeEvent{
  final  List<List<NewDashboardSearchDataModel>> params;
  NewDashboardSearchListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class SearchDataEvent extends HomeEvent{
  final Map<String, dynamic> params;
  SearchDataEvent({required this.params});
  @override
  List<Object?> get props => [params];
}

class BrowseSearchDataEvent extends HomeEvent{
  final Map<String, dynamic> params;
  BrowseSearchDataEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class NewDashboardColumnInsertListEvent extends HomeEvent{
  final Map<String, dynamic> params;
  NewDashboardColumnInsertListEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class SchemaTablePositionEvent extends HomeEvent{
  final Map<String, dynamic> params;
  SchemaTablePositionEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class ExportDatabaseEvent extends HomeEvent{
  final Map<String, dynamic> params;
  ExportDatabaseEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class ExportTableEvent extends HomeEvent{
  final Map<String, dynamic> params;
  ExportTableEvent({required this.params});
  @override
  List<Object?> get props => [params];
}
class ImportTableEvent extends HomeEvent{
  final Map<String, String> params;
  final String? filePath;
  final Uint8List? fileBytes;
  final String? fileName;

  ImportTableEvent({required this.params, this.filePath, this.fileBytes, this.fileName});
  @override
  List<Object?> get props => [params,filePath,fileBytes,fileName];
}

class ArrowCreationEvent extends HomeEvent{
  final Map<String, dynamic> params;
  final Completer<bool> completer;
  ArrowCreationEvent({required this.params,required this.completer});
  @override
  List<Object?> get props => [params,completer];
}

