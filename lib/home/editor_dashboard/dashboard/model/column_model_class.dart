import 'package:equatable/equatable.dart';

class ColumnModelClass extends Equatable {
  final String columnName;
  final String columnOldName;
  final String columnId;
  final String oldColumnId;
  final String columnType;
  final String oldColumnType;
  final String columnLength;
  final String oldColumnLength;
  final String columnDefault;
  final String oldColumnDefault;
  final String? columnDefaultValue;
  final String? oldColumnDefaultValue;
  final String columnCollation;
  final String oldColumnCollation;
  final String columnAttributes;
  final String oldColumnAttributes;
  final bool columnNull;
  final bool oldColumnNull;
  final String columnIndex;
  final String oldColumnIndex;
  final bool columnAI;
  final bool oldColumnAI;
  final String columnComment;
  final String oldColumnComment;
  final String columnVirtuality;
  final String oldColumnVirtuality;
  final String columnVirtualityValue;
  final String oldColumnVirtualityValue;
  final String columnMoveType;
  final String oldColumnMoveType;
  final String columnMediaType;
  final String oldColumnMediaType;
  final String columnDisplayTransformation;
  final String oldColumnDisplayTransformation;
  final String columnDisplayTransformationOption;
  final String oldColumnDisplayTransformationOption;
  final String columnInputTransformation;
  final String oldColumnInputTransformation;
  final String columnInputTransformationOption;
  final String oldColumnInputTransformationOption;

  ColumnModelClass(
      {required this.columnName,
      required this.columnOldName,
      required this.columnId,
      required this.oldColumnId,
      required this.columnType,
      required this.oldColumnType,
      required this.columnLength,
      required this.oldColumnLength,
      required this.columnDefault,
      required this.oldColumnDefault,
      required this.columnDefaultValue,
      required this.oldColumnDefaultValue,
      required this.columnCollation,
      required this.oldColumnCollation,
      required this.columnAttributes,
      required this.oldColumnAttributes,
      required this.columnNull,
      required this.oldColumnNull,
      required this.columnIndex,
      required this.oldColumnIndex,
      required this.columnAI,
      required this.oldColumnAI,
      required this.columnComment,
      required this.oldColumnComment,
      required this.columnVirtuality,
      required this.oldColumnVirtuality,
      required this.columnVirtualityValue,
      required this.oldColumnVirtualityValue,
      required this.columnMoveType,
      required this.oldColumnMoveType,
      required this.columnMediaType,
      required this.oldColumnMediaType,
      required this.columnDisplayTransformation,
      required this.oldColumnDisplayTransformation,
      required this.columnDisplayTransformationOption,
      required this.oldColumnDisplayTransformationOption,
      required this.columnInputTransformation,
      required this.oldColumnInputTransformation,
      required this.columnInputTransformationOption,
      required this.oldColumnInputTransformationOption});

  ColumnModelClass copyWith({
    String? columnName,
    String? columnOldName,
    String? columnId,
    String? oldColumnId,
    String? columnType,
    String? oldColumnType,
    String? columnLength,
    String? oldColumnLength,
    String? columnDefault,
    String? oldColumnDefault,
    String? columnDefaultValue,
    String? oldColumnDefaultValue,
    String? columnCollation,
    String? oldColumnCollation,
    String? columnAttributes,
    String? oldColumnAttributes,
    bool? columnNull,
    bool? oldColumnNull,
    String? columnIndex,
    String? oldColumnIndex,
    bool? columnAI,
    bool? oldColumnAI,
    String? columnComment,
    String? oldColumnComment,
    String? columnVirtuality,
    String? oldColumnVirtuality,
    String? columnVirtualityValue,
    String? oldColumnVirtualityValue,
    String? columnMoveType,
    String? oldColumnMoveType,
    String? columnMediaType,
    String? oldColumnMediaType,
    String? columnDisplayTransformation,
    String? oldColumnDisplayTransformation,
    String? columnDisplayTransformationOption,
    String? oldColumnDisplayTransformationOption,
    String? columnInputTransformation,
    String ? oldColumnInputTransformation,
    String? columnInputTransformationOption,
    String? oldColumnInputTransformationOption
  }) {
    return ColumnModelClass(
      columnName: columnName ?? this.columnName,
      columnOldName: columnOldName ?? this.columnOldName,
      columnId: columnId ?? this.columnId,
      oldColumnId: oldColumnId ?? this.oldColumnId,
      columnType: columnType ?? this.columnType,
      oldColumnType: oldColumnType ?? this.oldColumnType,
      columnLength: columnLength ?? this.columnLength,
      oldColumnLength: oldColumnLength ?? this.oldColumnLength,
      columnDefault: columnDefault ?? this.columnDefault,
      oldColumnDefault: oldColumnDefault ?? this.oldColumnDefault,
      columnDefaultValue: columnDefaultValue ?? this.columnDefaultValue,
      oldColumnDefaultValue: oldColumnDefaultValue ?? this.oldColumnDefaultValue,
      columnCollation: columnCollation ?? this.columnCollation,
      oldColumnCollation: oldColumnCollation ?? this.oldColumnCollation,
      columnAttributes: columnAttributes ?? this.columnAttributes,
      oldColumnAttributes: oldColumnAttributes ?? this.oldColumnAttributes,
      columnNull: columnNull ?? this.columnNull,
      oldColumnNull: oldColumnNull ?? this.oldColumnNull,
      columnIndex: columnIndex ?? this.columnIndex,
      oldColumnIndex: oldColumnIndex ?? this.oldColumnIndex,
      columnAI: columnAI ?? this.columnAI,
      oldColumnAI: oldColumnAI ?? this.oldColumnAI,
      columnComment: columnComment ?? this.columnComment,
      oldColumnComment: oldColumnComment ?? this.oldColumnComment,
      columnVirtuality: columnVirtuality ?? this.columnVirtuality,
      oldColumnVirtuality: oldColumnVirtuality ?? this.oldColumnVirtuality,
      columnVirtualityValue: columnVirtualityValue ?? this.columnVirtualityValue,
      oldColumnVirtualityValue: oldColumnVirtualityValue?? this.oldColumnVirtualityValue,
      columnMoveType: columnMoveType ?? this.columnMoveType,
      oldColumnMoveType: oldColumnMoveType ?? this.oldColumnMoveType,
      columnMediaType: columnMediaType ?? this.columnMediaType,
      oldColumnMediaType: oldColumnMediaType ?? this.oldColumnMediaType,
      columnDisplayTransformation: columnDisplayTransformation ?? this.columnDisplayTransformation,
      oldColumnDisplayTransformation: oldColumnDisplayTransformation ?? this.oldColumnDisplayTransformation,
      columnDisplayTransformationOption: columnDisplayTransformationOption ?? this.columnDisplayTransformationOption,
      oldColumnDisplayTransformationOption: oldColumnDisplayTransformationOption ?? this.oldColumnDisplayTransformationOption,
      columnInputTransformation: columnInputTransformation ?? this.columnInputTransformation,
      oldColumnInputTransformation: oldColumnInputTransformation ?? this.oldColumnInputTransformation,
      columnInputTransformationOption: columnInputTransformationOption ?? this.columnInputTransformationOption,
      oldColumnInputTransformationOption: oldColumnInputTransformationOption ?? this.oldColumnInputTransformationOption
    );
  }

  @override
  List<Object?> get props => [
    columnName,
    columnOldName,
    columnId,
    oldColumnId,
    columnType,
    oldColumnType,
    columnLength,
    oldColumnLength,
    columnDefault,
    oldColumnDefault,
    columnDefaultValue,
    oldColumnDefaultValue,
    columnCollation,
    oldColumnCollation,
    columnAttributes,
    oldColumnAttributes,
    columnNull,
    oldColumnNull,
    columnIndex,
    oldColumnIndex,
    columnAI,
    oldColumnAI,
    columnComment,
    oldColumnComment,
    columnVirtuality,
    oldColumnVirtuality,
    columnVirtualityValue,
    oldColumnVirtualityValue,
    columnMoveType,
    oldColumnMoveType,
    columnMediaType,
    oldColumnMediaType,
    columnDisplayTransformation,
    oldColumnDisplayTransformation,
    columnDisplayTransformationOption,
    oldColumnDisplayTransformationOption,
    columnInputTransformation,
    oldColumnInputTransformation,
    columnInputTransformationOption,
    oldColumnInputTransformationOption
    ];
}
