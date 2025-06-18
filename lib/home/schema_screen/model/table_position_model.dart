import 'dart:ui';

import 'package:equatable/equatable.dart';

class TablePositionModel extends Equatable {
  final Offset positionOffset;
  final String tableId;
  final String dbId;


  TablePositionModel(
      {required this.positionOffset,
        required this.tableId,
        required this.dbId
      });

  TablePositionModel copyWith({
    Offset? positionOffset,
    String? tableId,
    String? dbId
  }) {
    return TablePositionModel(
      positionOffset: positionOffset ?? this.positionOffset,
      tableId: tableId ?? this.tableId,
      dbId: dbId ?? this.dbId
    );
  }

  Map<String, dynamic> toJson() => {
    'positionOffset': {
      'dx': positionOffset.dx,
      'dy': positionOffset.dy,
    },
    'tableId': tableId,
    'dbId': dbId,
  };
  @override
  List<Object?> get props => [
    positionOffset,
    tableId,
    dbId
  ];
}
