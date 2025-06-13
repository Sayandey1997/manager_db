import 'package:equatable/equatable.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';


class TableModelClass extends Equatable {
  final String tableName;
  final String tableComments;
  final String tableId;
  final String numberOfColumn;
  final String bg_color;
  final List<ColumnModelClass> columnModelClass;

  TableModelClass({required this.tableName,required this.tableId, required this.numberOfColumn, required this.columnModelClass,required this.bg_color,
      required this.tableComments});

  TableModelClass copyWith({
    String? tableName,
    String? tableComments,
    String? tableId,
    String? numberOfColumn,
    String? bg_color,
    List<ColumnModelClass>? columnModelClass,
  }) {
    return TableModelClass(
      tableName: tableName ?? this.tableName,
      tableComments: tableComments ?? this.tableComments,
      tableId: tableId ?? this.tableId,
      numberOfColumn: numberOfColumn?? this.numberOfColumn,
      bg_color: bg_color ?? this.bg_color,
      columnModelClass: columnModelClass ?? this.columnModelClass,
    );
  }

  @override
  List<Object?> get props => [tableName,tableComments,tableId,numberOfColumn,bg_color,columnModelClass];
}
