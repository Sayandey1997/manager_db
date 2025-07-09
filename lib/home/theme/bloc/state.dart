import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ThemeState extends Equatable {
  final ThemeData themeData;
  final ThemeMode themeMode;

  const ThemeState({ required this.themeData,this.themeMode = ThemeMode.system,});

  @override
  List<Object?> get props => [themeData,themeMode];

  /// copyWith method
  ThemeState copyWith({
    ThemeData? themeData,
    ThemeMode? themeMode
  }) {
    return ThemeState(
      themeData: themeData ?? this.themeData,
      themeMode: themeMode ?? this.themeMode
    );
  }
}

