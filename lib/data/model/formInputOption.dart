
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
class FormInputOption extends Equatable {
  const FormInputOption({
    required this.l,
    required this.v,
    required this.vController,
    required this.lController,
  });

  final String? l;
  final String? v;
  final TextEditingController lController;
  final TextEditingController vController ; 

  @override
  List<Object?> get props => [l, v, lController, vController];

  FormInputOption copyWith({
    String? l,
    String? v,
  }) {
    return FormInputOption(
      l: l ?? this.l,
      v: v ?? this.v,
      lController: lController,
      vController: vController

    );
  }

  factory FormInputOption.fromJson(Map<String, dynamic> json) {
    return FormInputOption(
      l: json["l"],
      v: json["v"],
      vController: TextEditingController(text: json["v"]),
      lController: TextEditingController(text: json["l"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "l": l,
        "v": v,
      };

  // @override
  // String toString(){
  //   return "$l, $v, ";
  // }
  // @override
  // String toString() {
  //   return 'FormInputOption(l: $l, v: $v)';
  // }
  @override
  String toString() {
    return '{"l":"$l","v":"$v"}';
  }
}
