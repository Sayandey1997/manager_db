import 'dart:ui';

import 'package:equatable/equatable.dart';

class TableColumnHeightWidthModel extends Equatable {
  final Size tableColumnHeightWidth;
  final String tableId;


  TableColumnHeightWidthModel(
      {required this.tableColumnHeightWidth,
        required this.tableId,
      });

  TableColumnHeightWidthModel copyWith({
    Size? tableColumnHeightWidth,
    String? tableId,
  }) {
    return TableColumnHeightWidthModel(
      tableColumnHeightWidth: tableColumnHeightWidth ?? this.tableColumnHeightWidth,
      tableId: tableId ?? this.tableId,
    );
  }

  @override
  List<Object?> get props => [
    tableColumnHeightWidth,
    tableId,
  ];
}
