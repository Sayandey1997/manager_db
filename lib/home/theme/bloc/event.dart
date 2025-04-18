
abstract class ThemeEvent {}

class ToggleThemeEvent extends ThemeEvent {
   // true if Dark Mode, false if Light Mode
  ToggleThemeEvent();
}


/// get current theme
class GetThemeEvent extends ThemeEvent {
  GetThemeEvent();
}