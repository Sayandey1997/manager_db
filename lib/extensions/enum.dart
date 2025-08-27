part of 'extensions.dart';


///Extension for enum
extension EnumExtension on Enum {
  ///Returns the given enum value as String;
  ///Also it converts if camelCase is found!
  ///If every character is Upper case, then set first one to cap and make others as lowercase
  String get widgetKey {
    if (name == name.toUpperCase()) {
      return name;
    } else {
      return name.camelCaseToString.trim().upperCaseFirst;
    }
  }
} 
