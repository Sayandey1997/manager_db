import 'dart:ui';

import 'package:equatable/equatable.dart';

class TablePositionModel extends Equatable {
  final Offset positionOffset;
  final String tableId;


  TablePositionModel(
      {required this.positionOffset,
        required this.tableId,
      });

  TablePositionModel copyWith({
    Offset? positionOffset,
    String? tableId,
  }) {
    return TablePositionModel(
      positionOffset: positionOffset ?? this.positionOffset,
      tableId: tableId ?? this.tableId,
    );
  }

  @override
  List<Object?> get props => [
    positionOffset,
    tableId,
  ];
}
