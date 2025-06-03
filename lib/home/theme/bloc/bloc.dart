import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/theme/bloc/state.dart';
import '../data.dart';
import 'event.dart';


class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(ThemeState(themeData: AppThemes.darkTheme)) {
    on<ToggleThemeEvent>(_toggleTheme);
    on<GetThemeEvent>(_getTheme);
  }

  void _toggleTheme(ToggleThemeEvent event, Emitter<ThemeState> emit) async {
    /// Save to Hive
    bool isDarkMode = state.themeData == AppThemes.lightTheme;
    await HiveDBService().hiveSetDarkMode(isDarkMode);

    /// Emit new theme
    emit(state.copyWith(themeData: isDarkMode ? AppThemes.darkTheme : AppThemes.lightTheme));
  }

  void _getTheme(GetThemeEvent event, Emitter<ThemeState> emit) async {
    /// Get from Hive
    bool isDarkMode = await HiveDBService().hiveGetDarkMode();

    /// Emit the correct theme
    emit(state.copyWith(themeData: isDarkMode ? AppThemes.darkTheme : AppThemes.lightTheme));
  }
}