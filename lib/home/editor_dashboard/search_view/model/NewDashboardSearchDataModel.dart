import 'package:equatable/equatable.dart';

class NewDashboardSearchDataModel extends Equatable {
  final String? column;
  final String? type;
  final String? collation;
  final String? operator;
  final String? value;

  const NewDashboardSearchDataModel({
    this.column,
    this.type,
    this.collation,
    this.operator,
    this.value,
  });

  NewDashboardSearchDataModel copyWith({
    String? column,
    String? type,
    String? collation,
    String? operator,
    String? value,
  }) {
    return NewDashboardSearchDataModel(
      column: column ?? this.column,
      type: type ?? this.type,
      collation: collation ?? this.collation,
      operator: operator?? this.operator,
      value: value ?? this.value,
    );
  }

  factory NewDashboardSearchDataModel.fromJson(Map<String, dynamic> json) {
    return NewDashboardSearchDataModel(
      column: json["column"],
      type: json["type"],
      collation: json["collation"],
      operator: json['operator'],
      value: json["value"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "column": column,
      "type": type,
      "collation": collation,
      "operator": operator,
      "value": value,
    };
  }

  @override
  List<Object?> get props => [column, type, collation, operator, value];
}
