import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';

class TableDetails extends Equatable {
  final String? table_name;
  final String? id;
  final List<Columns>? columns;
  final List<Index>? indexes;
  final List<PrimaryKeys>? primaryKeys;
  final List<dynamic>? foreignKeys;
  final List<dynamic>? triggers;
  final List<Constraint>? constraints;


  const TableDetails({
    this.table_name,
    this.id,
    this.columns,
    this.indexes,
    this.primaryKeys,
    this.foreignKeys,
    this.triggers,
    this.constraints,
  });

  factory TableDetails.fromJson(Map<String, dynamic> json) => TableDetails(
    table_name: json["table_name"],
    id: json["id"],
    columns: json["columns"] == null ? [] : List<Columns>.from(json["columns"]!.map((x) => Columns.fromJson(x))),
    indexes: json["indexes"] == null ? [] : List<Index>.from(json["indexes"].map((x) => Index.fromJson(x))),
    primaryKeys: json["primaryKeys"] == null ? [] : List<PrimaryKeys>.from(json["primaryKeys"].map((x) => PrimaryKeys.fromJson(x))),
    foreignKeys: json["foreignKeys"] == null ? [] : List<dynamic>.from(json["foreignKeys"]),
    triggers: json["triggers"] == null ? [] : List<dynamic>.from(json["triggers"]),
    constraints: json["constraints"] == null ? [] : List<Constraint>.from(json["constraints"].map((x) => Constraint.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "table_name": table_name,
    "id": id,
    "columns": columns == null ? [] : List<dynamic>.from(columns!.map((x) => x.toJson())),
    "indexes": indexes?.map((x) => x.toJson()).toList(),
    "primaryKeys": primaryKeys?.map((x) => x.toJson()).toList(),
    "foreignKeys": foreignKeys,
    "triggers": triggers,
    "constraints": constraints?.map((x) => x.toJson()).toList(),
  };

  TableDetails copyWith({
    String? table_name,
    String? id,
    List<Columns>? columns,
    List<Index>? indexes,
    List<PrimaryKeys>? primaryKeys,
    List<dynamic>? foreignKeys,
    List<dynamic>? triggers,
    List<Constraint>? constraints,

  }) {
    return TableDetails(
      table_name: table_name ?? this.table_name,
      id: id ?? this.id,
      columns: columns ?? this.columns,
      indexes: indexes ?? this.indexes,
      primaryKeys: primaryKeys ?? this.primaryKeys,
      foreignKeys: foreignKeys ?? this.foreignKeys,
      triggers: triggers ?? this.triggers,
      constraints: constraints ?? this.constraints,
    );
  }

  @override
  List<Object?> get props => [table_name, id, columns, indexes,primaryKeys, foreignKeys, triggers, constraints];
}