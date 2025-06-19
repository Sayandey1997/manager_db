import 'dart:ui';

import 'package:equatable/equatable.dart';

class TableColumnHeightWidthModel extends Equatable {
  final Size tableColumnHeightWidth;
  final String tableId;
  final String dbId;


  TableColumnHeightWidthModel(
      {required this.tableColumnHeightWidth,
        required this.tableId,
        required this.dbId
      });

  TableColumnHeightWidthModel copyWith({
    Size? tableColumnHeightWidth,
    String? tableId,
    String? dbId
  }) {
    return TableColumnHeightWidthModel(
      tableColumnHeightWidth: tableColumnHeightWidth ?? this.tableColumnHeightWidth,
      tableId: tableId ?? this.tableId,
      dbId: dbId ?? this.dbId
    );
  }

  @override
  List<Object?> get props => [
    tableColumnHeightWidth,
    tableId,
    dbId
  ];
}
