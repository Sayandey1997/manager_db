import 'package:equatable/equatable.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';

class TableModelClass extends Equatable {
  final String tableName;
  final String tableId;
  final String numberOfColumn;
  final List<ColumnModelClass> columnModelClass;

  TableModelClass({required this.tableName,required this.tableId, required this.numberOfColumn, required this.columnModelClass});

  TableModelClass copyWith({
    String? tableName,
    String? tableId,
    List<ColumnModelClass>? columnModelClass,
  }) {
    return TableModelClass(
      tableName: tableName ?? this.tableName,
      tableId: tableId ?? this.tableId,
      numberOfColumn: numberOfColumn,
      columnModelClass: columnModelClass ?? this.columnModelClass,
    );
  }

  @override
  List<Object?> get props => [tableName,tableId,numberOfColumn,columnModelClass];
}
