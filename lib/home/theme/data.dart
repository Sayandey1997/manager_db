import 'package:flutter/material.dart';
import 'package:quick_diagram/Common/helper/navigation_helper.dart';
import 'package:quick_diagram/constants/constants.dart';




class AppThemes {


  /// common function to get front style
  /// 10  
 static TextStyle frontStyle10({Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      color: Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary,
      fontWeight: fontWeight,
      fontSize: 10
    );
 }
  /// 12
 static TextStyle frontStyle12({Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      color:color?? Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary,
      fontWeight: fontWeight,
      fontSize: 12
    );
 }
 /// 14
 static TextStyle frontStyle14({Color? color, FontWeight? fontWeight,}) {
    return TextStyle(
      color:color?? Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary,
      fontWeight: fontWeight,
      fontSize: 14
    );
 }
 /// 16
 static TextStyle frontStyle16({Color? color, FontWeight? fontWeight,}) {
    return TextStyle(
      color: color??Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary,
      fontWeight: fontWeight,
      fontSize: 16
    );
 }
  /// 18
  static TextStyle frontStyle18({Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      color:color?? Theme.of(
          CustomNavigationHelper.rootNavigatorKey.currentState!.context)
          .highlightColor,
      fontWeight: fontWeight,
      fontSize: 18,
    );
  }
/// get theme data
 static ThemeData get getThemeData{
   return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context);
}
 /// get primary color
 static Color getPrimaryColor(){
   return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).primaryColor;
 }



 /// get card color
 static Color getCardColor(){
   return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).cardColor;
 }

 /// get shadow color
 static Color getShadowColor(){
   return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).shadowColor;
 }

 /// get divider color
 static Color getDividerColor(){
   return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).dividerColor;
 }

 /// get highlightColor
 static Color getTextIconColor(){
   return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary;
 }
/// get background color
 static Color getBackgroundColor(){
   return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).scaffoldBackgroundColor;
 }


  // get icon color
  static Color getIconColor() {
    return Theme.of(
        CustomNavigationHelper.rootNavigatorKey.currentState!.context)
        .focusColor;
  }

  // get tab text color
  static Color getTabTextColor() {
    return Theme.of(
        CustomNavigationHelper.rootNavigatorKey.currentState!.context)
        .unselectedWidgetColor;
  }



 //common mode color
 static const Color commonTabIndicatorColor=ColorConstants.information0;
 static const Color commonExpansionTileTextColor=ColorConstants.black22;
 static const Color commonAddTableTextColor=ColorConstants.information0;
 static const Color commonTableColor=ColorConstants.colorB310CA;
 static const Color commonTableButtonColor=ColorConstants.information0;
 static const Color commonCheckColor=ColorConstants.information0;

   
 /// dark mode colors
  static const Color primaryColorDark = Color(0xFF272623); // Main color for dark mode
  static const Color darkBackgroundColor = Color(0xFF272623); // Background for dark mode
  static const Color darkTextColor = Color(0xFFE6E6E6); // Text color for dark mode
  static const Color darkCardColor = Color(0xFF363636); // Card color for dark mode
  static const Color darkIconColor = Color(0xFFFFFFFF); // Icon color for dark mode
  static const Color unselectedLabelColor = Color(0xFF949494);
  static const Color darkTabTextColor = Color(0xFF949494); // Text Color
  static const Color darkLabelColor=Color(0xFF272623); // Label color for dark mode
  static const Color darkHighlightColor=Color(0xFFE6E6E6); // Highlight color for dark mode
  static const Color darkDividerColor=Color(0xFF575757); // Divider color for dark mode
  static const Color darkShadowColor=Color(0xFFA4A4A4); // Shadow color for dark mode
 static Color darkShadowColor2=Color(0xFF000000).withAlpha(20);
  static const Color darkHintColor=Color(0xFF949494); // Hint color for dark mode
  static const Color darkSecondaryHeaderColor = Color(0xFFA4A4A4); // Secondary text color

 /// indicator color
 static const Color darkIndicatorColor=Color(0xFF949494);

 /// dialog background color
 static const Color darkDialogBackgroundColor=Color(0xFF444444);
///disabled color
static const Color darkDisabledColor=Color(0xFFA4A4A4);

///editor background color

 static const Color darkCanvasColor=Color(0xFF5D5D5D);

  // Light mode colors
 
  static const Color primaryColorLight = Color(0xFFE6E6E6); // Main color for the app
  static const Color accentColor = Colors.orange; // Accent color for highlights
  static const Color backgroundColor = Color(0xFFF3F3F3); // Default background color

  static const Color lightTextColor = Color(0xFF333333); // Text color for light mode
 
  static const Color secondaryTextLightColor = Color(0xFFA4A4A4); // Secondary text color
  /// card color
 
  static const Color lightCardColor = Color(0xFFFFFFFF);
 static const Color lightIndicatorColor=Color(0xFF6B6B6B);
  // Icon Color
  static const Color lightIconColor = Color(0xFF363636);

  //// label color
 
  static const Color lightLabelColor=Color(0xFFF3F3F3);

  /// highlight color
 
  static const Color lightHighlightColor=Color(0xFF363636);


  /// divider color
  
  static const Color lightDividerColor=Color(0xFFE1E1E1);



  

  /// shadow color
 
  static const Color lightShadowColor=Color(0xFF6B6B6B);

  static  Color lightShadowColor2=Color(0xFF7E7E7E).withAlpha(10);

  // Text Color
  static const Color lightTabTextColor = Color(0xFF6B6B6B);

  /// hint color
 
  static const Color lightHintColor=Color(0xFF6B6B6B);

  //// darkSecondaryHeaderColor
   
   static const Color lightSecondaryHeaderColor = Color(0xFFA4A4A4);

   /// disabled color
  static const Color lightDisabledColor=Color(0xFF6B6B6B);

  /// editor background color 
  static const Color lightCanvasColor=Color(0xFFE0E0E0);

  /// light dialog background color
 static const Color lightDialogBackgroundColor=Color(0xFF444444);

 static const Color lightUnSelectedLabelColor = Color(0xFF6A6A6A);







  // Light Theme
  static final ThemeData lightTheme = ThemeData(

          colorScheme: ColorScheme(brightness: Brightness.light,
          primary: primaryColorLight,         // Primary app color
          secondary: ColorConstants.information,       // Accent color
           background: backgroundColor,      // Background color
          surface: lightCardColor,    // Surface color (e.g., cards)
          error: Colors.red,             // Error color
          onPrimary: lightHighlightColor,       // Text/icon color on primary
          onSecondary: lightHintColor,     // Text/icon color on secondary
           onBackground: Colors.black,    // Text color on background
          onSurface: lightCardColor,
            // Text color on surface
          onError: Colors.red,
          shadow:  lightShadowColor2,
            onSurfaceVariant: lightUnSelectedLabelColor,
            onSecondaryContainer: lightLabelColor
          ),

    brightness: Brightness.light,
    primaryColor: primaryColorLight,
    scaffoldBackgroundColor: backgroundColor,
    cardColor: lightCardColor,
    // highlightColor: lightHighlightColor,
    canvasColor: lightCanvasColor,
    dividerColor: lightDividerColor,
    shadowColor: lightShadowColor,
    hintColor: lightHintColor,
    secondaryHeaderColor: lightSecondaryHeaderColor,
    disabledColor: lightDisabledColor,
    focusColor: lightIconColor,
    unselectedWidgetColor: lightTabTextColor,
    dialogBackgroundColor:lightDialogBackgroundColor ,
    indicatorColor: lightIndicatorColor,
    hoverColor: backgroundColor,
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: const Color.fromARGB(255, 130, 211, 249),
    ),
    // canvasColor: ,

    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColorLight,
      
      titleTextStyle: TextStyle(
        color: darkTextColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: darkTextColor),
    ),
    textTheme: const TextTheme(

       labelSmall: TextStyle(
        fontSize: 12,
        color: lightTextColor
      ),
      headlineSmall: TextStyle(
        fontSize: 18,
        color: lightTextColor
      ),
      
      titleSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: lightTextColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: lightTextColor,
      ),
      bodySmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.normal,
        color: lightTextColor,
      ), // Regular body text
      bodyMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: lightTextColor,
      ), // Secondary body text
      bodyLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w300,
        color: lightTextColor,
      ), // Caption text
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColorLight,
        foregroundColor: darkTextColor,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    iconTheme: const IconThemeData(color: primaryColorDark, size: 24),
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(lightIndicatorColor), // Customize color
      thickness: WidgetStateProperty.all(6.0),
      radius: Radius.circular(4),
    ),
  );

  // Dark Theme
  static final ThemeData darkTheme = ThemeData(
        colorScheme: ColorScheme(brightness: Brightness.dark,
        primary: primaryColorDark,         // Primary app color
          secondary: ColorConstants.information,
        // Accent color

          background: darkBackgroundColor,      // Background color
          surface: darkCardColor,    // Surface color (e.g., cards)
          error: Colors.red,             // Error color
          onPrimary: darkHighlightColor,       // Text/icon color on primary
          onSecondary: darkHintColor,     // Text/icon color on secondary
          onBackground: Colors.black,    // Text color on background
         onSurface: darkCardColor,       // Text color on surface
          onError: Colors.red,   
          shadow:  darkShadowColor2,
          onSurfaceVariant: unselectedLabelColor,
      onSecondaryContainer: darkLabelColor
        
      
      
     ),
     
    brightness: Brightness.dark,
    primaryColor: primaryColorDark,
    // highlightColor: darkHighlightColor,
    scaffoldBackgroundColor: darkBackgroundColor,
    cardColor: darkCardColor,
    canvasColor: darkCanvasColor,
    dividerColor: darkDividerColor,
    shadowColor: darkShadowColor,
    hintColor: darkHintColor,
    hoverColor: darkBackgroundColor,
    secondaryHeaderColor: darkSecondaryHeaderColor,
    disabledColor: darkDisabledColor,
    indicatorColor: darkIndicatorColor,
    focusColor: darkIconColor,
    unselectedWidgetColor: darkTabTextColor,
    dialogBackgroundColor: darkDialogBackgroundColor,
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: Colors.blueAccent,
    ),



      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackgroundColor,
        titleTextStyle: TextStyle(
          color: darkTextColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: lightTextColor),
      ),
      textTheme: const TextTheme(
       headlineSmall: TextStyle(
        fontSize: 18,
        color: darkTextColor
      ),
      labelSmall: TextStyle(
        fontSize: 12,
        color: darkLabelColor
      ),
     titleSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: darkTextColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: darkTextColor,
      ),

      bodySmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.normal,
        color: darkTextColor,
      ), // Regular body text
      bodyMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: darkTextColor,
      ), // Secondary body text
      bodyLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w300,
        color: darkTextColor,
      ), // Caption text
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accentColor,
        foregroundColor: lightTextColor,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    iconTheme: const IconThemeData(color: accentColor, size: 24),
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(darkIndicatorColor), // Customize color
      thickness: WidgetStateProperty.all(6.0),
      radius: Radius.circular(4),
    ),
  );
}