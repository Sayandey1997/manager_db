import 'package:equatable/equatable.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';

class TableModelClass extends Equatable {
  final String tableName;
  final String tableId;
  final String numberOfColumn;
  final String bg_color;
  final List<ColumnModelClass> columnModelClass;

  TableModelClass({required this.tableName,required this.tableId, required this.numberOfColumn, required this.columnModelClass,required this.bg_color});

  TableModelClass copyWith({
    String? tableName,
    String? tableId,
    String? numberOfColumn,
    String? bg_color,
    List<ColumnModelClass>? columnModelClass,
  }) {
    return TableModelClass(
      tableName: tableName ?? this.tableName,
      tableId: tableId ?? this.tableId,
      numberOfColumn: numberOfColumn?? this.numberOfColumn,
      bg_color: bg_color ?? this.bg_color,
      columnModelClass: columnModelClass ?? this.columnModelClass,
    );
  }

  @override
  List<Object?> get props => [tableName,tableId,numberOfColumn,bg_color,columnModelClass];
}
