import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kuick_diagram/home/editor_dashboard/common_view/highlight_text_controller.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/q_otp/models/commondata.dart';
import 'package:kuick_diagram/r_widget/q_otp/models/dialog_config.dart';
import 'package:kuick_diagram/r_widget/q_otp/otp_Widget.dart';
import 'package:kuick_diagram/r_widget/r_dropdown.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
part 'type_defs.dart';


enum Environment { dev, prod,showcase }

class Constants {
  static double editorLeftPanel = 283.0;
  static Environment environment = Environment.showcase;
  static double dividerHeightSmall = 10.0;
  static double buttonHeightMobile = 40;
  static double editorLeftPanelWidth = 300.0;
  static double editorRightPanel = 288.0;
  static double searchbarPanelWidth = 263.0;
  static double widgetHeight = 31.0;
  static double inputTextWidth = 118.0;
  static String currentResolution = "1920x1080";
  static String currentDeviceType = "desktop";
  static String currentLanguage = "flutter";
  static double bottomPaddingValue = 250.0;
  // static double scaleFactorForEditorView = 0.0;
  static bool isPreviewPageOpen = false;
  static List<String>? storedFormIds = [];
  /// for Image
  static String imagePlaceHolder = "https://imgcdn.kuick.com/cms-designer/placeholder.svg";
  static double imagePlaceHeight = 100;
  static double imagePlaceWidth = 100;

  //List of right panel section
  static List<String> textStyleItems = ['remove', 'italic', 'underline', 'strikethrough'];
  static List<String> capitalizeItems = ['remove', 'font_size1', 'font_size2', 'font_size'];
  static List<String> textAlignmentItems = ['align_left', 'align_center', 'align_right', 'align_justify', 'subject'];
  static List<String> childrenMainAlignmentItems = ['align_left', 'align_center', 'align_right', 'space_between', 'space_evenly', 'space_around'];
  static List<String> childrenCrossAlignmentItems = ['align_left', 'align_center', 'align_right'];
  static List<String> borderItems = ['rectangle_full_border', 'rectangle_top', 'rectangle_button', 'rectangle_left', 'rectangle_right'];
  static List<String> scaleItems = ['pluswhite', 'minus'];
  static List<String> rotateItems = ['2D', '3D'];
  static List<String> backFaceItems = ['Visible', 'Hidden'];
  static List<String> preserveItems = ['Yes', 'No'];


  static bool isFormOpen = false;
  static const String mapApiKey = 'AIzaSyAilt_8cTAaLj51xHphaKPx_27jrrcrTAw';
  static GlobalKey<FormState> formKey = GlobalKey();
  static ValueNotifier<bool> slideCheckValues = ValueNotifier(false);
  static bool isCameBackFromPreviewSection = false;


  static List<String> multiWidgets = ["QMainCanvas","QNSection","QColumn","QDiv","QShimmer","QGrid",
    "QWrap","QRow","QTab","QTabBar","QSpan","QFullWidth","QRangeSlider","QDropdown","QForm",
    "QSlider","QHMenu","QHMenuDesignRow","QHMenuItem","QMenuBar","QAccordion","QAccordionItem",
    "QTable","QDynamicWidget","QStack","QFormData","QSingleChildScrollview","QStickyHeader","QScrollPan",
    "QListView","QDrawer","QBottomMenu","QHeaderBar"
  ];
  static List<String> flipAlignWidgets = ['QRow', 'QWrap', 'QMenuBar','QFullWidth', 'QBottomMenu', 'QHeaderBar', 'QTablePagination','QTablePaginationButton','QTablePaginationInfo','QTablePaginationRPP'];

  static List<String> canvasWidgets = ['QSlider','QStack','QDrawer','QTabBar','QAccordion'];


  static ValueNotifier<double> querySectionHeight = ValueNotifier<double>(200);
  static ValueNotifier<double> insertValueHeight = ValueNotifier<double>(35);


  static bool enableQuickLoad = false;

  static bool isInMobileResponsive = false;

  static Map<String, dynamic> defaultInputDesigns = {
    "text": "",
    "button": "",
    "radio": "",
    "checkbox": "",
    "dropdown": "",
    "number": "",
    "email": "",
    "textarea": "",
  };

  static String schemaDbName = 'dbName';
  static String schemaDbId = '';
  static String dbName = 'dbName';
  static String dbId = 'dbId';
  static String tableName = 'tableName';
  static String tableId = 'tableId';
  static String tableItem = '';
  static String columnName = 'columnName';
  static String columnId = 'columnId';
  static String columnItem = '';
  static String totalRows = '';

  /*static Map<String, dynamic> workspaceConnection = {
    "inputData": {
      "host": "sql12.freesqldatabase.com",
      "port": 3306,
      "user": "sql12790662",
      "password": "UK745TyZd3",
      "database": "sql12790662", // Allow null for no specific database
      "connectionLimit": 0, // For pooling
      "ssl": null, // Optional SSL configuration
      "multipleStatements": true, // Allow multiple queries
      "charset": "utf8mb4", // Support emojis and special characters
      "timezone": "+05:30" // UTC for consistency
    }
  };*/

  static Map<String, dynamic> workspaceConnection = {
    "inputData": {
      "host": "redoq-dev-db-cluster.cluster-cs0kxsrqdtm7.ap-south-1.rds.amazonaws.com",
      "port": 3306,
      "user": "biswajit.0907epg",
      "password": "YGE#GD\$#FVodjscu",
      "database": null, // Allow null for no specific database
      "connectionLimit": 0, // For pooling
      "ssl": null, // Optional SSL configuration
      "multipleStatements": true, // Allow multiple queries
      "charset": "utf8mb4", // Support emojis and special characters
      "timezone": "+05:30" // UTC for consistency
    }
  };
  /*static Map<String, dynamic> workspaceConnection = {
    "workspace": {
      "id": 100,
      "name": "Personal",
      "slug": "my-workspace",
    },
    "connection": {
      "id": 100,
      "name": "My Connection",
      "slug": "my-connection",
    },
  };*/

  static String connectionSlug = '';
  static String connectionToken = '';

}

const List<Color> mainColors = [
  Color(0XFFF1276D),
  Color(0XFF985CF3),
  Color(0XFF078AF4),
  Color(0XFF5A01F4),
  Color(0XFF01CAD8),
  Color(0XFFFD01BD),
  Color(0XFF087DF5),
  Color(0XFFF8E901),
  Color(0XFF01D7A5),
  Color(0XFF01D2B8),
  Color(0XFF0597F3),
  Color(0XFF1030FC),
];
const List<String> tagColors = [
  'D9D9D9',
  'AC725E',
  'D06B64',
  'F83A22',
  'FFAD46',
  '42D692',
  '16A765',
  'B3DC6C',
  '9FE1E7',
  '9FC6E7',
  '4986E7',
  'F691B2',
  'CD74E6',
  'CABDBF',
  'FBE983',
];

/// for Text
class TextStyleTypography {
  static String? fontFamily = "Inter-Regular";
  static FontStyle headerFontStyle = FontStyle.normal;
  static const Color headerColor = Color(0xFF000000);

  static FontStyle NTypoFontStyle = FontStyle.normal;
  static Color NTypoColor = const Color(0XFF000000);

  static FontStyle MTypoFontStyle = FontStyle.normal;
  static Color MTypoColor = const Color(0XFF000000);

  static FontStyle SBTypoFontStyle = FontStyle.normal;
  static Color SBTypoColor = const Color(0XFF000000);

  static FontStyle BTypoFontStyle = FontStyle.normal;

  static FontStyle ITypoFontStyle = FontStyle.italic;

  static Color BTypoColor = const Color(0XFF000000);

  //static Color BTypoColor= Color.fromRGBO(126, 128, 140, 1);

  static TextStyle heading12 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: headerFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 12,
    color: headerColor,
  );
  static TextStyle heading14 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: headerFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 14,
    color: headerColor,
  );
  static TextStyle heading16 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: headerFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 16,
    color: headerColor,
  );
  static TextStyle heading18 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: headerFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 18.72,
    color: headerColor,
  );
  static TextStyle heading20 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: headerFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 20,
    color: headerColor,
  );
  static TextStyle heading24 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: headerFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 24,
    color: headerColor,
  );

  static TextStyle typoNormalStyle10 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w300,
    fontSize: 10,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle12 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle14 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle16 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 16,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle18 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w400,
    fontSize: 18,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle20 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w400,
    fontSize: 20,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle24 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 24,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle28 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 28,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle30 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w400,
    fontSize: 30,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle36 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w400,
    fontSize: 36,
    color: NTypoColor,
  );
  static TextStyle typoNormalStyle48 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w400,
    fontSize: 48,
    color: NTypoColor,
  );

  static TextStyle typoMediumStyle12 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    color: MTypoColor,
  );
  static TextStyle typoMediumStyle14 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: MTypoColor,
  );
  static TextStyle typoMediumStyle16 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 16,
    color: MTypoColor,
  );
  static TextStyle typoMediumStyle18 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 18,
    color: MTypoColor,
  );
  static TextStyle typoMediumStyle20 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 20,
    color: MTypoColor,
  );
  static TextStyle typoMediumStyle24 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 24,
    color: MTypoColor,
  );
  static TextStyle typoMediumStyle30 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 30,
    color: MTypoColor,
  );
  static TextStyle typoMediumStyle36 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 36,
    color: MTypoColor,
  );
  static TextStyle typoMediumStyle48 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: MTypoFontStyle,
    fontWeight: FontWeight.w500,
    fontSize: 48,
    color: MTypoColor,
  );

  static TextStyle typoSemiBoldStyle12 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 12,
    color: SBTypoColor,
  );
  static TextStyle typoSemiBoldStyle14 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    color: SBTypoColor,
  );
  static TextStyle typoSemiBoldStyle16 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 16,
    color: SBTypoColor,
  );
  static TextStyle typoSemiBoldStyle18 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 18,
    color: SBTypoColor,
  );
  static TextStyle typoSemiBoldStyle20 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 20,
    color: SBTypoColor,
  );
  static TextStyle typoSemiBoldStyle24 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 24,
    color: SBTypoColor,
  );
  static TextStyle typoSemiBoldStyle30 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 30,
    color: SBTypoColor,
  );
  static TextStyle typoSemiBoldStyle36 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 36,
    color: SBTypoColor,
  );
  static TextStyle typoSemiBoldStyle48 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: SBTypoFontStyle,
    fontWeight: FontWeight.w600,
    fontSize: 48,
    color: SBTypoColor,
  );

  static TextStyle typoBoldStyle12 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 12,
    color: BTypoColor,
  );
  static TextStyle typoBoldStyle14 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 14,
    color: BTypoColor,
  );
  static TextStyle typoBoldStyle16 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 16,
    color: BTypoColor,
  );
  static TextStyle typoBoldStyle18 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 18,
    color: BTypoColor,
  );
  static TextStyle typoBoldStyle20 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 20,
    color: BTypoColor,
  );
  static TextStyle typoBoldStyle24 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 24,
    color: BTypoColor,
  );
  static TextStyle typoBoldStyle30 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 30,
    color: BTypoColor,
  );
  static TextStyle typoBoldStyle36 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 36,
    color: BTypoColor,
  );
  static TextStyle typoBoldStyle48 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: BTypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 48,
    color: BTypoColor,
  );
  static TextStyle typoItalicStyle28 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: ITypoFontStyle,
    fontWeight: FontWeight.w700,
    fontSize: 28,
    color: NTypoColor,
  );


}

/// for Border
class BorderConstants {
  static const double borderWidth1x = 1.0;
  static const double borderWidth2x = 2.0;
  static const double borderWidth3x = 3.0;
  static const double borderRadius = 8.0;
  static const double containerHeight = 44;
  static const double containerTopPadding = 12;
  static const double containerBottomPadding = 12;
  static const double containerLeftPadding = 12;
  static const double containerRightPadding = 12;

  static BoxDecoration border1x = BoxDecoration(
    color: Colors.transparent,
    border: Border.all(
      width: borderWidth1x,
      color: ColorConstants.black3,
    ),
    borderRadius: BorderRadius.circular(borderRadius),
  );

  static BoxDecoration border2x = BoxDecoration(
    color: Colors.transparent,
    border: Border.all(
      width: borderWidth2x,
      color: ColorConstants.black3,
    ),
    borderRadius: BorderRadius.circular(borderRadius),
  );

  static BoxDecoration border3x = BoxDecoration(
    color: Colors.transparent,
    border: Border.all(
      width: borderWidth3x,
      color: ColorConstants.black3,
    ),
    borderRadius: BorderRadius.circular(borderRadius),
  );
}

/// for Color
class ColorConstants {
  static const Color primaryColor = Color(0xFF7D49F8);
  static const Color primaryColor1 = Color(0xFF976DF9);
  static const Color primaryColor2 = Color(0xFFB192FB);
  static const Color primaryColor3 = Color(0xFFCBB6FC);
  static const Color primaryColor4 = Color(0xFFE5DBFE);
  static const Color primaryColor5 = Color(0xFF9707FF);

  static const Color secondaryColor = Color(0xFF0E213D);
  static const Color secondaryColor1 = Color(0xFF183053);
  static const Color secondaryColor2 = Color(0xFF2A3E5D);
  static const Color secondaryColor3 = Color(0xFF435670);
  static const Color secondaryColor4 = Color(0xFF64758B);

  static const Color subColor = Color(0xFFFFD600);
  static const Color subColor1 = Color(0xFFFFDE33);
  static const Color subColor2 = Color(0xFFFFE666);
  static const Color subColor3 = Color(0xFFFFEF99);
  static const Color subColor4 = Color(0xFFFFF7CC);

  static const Color black = Color(0xFF000000);
  static const Color black0 = Color(0xFF272623);
  static const Color black1 = Color(0xFF333333);
  static const Color black11 = Color(0xFF363636);
  static const Color black111 = Color(0xFF4F575E);
  static const Color black2 = Color(0xFF666666);
  static const Color black22 = Color(0xFF949494);
  static const Color black3 = Color(0xFF999999);
  static const Color black4 = Color(0xFFCCCCCC);
  static const Color black5 = Color(0xFF535353);
  static const Color black6 = Color(0xFF1D1D1D);
  static const Color black7 = Color(0xFF272623);
  static const Color black8 = Color(0XFF8E979F);
  static const Color black9 = Color(0xFF515151);
  static const Color black10 = Color(0xFF21201E);
  static const Color black12 = Color(0xFF7C7B84);
  static const Color black13 = Color(0xFF6E6B67);
  static const Color black14 = Color(0xFF201F1D);
  static const Color black15 = Color(0xFF4F4D4A);
  static const Color black16 = Color(0xFF404040);
  static const Color black17 = Color(0xFFA8A8A8);
  static const Color black18 = Color(0xFF1A1917);
  static const Color black19 = Color(0xFF2D2D30);
  static const Color black20 = Color(0xFF101013);
  static const Color black21 = Color(0xFF909090);
  static const Color black23 = Color(0xFF212121);
  static const Color black24 = Color(0xFF333336);
  static const Color black25 = Color(0xFF292C2F);
  static const Color black26 = Color(0xFF1F2020);
  static const Color black27 = Color(0xFF363639);
  static const Color black28 = Color(0xFF131313);
  static const Color black29 = Color(0xFF9399A0);
  static const Color black30 = Color(0xFF17181B);
  static const Color black31 = Color(0xFF1B1D20);
  static const Color black32 = Color(0xFF37383B);
  static const Color black33 = Color(0xFF575757);
  static const Color black34 = Color(0xFF9D9D9D);
  static const Color black35 = Color(0xFFA4A4A4);


  static const Color white = Color(0xFFFFFFFF);
  static const Color white1 = Color(0xFF8B8B8B);
  static const Color white2 = Color(0xFFC8C8C8);
  static const Color white3 = Color(0xFFF2F2F2);
  static const Color white4 = Color(0xFFFAFAFA);
  static const Color whiteShadowColor = Color(0xFF898A8B);
  static const Color white5 = Color(0xFFCFCFCF);
  static const Color white7 = Color(0xFFF5F5F5);
  static const Color white8 = Color(0xFFD8D8D8);
  static const Color white10 = Color(0xFFD9D9D9);
  static const Color white9 = Color(0xFFD0D0D0);
  static const Color white11 = Color(0xFFC4C4C4);
  static const Color white12 = Color(0xFFB3B1AB);
  static const Color white13 = Color(0xFFB8B8B9);
  static const Color white14 = Color(0xFFBDBDBD);
  static const Color white15 = Color(0xFFD3D3D3);
  static const Color white16 = Color(0xFF46464A);
  static const Color white17 = Color(0xFF8D8C8C);
  static const Color white18 = Color(0xFF494E55);

  static const Color white19 = Color(0xFF777777);
  static const Color white6 = Color(0xFFE1E1E1);
  static const Color white20 = Color(0xFFA4A4A4);

  static const Color success = Color(0xFF2F7D31);
  static const Color success1 = Color(0xFF59975A);
  static const Color success2 = Color(0xFF82B183);
  static const Color success3 = Color(0xFFACCBAD);
  static const Color success4 = Color(0xFFD5E5D6);
  static const Color successBackground = Color(0xFFEDF7ED);
  static const Color success5 = Color(0xFF14E842);
  static const Color success6 = Color(0xFF0E583B);
  static const Color success7 = Color(0xFF035715);
  static const Color success8 = Color(0xFF06B82C);
  static const Color success9 = Color(0xFF209D65);
  static const Color success10 = Color(0xFF3AE740);

  static const Color information = Color(0xFF0088D1);
  static const Color information0 = Color(0xFF1874DA);
  static const Color information1 = Color(0xFF33A0DA);
  static const Color information2 = Color(0xFF66B8E3);
  static const Color information3 = Color(0xFF99CFED);
  static const Color information4 = Color(0xFFCCE7F6);
  static const Color informationBackground = Color(0xFFE5F6FD);
  static const Color information5 = Color(0xFF1769FF);
  static const Color information6 = Color(0xFF135FB4);
  static const Color information7 = Color(0xFF3C8AE1);
  static const Color information8 = Color(0xFF63A4ED);
  static const Color information9 = Color(0xFF5297E8);

  static const Color warning = Color(0xFFED6D03);
  static const Color warning1 = Color(0xFFF18A35);
  static const Color warning2 = Color(0xFFF4A768);
  static const Color warning3 = Color(0xFFF8C59A);
  static const Color warning4 = Color(0xFFFBE2CD);
  static const Color warningBackground = Color(0xFFFFF4E5);

  static const Color alert = Color(0xFFD3302F);
  static const Color alert1 = Color(0xFFDC5959);
  static const Color alert2 = Color(0xFFE58382);
  static const Color alert3 = Color(0xFFEDACAC);
  static const Color alert4 = Color(0xFFF6D6D5);
  static const Color alert5 = Color(0xFFDC3425);
  static const Color alertBackground = Color(0xFFFDEDED);
  static const Color transparent = Color(0x00000000);

  static const Color shadow = Color(0xFF7E7E7E);

  //More color
  static const Color gunmetalSolid = Color(0xff28303F);
  static const Color silverGray = Color(0xFF777777);
  static const Color indigo = Color(0xFF9747FF);
  static const Color devyGray = Color(0xFF5D5D5D);
  static const Color devyGray1 = Color(0xFF727272);
  static const Color blue = Color(0xff2196F3);
  static const Color silver = Color(0xffb5b5b5);
  static const Color lightGray = Color(0xffe5e5e5);
  static const Color gray300 = Color(0xffD0D5DD);
  static const Color gray900 = Color(0xff101828);
  static const Color grayShadow = Color(0xffF0F0F0);
  static const Color gray47 = Color(0xff475467);
  static const Color gray34 = Color(0xff475467);
  static const Color grayE4 = Color(0xffE4E7EC);
  static const Color redFF0A0A = Color(0xffFF0A0A);

  static const Color dialogBackgroundColor = Color(0xFF2F2F2F);
  static const Color gray344054 = Color(0xff344054);
  static const Color grayD7D7D7 = Color(0xffD7D7D7);
  static const Color grayFF0000 = Color(0xffFF0000);
  static const Color grayCDCDCD = Color(0xffCDCDCD);
  static const Color gray667085 = Color(0xff667085);
  static const Color gray4F4D4D = Color(0xff4F4D4D);
  static const Color gray848484 = Color(0xff848484);
  static const Color gray979797 = Color(0xFF979797);
  static const Color gray3B3B3B = Color(0xFF3B3B3B);
  static const Color red5453 = Color(0xFFFF5453);
  static const Color redFE2D2B = Color(0xFFFE2D2B);
  static const Color gray6B767F = Color(0xFF6B767F);
  static const Color gray98F = Color(0xFF989898);
  static const Color grayb7b8b9 = Color(0xFFb7b8b9);

  static const Color blackOlive = Color(0xFF3A3835);
  static const Color dimGray = Color(0xFF6A6A6A);
  static const Color quartz = Color(0xFF4D4A45);
  static const Color quickSilver = Color(0xffA9A8A3);
  static const Color oldSilver = Color(0xff848380);
  static const Color colorB310CA = Color(0xffB310CA);
}

class QueryColorConstants {
  static const Color colorDA38F1 = Color(0xffDA38F1);
  static const Color color5297E8 = Color(0xff5297E8);
  static const Color colorF138AA = Color(0xffF138AA);
  static const Color color43E46 = Color(0xffF43E46);
  static const Color color29BB81 = Color(0xff29BB81);
}


class QueryConstants {
  static ValueNotifier<String> queryValidationMessage = ValueNotifier<String>("Query is valid!");
  static TextEditingController previewSQLController = HighlightTextController(
      highlightWordsAndChars: QueryConstants.highlightCharacters
  );
  static TextEditingController queryController = HighlightTextController(
      highlightWordsAndChars: QueryConstants.highlightCharacters
  );

  static TextEditingController browserQueryController = HighlightTextController(
      highlightWordsAndChars: QueryConstants.highlightCharacters
  );
  static TextEditingController sqlQueryController = HighlightTextController(
      highlightWordsAndChars: QueryConstants.highlightCharacters
  );

  static final Set<String> clauses = {
    'select', 'insert', 'update', 'delete', 'from', 'where', 'group by', 'order by',
    'having', 'limit', 'offset', 'values', 'set', 'into', 'on', 'using', 'returning',
    'with', 'union', 'intersect', 'except'
  };
  static final Set<String> joins = {
    'join', 'inner join', 'left join', 'right join', 'full outer join', 'cross join',
    'left outer join', 'right outer join', 'natural join', 'self join', 'anti join'
  };
  static final Set<String> logicalOperators = {
    'and', 'or', 'not', 'in', 'between', 'like', 'is', 'is null', 'is not null',
    'exists', 'any', 'all', 'some', 'unique', 'overlaps', 'similar to', 'regexp'
  };
  static final Set<String> aggregateFunctions = {
    'count', 'sum', 'avg', 'min', 'max', 'array_agg', 'json_agg', 'group_concat',
    'string_agg', 'bit_and', 'bit_or', 'bool_and', 'bool_or', 'median', 'percentile_cont', 'percentile_disc'
  };
  static final Set<String> controlFlow = {
    'case', 'when', 'then', 'else', 'end', 'if', 'else if', 'elseif', 'loop', 'while', 'for', 'begin', 'declare', 'continue', 'break'
  };
  static final Set<String> otherKeywords = {
    'distinct', 'as', 'asc', 'desc', 'null', 'true', 'false', 'default', 'exists',
    'all', 'any', 'some', 'unique', 'union', 'intersect', 'except', 'limit', 'offset',
    'fetch', 'first', 'only', 'row', 'rows', 'next', 'prior', 'connect by', 'start with','auto_increment',
    'after', 'before', 'on update', 'on delete', 'cascade', 'restrict', 'set null', 'set default','modify column',
    'alter table', 'change column', 'collate'
  };


  static final Set<String> dataTypes = {
    'int', 'integer', 'smallint', 'bigint', 'decimal', 'numeric', 'float', 'double',
    'real', 'char', 'varchar', 'text', 'date', 'time', 'timestamp', 'boolean', 'blob',
    'clob', 'uuid', 'json', 'jsonb', 'xml', 'bytea', 'serial', 'bigserial'
  };
  static final Set<String> mathFunctions = {
    'abs', 'ceil', 'ceiling', 'floor', 'round', 'power', 'mod', 'sqrt', 'exp', 'log',
    'ln', 'log10', 'pi', 'sin', 'cos', 'tan', 'asin', 'acos', 'atan', 'degrees', 'radians', 'random'
  };
  static final Set<String> dateFunctions = {
    'current_date', 'current_time', 'current_timestamp', 'now', 'date_part', 'extract', 'age',
    'date_trunc', 'to_char', 'to_date', 'to_timestamp', 'interval'
  };
  static final Set<String> stringFunctions = {
    'length', 'char_length', 'character_length', 'lower', 'upper', 'substring',
    'trim', 'ltrim', 'rtrim', 'replace', 'position', 'concat', 'concat_ws', 'initcap',
    'left', 'right', 'reverse'
  };
  static final Set<String> windowFunctions = {
    'row_number', 'rank', 'dense_rank', 'percent_rank', 'cume_dist', 'ntile', 'lag', 'lead', 'first_value', 'last_value'
  };
  static final Set<String> constraints = {
    'primary key', 'foreign key', 'unique', 'check', 'constraint', 'references', 'index',
    'create', 'alter', 'drop', 'truncate', 'comment', 'rename', 'cascade', 'restrict', 'validate'
  };

  static final Set<String> validKeywords = {
    ...clauses,
    ...joins,
    ...logicalOperators,
    ...aggregateFunctions,
    ...controlFlow,
    ...otherKeywords,
    ...dataTypes,
    ...mathFunctions,
    ...dateFunctions,
    ...stringFunctions,
    ...windowFunctions,
    ...constraints

  };


  static final Map<String, Color> highlightCharacters = {
    for (var word in validKeywords)
      ...generateAllCaseVariations(word, QueryColorConstants.colorDA38F1),

    for (var word in ['>', '<', '=', '!=', '<=', '>=', '*'])
      word: QueryColorConstants.colorF138AA,
  };

  static Map<String, Color> generateAllCaseVariations(String word, Color color) {
    return {
      for (var variant in _generateAllCapitalizations(word))
        if (validKeywords.contains(variant.toLowerCase())) variant: color,
    };
  }

  static Set<String> _generateAllCapitalizations(String word) {
    int n = word.length;
    int totalCombinations = 1 << n; // 2^n combinations
    Set<String> variations = {};

    for (int i = 0; i < totalCombinations; i++) {
      String variation = List.generate(n, (j) =>
      (i & (1 << j)) == 0 ? word[j].toLowerCase() : word[j].toUpperCase()
      ).join();

      variations.add(variation);
    }

    return variations;
  }
}

/// for Box Shadow
class BoxShadowConstants {
  static List<BoxShadow>? shadow3xl = [
    BoxShadow(
      color: const Color(0xff898A8B).withOpacity(0.2),
      blurRadius: 24.0,
      spreadRadius: -4,
      offset: const Offset(0, 20),
    ),
  ];
}

/// for OTP Field
/// for OTP Field
class OTPFieldData {
  ///PinTheme
  static BorderRadius borderRadius = BorderRadius.circular(8);
  static double fieldHeight = 60;
  static double fieldWidth = 60;
  static double borderWidth = 1;
  static double fieldMiddleSpace = 20;
  static EdgeInsets fieldOuterPadding = const EdgeInsets.symmetric(vertical: 25, horizontal: 30);
  static Color? cursorColor = ColorConstants.secondaryColor4;
  static Color inactiveColor = AppThemes.getDividerColor();
  static Color inactiveOtpColor = AppThemes.getDividerColor();
  static Color activeColor = ColorConstants.secondaryColor4;
  static Color selectedColor = AppThemes.getBackgroundColor();
  static Color disabledColor = AppThemes.getDividerColor();
  static Color activeFillColor = const Color(0xFF2F2F2F);
  static Color selectedFillColor = const Color(0xFF2F2F2F);
  static Color inactiveFillColor = const Color(0xFF2F2F2F);
  static Color textColor = AppThemes.getTextIconColor();
  static Color errorBorderColor = ColorConstants.alert;
  static Color errorTextColor = ColorConstants.alert;
  static TextStyle errorTextStyle = AppThemes.frontStyle14();
  static HapticFeedbackTypes hapticFeedbackTypes = HapticFeedbackTypes.light;
  static PinCodeFieldShape shape = PinCodeFieldShape.box;
  static AnimationType animationType = AnimationType.none;
  static AutovalidateMode autoValidateMode = AutovalidateMode.onUserInteraction;
  static StreamController<ErrorAnimationType>? errorAnimationController;
  static bool autoUnFocus = true;
  static DialogConfig? dialogConfig;

  ///PinTheme
  static bool animatedFocus = false;
  static bool obscureText = false;
  static String obscuringCharacter = '●';
  static List<BoxShadow>? boxShadows = BoxShadowConstants.shadow3xl;
  static Widget? obscuringWidget;
  static bool useHapticFeedback = false;

  static bool blinkWhenObscuring = false;

  static Duration blinkDuration = const Duration(milliseconds: 500);

  static TextStyle? textStyle;
  static TextStyle? pastedTextStyle;
  static Color? backgroundColor;
  static MainAxisAlignment mainAxisAlignment = MainAxisAlignment.center;
  static Duration animationDuration = const Duration(milliseconds: 150);

  static Curve animationCurve = Curves.easeInOut;

  static TextInputType keyboardType = TextInputType.number;
  static bool autoFocus = true;
  static FocusNode? focusNode;
  static List<TextInputFormatter> inputFormatters = <TextInputFormatter>[
    if (OTPFieldData.keyboardType == TextInputType.number) ...[
      FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
      FilteringTextInputFormatter.digitsOnly,
    ],
  ];
  static bool enabled = true;
  static TextEditingController? controller;
  static bool enableActiveFill = true;

  static bool autoDismissKeyboard = true;

  static bool autoDisposeControllers = false;

  static TextCapitalization textCapitalization = TextCapitalization.none;

  static TextInputAction textInputAction = TextInputAction.done;

  static bool Function(String? text)? beforeTextPaste;
  static Function? onTap;
  static Brightness? keyboardAppearance;
  static FormFieldSetter<String>? onSaved;

  static bool enablePinAutofill = true;

  static bool showCursor = true;
  static double cursorWidth = 1;

  static double? cursorHeight;
  static AutofillContextAction onAutoFillDisposeAction = AutofillContextAction.commit;

  static bool useExternalAutoFillGroup = false;

  static String? hintCharacter;
  static TextStyle? hintStyle;
  static EdgeInsets scrollPadding = const EdgeInsets.all(20);
  static Gradient? textGradient;
  static bool readOnly = false;

  // static bool autoUnFocus = true;

  static EdgeInsetsGeometry errorTextSpace = const EdgeInsets.only(bottom: 20);

  static EdgeInsets errorTextMargin = EdgeInsets.zero;

  static TextDirection errorTextDirection = TextDirection.ltr;

  static int errorAnimationDuration = 500;

  static String errorMessage = "Incorrect OTP";
}

class PaddingConstant {
  static double gridPadding = 0;
  static double pagePadding = 0;
}

enum GridType {
  column_1,
  column_2,
  column_3,
  column_4,
  column_6,
  column_3_6_3,
  column_2_8_2,
  column_7_5,
  column_5_7,
  column_8_4,
  column_4_8,
  column_3_9,
  column_9_3,
}

class QRadioStyle {
  static const Color color = Color(0xff7D49F8);
  static const Color deSelectedColor = Color(0xff7e808c);
  static const Color disableColor = Color(0xffC8C8C8);
  static const Color textColor = Color(0xff000000);
  static const Color hoverColor = Color(0xffD3302F);
  static const double width = 16;
  static const double height = 16;
  static const double borderWidth = 2;
  static const double innerCircleWidth = 8;
  static const double innerCircleHeight = 8;
  static const bool isEnable = true;
  static const bool border = true;
  static const double boxShadowBlurRadius = 11;
  static const Offset boxShadowOffset = Offset(0, 5);
}

class QCheckBoxConstant {
  static const Color color = Color(0xff7D49F8);
  static const Color deSelectedColor = Color(0xff7e808c);
  static const double height = 24;
  static const double width = 24;
  static const bool isIndeterminate = false;
  static const bool value = false;
  static const bool border = true;
  static const double boxShadowBlurRadius = 11;
  static const Offset boxShadowOffset = Offset(0, 5);
  static const double borderRadius = 4.0;
  static const bool isEnable = true;
}



class QInputTextConstant {
  static const bool isDense = false;
  static const bool autofocus = false;
  static const String passwordValidationType = 'min';
  static const String numberValidationType = 'max';
  static const bool recheck = false;
  static const InputType inputType = InputType.Text;
  static const BorderType borderType = BorderType.Default;
  static const bool isValidationRequired = true;
  static const bool isOptionalButNeedToValidate = false;
  static const bool readOnly = false;
  static const bool isTextCenter = false;
  static const bool enabled = true;
  static const String counterTextValue = "";
  static const double fontSize = 16;
  static const Color hintTextColor = Color(0xff7e808c);
  static const Color defaultTextColor = Color(0xff000000);
  static const Color defaultDisableColor = Color(0xffC8C8C8);
  static const Color defaultFocusColor = Color(0xFF183053);
  static const Color defaultBorderColor = Color(0xffC8C8C8);
  static const Color defaultCursorColor = Color(0xff000000);
  static const Color defaultErrorColor = Color(0xffD3302F);
  static const Color disableFillColor = Color(0xffF2F2F2);
  static const Color defaultSuffixIconColor = ColorConstants.black22;
  static const double borderWidth = 1.0;
  static const double horizontalGap = 12.0;
  static const double verticalGap = 12.0;
  static const double outlineBorderRadius = 6.0;
  static const FontWeight defaultFontWeight = FontWeight.w400;
  static const FontWeight errorFontWeight = FontWeight.w400;
  static const double errorFontSize = 12.0;
  static const double suffixIconSize = 15.0;
  static const Color containerBgColor = Color(0xFF777777);
  static const double endTextPadding = 4.0;
  static const bool defaultValidator = false;
  static const bool visibleClearIcon = false;
  static const bool isEndTextShow = false;
  static const bool isEndContainerShow = false;
  static const bool isDropDownShow = false;
  static const bool inputTextPrefixShow = false;
  static const bool inputTextSuffixShow = false;
  static const bool isColorWidgetShow = false;
  static const double labelTextSize = 18.0;
  static const double endTextSize = 12.0;
  static const String inputTextSuffixText = "";
  static const String inputTextPrefixText = "";
  static const double popupMenuItemHeight = 20.0;
}
class QInputTextConstantNew {
  static const bool isDense = false;
  static const bool autofocus = false;
  static const String passwordValidationType = 'min';
  static const String numberValidationType = 'max';
  static const bool recheck = false;
  static const InputType inputTypes = InputType.Text;
  static const BorderType borderTypes = BorderType.Default;
  static const bool isValidationRequired = true;
  static const bool isOptionalButNeedToValidate = false;
  static const bool readOnly = false;
  static const bool isTextCenter = false;
  static const bool enabled = true;
  static const String counterTextValue = "";
  static const double fontSize = 16;
  static const Color hintTextColor = Color(0xff7e808c);
  static const Color defaultTextColor = Color(0xff000000);
  static const Color defaultDisableColor = Color(0xffC8C8C8);
  static const Color defaultFocusColor = Color(0xFF183053);
  static const Color defaultBorderColor = Color(0xffC8C8C8);
  static const Color defaultCursorColor = Color(0xff000000);
  static const Color defaultErrorColor = Color(0xffD3302F);
  static const Color disableFillColor = Color(0xffF2F2F2);
  static const Color defaultSuffixIconColor = ColorConstants.black22;
  static const double borderWidth = 1.0;
  static const double horizontalGap = 12.0;
  static const double verticalGap = 12.0;
  static const double outlineBorderRadius = 6.0;
  static const FontWeight defaultFontWeight = FontWeight.w400;
  static const FontWeight errorFontWeight = FontWeight.w400;
  static const double errorFontSize = 12.0;
  static const double suffixIconSize = 15.0;
  static const Color containerBgColor = Color(0xFF777777);
  static const double endTextPadding = 4.0;
  static const bool defaultValidator = false;
  static const bool visibleClearIcon = false;
  static const bool isEndTextShow = false;
  static const bool isEndContainerShow = false;
  static const bool isDropDownShow = false;
  static const bool inputTextPrefixShow = false;
  static const bool inputTextSuffixShow = false;
  static const bool isColorWidgetShow = false;
  static const double labelTextSize = 18.0;
  static const double endTextSize = 12.0;
  static const String inputTextSuffixText = "";
  static const String inputTextPrefixText = "";
  static const double popupMenuItemHeight = 20.0;
}

class QRangeConstant {
  static const bool showLabels = true;
  static const bool isRange = false;
  static const double rangeMinValue = 0;
  static const double rangeMaxValue = 100;
}

class QSvgIconConstant {
  static const BoxFit boxFit = BoxFit.contain;
  static const Alignment alignment = Alignment.center;
  static const bool matchTextDirection = false;
  static const bool allowDrawingOutsideViewBox = false;
  static const BlendMode colorBlendMode = BlendMode.srcIn;
  static const Clip clipBehavior = Clip.hardEdge;
}

class QAlertDialogConstant {
  static double alertDialogBorderRadius = 5;
}

class Config {

  /// cacheDuration
  static const Duration cacheDuration = Duration(hours: 1);
}

class SettingConstants {
  static bool passLoading = false;
  static bool nameLoading = false;
}

class SidebarConstants {
  static int leftSidebrInitPageIndex = 0;
  static bool isAddingPageFromMenu = false;
  static bool isApplyToAllPages = false;
//static String newSliderHeight = "300";
//static String newSliderWidth = "200";
}

class Overflow {
  static const String overflowX = 'overflow-X';
  static const String overflowY = 'overflow-Y';
  static const String overflowXY = 'overflow-XY';
  static const String overflowHidden = 'overflow-hidden';

  static const overflow = [
    overflowHidden,
    overflowX,
    overflowY,
    overflowXY,
  ];
}

Widget buildOverflow(
    {required String overflow,
      required ScrollController verticalScrollController,
      required ScrollController horizontalScrollController,
      required Widget child}) {
  switch (overflow) {
    case Overflow.overflowX:
      return SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          controller: verticalScrollController,
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            controller: horizontalScrollController,
            scrollDirection: Axis.horizontal,
            child: child,
          ),
          /*),*/
        );
    case Overflow.overflowY:
      return SingleChildScrollView(
          controller: verticalScrollController,
          scrollDirection: Axis.vertical,
          child: child,
        );
    case Overflow.overflowXY:
      return SingleChildScrollView(
          controller: verticalScrollController,
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            controller: horizontalScrollController,
            scrollDirection: Axis.horizontal,
            child: child,
          ),
        );
    default:
      return child;
  }
}

Widget buildRotedWidget({required Widget child, double? angle,Clip? clipBehavior,bool? flipX,bool?flipY}){
  return ClipRect(
    clipBehavior:clipBehavior??Clip.none,
    child: Transform.flip(
      flipX: flipX??false,
      flipY: flipY??false,
      child: Transform.rotate(
          angle: angle ?? 0,
          child: child
      ),
    ),
  );
}





class LoaderAnimations{

  static String loader1 = 'assets/lottie/loader_one.json';
  static String loader2 = 'assets/lottie/loader_two.json';
  static String loader3 = 'assets/lottie/loader_three.json';
  static String loader4 = 'assets/lottie/loader_four.json';
  static String loader5 = 'assets/lottie/loader_five.json';
  static String loader6 = 'assets/lottie/loader_six.json';
  static String loader7 = 'assets/lottie/loader_seven.json';
  static String loader8 = 'assets/lottie/loader_eight.json';

  static List<String> loaderList = [
    loader1,
    loader2,
    loader3,
    loader4,
    loader5,
    loader6,
    loader7,
    loader8,
  ];

}

class ParallaxType{
  static const String horizontal ="Horizontal";
  static const String vertical ="Vertical";
  static const String zoom = "Zoom";


  static var parallaxTypeList = [
    vertical,
    horizontal,
    zoom
  ];

}

class MapConstants{
  static const String googleMapKey="AIzaSyAilt_8cTAaLj51xHphaKPx_27jrrcrTAw";
}

var crossOriginHeader = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
  'Access-Control-Allow-Headers': 'Origin, Content-Type, X-Auth-Token',
  'Access-Control-Allow-Credentials': 'true',
};

class BatchColor{
  final Color? bgColor;
  final Color? textColor;
  const BatchColor(this.bgColor, this.textColor);
}

class QDropDownConstant {
  static const EdgeInsets padding = EdgeInsets.symmetric(horizontal: 12, vertical: 12);
  static const Alignment alignment = Alignment.center;
  static const double itemHeight = 25.0;
  static const String hint = 'Select an item';
  static const double iconWidth = 0.0;
  static const bool isRightContent = false;
  static const double cornerRadius = 8.0;
  static const bool hasBorder = true;
  static const bool readOnly = false;
  static const bool showCheckIcon = true;
  static const DropDownBroder borderType = DropDownBroder.UnderLine;
  static const Color defaultTextColor = Color(0xFFC8C8C8);
  static const Color activeColor = Color(0xFF183053);
  static const Color defaultColor = Color(0xFFC8C8C8);
  static const Color initialTextColor = Color(0xFF000000);
  static const Color defaultBorderColor = Color(0xffC8C8C8);
}
///Alphabets batch Color
BatchColor batchColor(String? alphabets){
  switch(alphabets.toString().toLowerCase()){
    case "a":
      return const BatchColor(Color(0xFFAB0CFF), Color(0xFFFFFFFF));
    case "b":
      return const BatchColor(Color(0xFF3283FF), Color(0xFF000000));
    case "c":
      return const BatchColor(Color(0xFF85660C), Color(0xFFFFFFFF));
    case "d":
      return const BatchColor(Color(0xFF792CB9), Color(0xFFFFFFFF));
    case "e":
      return const BatchColor(Color(0xFF565656), Color(0xFFFFFFFF));
    case "f":
      return const BatchColor(Color(0xFF1C8356), Color(0xFFFFFFFF));
    case "g":
      return const BatchColor(Color(0xFF16FF32), Color(0xFF000000));
    case "h":
      return const BatchColor(Color(0xFFF8E2A1), Color(0xFF000000));
    case "i":
      return const BatchColor(Color(0xFFE3E3E3), Color(0xFF000000));
    case "j":
      return const BatchColor(Color(0xFF1CBF4E), Color(0xFF000000));
    case "k":
      return const BatchColor(Color(0xFFC5441C), Color(0xFFFFFFFF));
    case "l":
      return const BatchColor(Color(0xFFDFA1FE), Color(0xFF000000));
    case "m":
      return const BatchColor(Color(0xFFFC00F8), Color(0xFFFFFFFF));
    case "n":
      return const BatchColor(Color(0xFF325A9B), Color(0xFFFFFFFF));
    case "o":
      return const BatchColor(Color(0xFFFFAF16), Color(0xFF000000));
    case "p":
      return const BatchColor(Color(0xFFF9A19F), Color(0xFF000000));
    case "q":
      return const BatchColor(Color(0xFF91AD1C), Color(0xFF000000));
    case "r":
      return const BatchColor(Color(0xFFF7222E), Color(0xFFFFFFFF));
    case "s":
      return const BatchColor(Color(0xFF1CFFCF), Color(0xFF000000));
    case "t":
      return const BatchColor(Color(0xFF2ED9FF), Color(0xFF000000));
    case "u":
      return const BatchColor(Color(0xFFB10CA1), Color(0xFFFFFFFF));
    case "v":
      return const BatchColor(Color(0xFFC174A7), Color(0xFFFFFFFF));
    case "w":
      return const BatchColor(Color(0xFFFE1CBF), Color(0xFFFFFFFF));
    case "x":
      return const BatchColor(Color(0xFFB10068), Color(0xFFFFFFFF));
    case "y":
      return const BatchColor(Color(0xFFFBE526), Color(0xFF000000));
    case "z":
      return const BatchColor(Color(0xFFFB0087), Color(0xFFFFFFFF));
    case "1":
      return const BatchColor(Color(0xFFAB0CFF), Color(0xFFFFFFFF));
    case "2":
      return const BatchColor(Color(0xFF3283FF), Color(0xFF000000));
    case "3":
      return const BatchColor(Color(0xFF85660C), Color(0xFFFFFFFF));
    case "4":
      return const BatchColor(Color(0xFF792CB9), Color(0xFFFFFFFF));
    case "5":
      return const BatchColor(Color(0xFF565656), Color(0xFFFFFFFF));
    case "6":
      return const BatchColor(Color(0xFF1C8356), Color(0xFFFFFFFF));
    case "7":
      return const BatchColor(Color(0xFF16FF32), Color(0xFF000000));
    case "8":
      return const BatchColor(Color(0xFFF8E2A1), Color(0xFF000000));
    case "9":
      return const BatchColor(Color(0xFFE3E3E3), Color(0xFF000000));
    case "0":
      return const BatchColor(Color(0xFF1CBF4E), Color(0xFF000000));
    default:
      return const BatchColor(Color(0xFF000000), Color(0xFFFFFFFF));
  }
}

class HiveConstants {
  static const String token = 'token';
  static const String newToken = 'new_token';
  static const String userId = 'userId';
  static const String prj = 'prj';
  static const String headers = 'headers';
  static const String config = 'config';
  static const String email = 'email';
  static const String password = 'password';
  static const String userName = 'userName';
  static const String profileImage = 'profileImage';
  static const String remEmail = 'remEmail';
  static const String remPassword = 'remPassword';
  static const String userData = 'userData';
  static const String tempEmail = 'tempEmail';
  static String projectId = 'projectId';
  static String projectName = 'projectName';
  static String pageId = 'pageId';
  static String pageName = 'pageName';
  static String isLogin = 'isLogin';
  static String currentWorkspaceId = 'currentWorkspaceId';
  static const String connectionKey = 'connections';
 // static TemplateState? state;
}
