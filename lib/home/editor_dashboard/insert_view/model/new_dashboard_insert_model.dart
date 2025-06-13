import 'package:equatable/equatable.dart';

class NewDashboardInsertDataModel extends Equatable {
  final String? column;
  final String? type;
  final String? isNull;
  final String? value;

  const NewDashboardInsertDataModel({
    this.column,
    this.type,
    this.isNull,
    this.value,
  });

  NewDashboardInsertDataModel copyWith({
    String? column,
    String? type,
    String? isNull,
    String? value,
  }) {
    return NewDashboardInsertDataModel(
      column: column ?? this.column,
      type: type ?? this.type,
      isNull: isNull ?? this.isNull,
      value: value ?? this.value,
    );
  }

  factory NewDashboardInsertDataModel.fromJson(Map<String, dynamic> json) {
    return NewDashboardInsertDataModel(
      column: json["column"],
      type: json["type"],
      isNull: json["null"],
      value: json["value"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "column": column,
      "type": type,
      "null": isNull,
      "value": value,
    };
  }

  @override
  List<Object?> get props => [column, type, isNull, value];
}
