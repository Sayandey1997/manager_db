import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';


import 'bloc/bloc.dart';

class AppThemes {

  /// new code
  ///New Dark Colors
  static const Color darkCanvasBg = Color(0xFF121212);
  static const Color darkColor1 = Color(0xFF242424);
  static const Color darkColor2 = Color(0xFF2A2A2A);
  static const Color darkColor3 = Color(0xFF1D1D1D);
  static const Color darkColor4 = Color(0xFF474747);
  static const Color darkColor5 = Color(0xFF313131);
  static const Color darkColor6 = Color(0xFF2F2E2E);
  static const Color darkColor7 = Color(0xFF3D3D3D);
  static const Color darkColor8 = Color(0xFF949494);
  static const Color darkColor9 = Color(0xFFFFFFFF);
  /// New Light Colors
  static const Color lightCanvasBg = Color(0xFFFFFFFF);
  static const Color lightColor1 = Color(0xffF3F3F3);
  static const Color lightColor2 = Color(0xFFF7F7F7);
  static const Color lightColor3 = Color(0xFFEBEBEB);
  static const Color lightColor4 = Color(0xFFDCDCDC);
  static const Color lightColor5 = Color(0xFFEEEEEE);
  static const Color lightColor6 = Color(0xFFE0E0E0);
  static const Color lightColor7 = Color(0xFFE7E7E7);
  static const Color lightColor8 = Color(0xFF949494);
  static const Color lightColor9 = Color(0xFF363636);

  ///New colors
  static const Color fixColor1 = Color(0xFFFFFFFF);
  static const Color fixColor2 = Color(0xFFD3302F);
  static const Color fixColor3 = Color(0xFF1874DA);
  static const Color fixColor4 = Color(0xFF000000);
  static const Color fixColor5 = Color(0xFFDFDFDF);
  static const Color fixSuccess = Color(0xFF59975A);
  static const Color fixColor6 = Color(0xFFE78F47);
  static const Color fixColor7 = Color(0xFF627884);

  static const Color alertColor = Color(0xFFD3302F);
  static const Color lightBlueColor = Color(0xFF53B3DD);
  static const Color appBlueColor = Color(0xFF1874DA);
  static const Color lightGreenColor = Color(0xFF8FC147);
  static const Color infoShade2 = Color(0xFF66B8E3);
  static const Color profileShade = Color(0xFF9747FF);
  static const Color notificationCountColor = Color(0xFFFFFFFF);

  /// hover color
  static const Color blueHoverColor = Color(0xFF2F8AEE);
  static const Color redHoverColor = Color(0xFFE74140);


  static  Color get canvasBg =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.primaryContainer;
  static Color get color1 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainerLow;
  static Color get color2 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.onPrimaryFixed;
  static Color get color3 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.onPrimaryContainer;
  static Color get color4 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.onTertiaryContainer;
  static Color get color5 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainerLowest;
  static Color get color6 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainerHighest;
  static Color get color7 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainerHigh;
  static Color get color8 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.secondaryContainer;
  static Color get color9 =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.tertiaryContainer;

  static Color get errorColor =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.error;
  static Color get successColor =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainer;
  static Color get appColor =>CustomNavigationHelper.rootNavigatorKey.currentState!.context.read<ThemeBloc>().state.themeData.colorScheme.primaryFixed;



  //// get color from it context


  static Color getCanvasBg(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.primaryContainer;
  }
  static Color getColor1(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainerLow;
  }
  static Color getColor2(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.onPrimaryFixed;
  }
  static Color getColor3(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.onPrimaryContainer;
  }
  static Color getColor4(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.onTertiaryContainer;
  }
  static Color getColor5(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainerLowest;
  }
  static Color getColor6(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainerHighest;
  }
  static Color getColor7(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainerHigh;
  }
  static Color getColor8(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.secondaryContainer;
  }
  static Color getColor9(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.tertiaryContainer;
  }
  static Color getErrorColor(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.tertiaryContainer;
  }
  static Color getSuccessColor(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.surfaceContainer;
  }
  static Color getAppColor(BuildContext context){
    return context.read<ThemeBloc>().state.themeData.colorScheme.primaryFixed;
  }




  /// get color from it context











  ///old code
  //common mode color
  static const Color commonTabIndicatorColor=ColorConstants.information0;
  static const Color commonExpansionTileTextColor=ColorConstants.black22;
  static const Color commonAddTableTextColor=ColorConstants.information0;
  static const Color commonTableColor=ColorConstants.colorB310CA;
  static const Color commonTableButtonColor=ColorConstants.information0;
  static const Color commonCheckColor=ColorConstants.information0;

  /// common function to get front style
  /// 10
  static TextStyle frontStyle10({Color? color, FontWeight? fontWeight}) {
    return TextStyle(inherit: true, color: Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary, fontWeight: fontWeight, fontSize: 10);
  }

  /// 12
  static TextStyle frontStyle12({Color? color, FontWeight? fontWeight}) {
    return TextStyle(fontFamily: 'Inter',
        inherit: true, color: color ?? Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary, fontWeight: fontWeight, fontSize: 12);
  }

  /// 14
  static TextStyle frontStyle14({Color? color, FontWeight? fontWeight, FontStyle? fontStyle}) {
    return TextStyle(
      fontFamily: 'Inter',
      inherit: true,
      color: color ?? Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary,
      fontWeight: fontWeight,
      fontSize: 14,
      fontStyle: fontStyle ?? FontStyle.normal,
    );
  }

  /// 16
  static TextStyle frontStyle16({
    Color? color,
    FontWeight? fontWeight,
  }) {
    return TextStyle(inherit: true, color: color ?? Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary, fontWeight: fontWeight, fontSize: 16);
  }

  /// 18
  static TextStyle frontStyle18({Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      fontFamily: 'Inter',
      inherit: true,
      color: color ?? Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).highlightColor,
      fontWeight: fontWeight,
      fontSize: 18,
    );
  }

  /// get theme data
  static ThemeData get getThemeData {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context);
  }

  /// get primary color
  static Color getPrimaryColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).primaryColor;
  }

  /// get card color
  static Color getCardColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).cardColor;
  }

  /// get shadow color
  static Color getShadowColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).shadowColor;
  }

  /// get divider color
  static Color getDividerColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).dividerColor;
  }

  static Color getDividerColor2() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).focusColor;
  }

  /// get highlightColor
  static Color getTextIconColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onPrimary;
  }

  /// get background color
  static Color getBackgroundColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).scaffoldBackgroundColor;
  }

  // get background color
  static Color getHighlightColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).highlightColor;
  }

  // get icon color
  static Color getIconColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).focusColor;
  }

  // get tab text color
  static Color getTabTextColor() {
    return Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).unselectedWidgetColor;
  }





  /// dark mode colors

  static const Color primaryColorDark = Color(0xFF272623); // Main color for dark mode-DarkColorTheme2
  static const Color darkBackgroundColor = Color(0xFF272623); // Background for dark mode
  static const Color darkTextColor = Color(0xFFE6E6E6); // Text color for dark mode-DarkColorTheme7
  static const Color darkCardColor = Color(0xFF363636); // Card color for dark mode-DarkColorTheme1
  static const Color darkIconColor = Color(0xFFFFFFFF); // Icon color for dark mode
  static const Color unselectedLabelColor = Color(0xFF949494);
  static const Color darkTabTextColor = Color(0xFF949494); // Text Color-DarkColorTheme3
  static const Color darkLabelColor = Color(0xFF272623); // Label color for dark mode
  static const Color darkHighlightColor = Color(0xFFE6E6E6); // Highlight color for dark mode
  static const Color darkDividerColor = Color(0xFF575757); // Divider color for dark mode-DarkColorTheme9
  static const Color darkShadowColor = Color(0xFFA4A4A4); // Shadow color for dark mode
  static Color darkShadowColor2 = Color(0xFF000000).withAlpha(20);
  static const Color darkHintColor = Color(0xFF4F575E); // Hint color for dark mode-DarkColorTheme4
  static const Color darkSecondaryHeaderColor = Color(0xFFA4A4A4); // Secondary text color-DarkColorTheme8
  static const Color darkDialogBackgroundColor = Color(0xFF444444); // dialog background color
  static const Color darkDisabledColor = Color(0xFFA4A4A4); //disabled color
  static const Color darkCanvasColor = Color(0xFF5D5D5D); //editor background color
  // static const Color darkDividerColor=Color(0xFF333230); // Divider color for dark mode

  ///Main or Common Theme Colors
  static const Color commonThemeColor = Color(0xFFDFDFDF); //Common Color In Both theme mode

  /// Light mode colors
  static const Color primaryColorLight = Color(0xFFE6E6E6); // Main color for the app-LightColorTheme7
  static const Color accentColor = Colors.orange; // Accent color for highlights
  static const Color backgroundColor = Color(0xFFF3F3F3); // Default background color
  static const Color lightTextColor = Color(0xFF333333); // Text color for light mode
  static const Color secondaryTextLightColor = Color(0xFFA4A4A4); // Secondary text color
  static const Color lightCardColor = Color(0xFFFFFFFF); // card color-DarkColorTheme5-LightColorTheme1
  static const Color lightIconColor = Color(0xFF363636); // Icon Color
  static const Color lightLabelColor = Color(0xFFF3F3F3); // label color-LightColorTheme2
  static const Color lightTabTextColor = Color(0xFF6B6B6B); // Text Color
  static const Color lightHintColor = Color(0xFF555555); // hint color-LightColorTheme4
  static const Color lightSecondaryHeaderColor = Color(0xFFA4A4A4); // darkSecondaryHeaderColor
  static const Color lightDisabledColor = Color(0xFF6B6B6B); // disabled color
  static const Color lightCanvasColor = Color(0xFFE0E0E0); // editor background color-LightColorModerCanvasBg

  // static const Color lightDividerColor=Color(0xFFE0E0E0);

  /// highlight colors
  static const Color lightHighlightColor = Color(0xFF363636); //-LightColorTheme5
  static const Color lightHighlightColor2 = Color(0xFF949494);
  static const Color lightDividerColor = Color(0xFFE1E1E1); // divider color-LightColorTheme9

  /// shadow colors
  static const Color lightShadowColor = Color(0xFF6B6B6B); // -LightColorTheme3
  static Color lightShadowColor2 = Color(0xFF7E7E7E).withAlpha(10);

  /// light dialog background colors
  static const Color lightDialogBackgroundColor = Color(0xFF444444);
  static const Color lightUnSelectedLabelColor = Color(0xFF6A6A6A);

  // indicator colors
  // static const Color darkIndicatorColor=Color(0xFF949494);
  // static const Color lightIndicatorColor=Color(0xFFFFFFFF);



  /// New Colors



  // Light Theme
  static final ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme(
        error: alertColor,
        onError: alertColor,
        surfaceContainer: lightGreenColor,
        primaryFixed:appBlueColor,


        primaryContainer: lightCanvasBg,
        surfaceContainerLow: lightColor1,
        onPrimaryFixed: lightColor2,

        onPrimaryContainer:lightColor3 ,
        onTertiaryContainer: lightColor4,
        surfaceContainerLowest: lightColor5,
        surfaceContainerHighest: lightColor6,

        surfaceContainerHigh: lightColor7,

        secondaryContainer: lightColor8,
        tertiaryContainer: lightColor9,

        //
        brightness: Brightness.light,

        // primary: primaryColorLight,
        primary: appBlueColor,
        // Primary app color
        secondary: ColorConstants.information,
        // Accent color
        // background: darkBackgroundColor,
        // Background color
        surface: lightCardColor,
        // Surface color (e.g., cards)
        onPrimary: lightHighlightColor,
        // Text/icon color on primary
        onSecondary: lightHintColor,
        // Text/icon color on secondary
        // onBackground: Colors.black,    // Text color on background
        onSurface: lightCardColor,
        // Text color on surface
        shadow: lightShadowColor2,
        onSurfaceVariant: lightUnSelectedLabelColor,
        onSecondaryContainer: lightLabelColor
    ),
    brightness: Brightness.light,
    primaryColor: primaryColorLight,
    scaffoldBackgroundColor: backgroundColor,
    cardColor: lightCardColor,
    highlightColor: lightHighlightColor2,
    canvasColor: lightCanvasColor,
    dividerColor: lightDividerColor,
    shadowColor: lightShadowColor,
    hintColor: lightHintColor,
    secondaryHeaderColor: lightSecondaryHeaderColor,
    disabledColor: lightDisabledColor,
    focusColor: lightIconColor,
    unselectedWidgetColor: lightTabTextColor,
    dialogBackgroundColor: lightDialogBackgroundColor,
    // indicatorColor: lightIndicatorColor,
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStatePropertyAll(lightLabelColor),
      trackColor: WidgetStatePropertyAll(ColorConstants.information0),
    ),
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: const Color.fromARGB(255, 130, 211, 249),
    ),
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
      labelSmall: TextStyle(fontSize: 12, color: lightTextColor),
      headlineSmall: TextStyle(fontSize: 18, color: lightTextColor),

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
      ),
      // Regular body text
      bodyMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: lightTextColor,
      ),
      // Secondary body text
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
    hoverColor: Colors.transparent,
    splashColor: Colors.transparent,
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(lightColor8),
      trackColor: WidgetStateProperty.all(lightColor8),
      thickness: WidgetStateProperty.all(6.0),
      radius: const Radius.circular(8),
      trackBorderColor: WidgetStateProperty.all(Colors.transparent),
    ),
  );

  // Dark Theme
  static  ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme(
        error: alertColor,
        onError: alertColor,
        surfaceContainer: lightGreenColor,
        primaryFixed:appBlueColor ,


        primaryContainer: darkCanvasBg,
        surfaceContainerLow: darkColor1,
        onPrimaryFixed: darkColor2,

        onPrimaryContainer:darkColor3 ,
        onTertiaryContainer: darkColor4,
        surfaceContainerLowest: darkColor5,
        surfaceContainerHighest: darkColor6,

        surfaceContainerHigh: darkColor7,

        secondaryContainer: darkColor8,
        tertiaryContainer: darkColor9,

        brightness: Brightness.dark,
        // primary: primaryColorDark,
        primary: appBlueColor,
        // Primary app color
        secondary: ColorConstants.information,
        // Accent color
        // background: darkBackgroundColor,      // Background color
        surface: darkCardColor,
        // Surface color (e.g., cards)
        // Error color
        onPrimary: darkHighlightColor,
        // Text/icon color on primary
        onSecondary: darkHintColor,
        // Text/icon color on secondary
        // onBackground: Colors.black,    // Text color on background
        onSurface: darkCardColor,
        // Text color on surface
        shadow: darkShadowColor2,
        onSurfaceVariant: unselectedLabelColor,
        onSecondaryContainer: darkLabelColor),

    brightness: Brightness.dark,
    primaryColor: primaryColorDark,
    highlightColor: darkHighlightColor,
    scaffoldBackgroundColor: darkBackgroundColor,
    cardColor: darkCardColor,
    canvasColor: darkCanvasColor,
    dividerColor: darkDividerColor,
    shadowColor: darkShadowColor,
    hintColor: darkHintColor,
    secondaryHeaderColor: darkSecondaryHeaderColor,
    disabledColor: darkDisabledColor,
    // indicatorColor: darkIndicatorColor,
    focusColor: darkIconColor,
    unselectedWidgetColor: darkTabTextColor,
    dialogBackgroundColor: darkDialogBackgroundColor,
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: Colors.blueAccent,
    ),

    switchTheme: SwitchThemeData(
      thumbColor: WidgetStatePropertyAll(darkIconColor),
      trackColor: WidgetStatePropertyAll(ColorConstants.information0),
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
      headlineSmall: TextStyle(fontSize: 18, color: darkTextColor),
      labelSmall: TextStyle(fontSize: 12, color: darkLabelColor),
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
      ),
      // Regular body text
      bodyMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: darkTextColor,
      ),
      // Secondary body text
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
    hoverColor: Colors.transparent,
    splashColor: Colors.transparent,
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(darkColor8),
      trackColor: WidgetStateProperty.all(darkColor8),
      thickness: WidgetStateProperty.all(6.0),
      radius: const Radius.circular(8),
      trackBorderColor: WidgetStateProperty.all(Colors.transparent),
    ),
  );
}
