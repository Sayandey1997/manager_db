
import 'package:equatable/equatable.dart';

class KeyValue extends Equatable{
  final String key;
  final String value;
  const KeyValue({required this.key, required this.value});
  @override
  List<Object?> get props => [key, value];
  /// from json
  factory KeyValue.fromJson(Map<String, dynamic> json) {
    return KeyValue(key: json['key'], value: json['value']);
  }
  /// to json
  Map<String, dynamic> toJson() => {
    'key': key,
    'value': value,
  };

  /// copyWith
  KeyValue copyWith({
    String? key,
    String? value,
  }) {
    return KeyValue(
      key: key ?? this.key,
      value: value ?? this.value,
    );
  }
}