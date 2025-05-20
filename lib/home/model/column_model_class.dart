import 'package:equatable/equatable.dart';

class ColumnModelClass extends Equatable {
  final String columnName;
  final String columnOldName;
  final String columnId;
  final String columnType;
  final String columnLength;
  final String columnDefault;
  final String? columnDefaultValue;
  final String columnCollation;
  final String columnAttributes;
  final bool columnNull;
  final String columnIndex;
  final bool columnAI;
  final String columnComment;
  final String columnVirtuality;
  final String columnVirtualityValue;
  final String columnMoveType;
  final String columnMediaType;
  final String columnDisplayTransformation;
  final String columnDisplayTransformationOption;
  final String columnInputTransformation;
  final String columnInputTransformationOption;

  ColumnModelClass(
      {required this.columnName,
      required this.columnOldName,
      required this.columnId,
      required this.columnType,
      required this.columnLength,
      required this.columnDefault,
      required this.columnDefaultValue,
      required this.columnCollation,
      required this.columnAttributes,
      required this.columnNull,
      required this.columnIndex,
      required this.columnAI,
      required this.columnComment,
      required this.columnVirtuality,
      required this.columnVirtualityValue,
      required this.columnMoveType,
      required this.columnMediaType,
      required this.columnDisplayTransformation,
      required this.columnDisplayTransformationOption,
      required this.columnInputTransformation,
      required this.columnInputTransformationOption});

  ColumnModelClass copyWith({
    String? columnName,
    String? columnOldName,
    String? columnId,
    String? columnType,
    String? columnLength,
    String? columnDefault,
    String? columnDefaultValue,
    String? columnCollation,
    String? columnAttributes,
    bool? columnNull,
    String? columnIndex,
    bool? columnAI,
    String? columnComment,
    String? columnVirtuality,
    String? columnVirtualityValue,
    String? columnMoveType,
    String? columnMediaType,
    String? columnDisplayTransformation,
    String? columnDisplayTransformationOption,
    String? columnInputTransformation,
    String? columnInputTransformationOption,
  }) {
    return ColumnModelClass(
      columnName: columnName ?? this.columnName,
      columnOldName: columnOldName ?? this.columnOldName,
      columnId: columnId ?? this.columnId,
      columnType: columnType ?? this.columnType,
      columnLength: columnLength ?? this.columnLength,
      columnDefault: columnDefault ?? this.columnDefault,
      columnDefaultValue: columnDefaultValue ?? this.columnDefaultValue,
      columnCollation: columnCollation ?? this.columnCollation,
      columnAttributes: columnAttributes ?? this.columnAttributes,
      columnNull: columnNull ?? this.columnNull,
      columnIndex: columnIndex ?? this.columnIndex,
      columnAI: columnAI ?? this.columnAI,
      columnComment: columnComment ?? this.columnComment,
      columnVirtuality: columnVirtuality ?? this.columnVirtuality,
      columnVirtualityValue: columnVirtualityValue ?? this.columnVirtualityValue,
      columnMoveType: columnMoveType ?? this.columnMoveType,
      columnMediaType: columnMediaType ?? this.columnMediaType,
      columnDisplayTransformation:
          columnDisplayTransformation ?? this.columnDisplayTransformation,
      columnDisplayTransformationOption: columnDisplayTransformationOption ??
          this.columnDisplayTransformationOption,
      columnInputTransformation:
          columnInputTransformation ?? this.columnInputTransformation,
      columnInputTransformationOption: columnInputTransformationOption ??
          this.columnInputTransformationOption,
    );
  }

  @override
  List<Object?> get props => [
    columnName,
    columnOldName,
    columnId,
    columnType,
    columnLength,
    columnDefault,
    columnDefaultValue,
    columnCollation,
    columnAttributes,
    columnNull,
    columnIndex,
    columnAI,
    columnComment,
    columnVirtuality,
    columnVirtualityValue,
    columnMoveType,
    columnMediaType,
    columnDisplayTransformation,
    columnDisplayTransformationOption,
    columnInputTransformation,
    columnInputTransformationOption
    ];
}
