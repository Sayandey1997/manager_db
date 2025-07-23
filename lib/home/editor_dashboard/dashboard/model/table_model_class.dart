import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';


class TableModelClass extends Equatable {
  final String tableName;
  final String tableComments;
  final String tableId;
  final String numberOfColumn;
  final String bg_color;
  final String? table_collation;
  final String? tableStorageEngine;
  final String? tablePartitionBy;
  final String? tablePartitionExpression;
  final String? totalTablePartitions;
  final List<ColumnModelClass> columnModelClass;

  TableModelClass({required this.tableName,required this.tableId, required this.numberOfColumn, required this.columnModelClass,required this.bg_color,
      required this.tableComments, this.table_collation, this.tableStorageEngine, this.tablePartitionBy, this.tablePartitionExpression, this.totalTablePartitions});

  TableModelClass copyWith({
    String? tableName,
    String? tableComments,
    String? tableId,
    String? numberOfColumn,
    String? bg_color,
    String? table_collation,
    String? tableStorageEngine,
    String? tablePartitionBy,
    String? tablePartitionExpression,
    String? totalTablePartitions,
    List<ColumnModelClass>? columnModelClass,
  }) {
    return TableModelClass(
      tableName: tableName ?? this.tableName,
      tableComments: tableComments ?? this.tableComments,
      tableId: tableId ?? this.tableId,
      numberOfColumn: numberOfColumn?? this.numberOfColumn,
      bg_color: bg_color ?? this.bg_color,
      table_collation: table_collation ?? this.table_collation,
      tableStorageEngine: tableStorageEngine ?? this.tableStorageEngine,
      tablePartitionBy: tablePartitionBy?? this.tablePartitionBy,
      tablePartitionExpression: tablePartitionExpression?? this.tablePartitionExpression,
      totalTablePartitions: totalTablePartitions?? this.totalTablePartitions,
      columnModelClass: columnModelClass ?? this.columnModelClass,
    );
  }

  @override
  List<Object?> get props => [tableName,tableComments,tableId,numberOfColumn,bg_color,columnModelClass,
    table_collation,tableStorageEngine,tablePartitionBy,tablePartitionExpression,totalTablePartitions];
}
