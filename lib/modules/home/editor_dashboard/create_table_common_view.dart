import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/common_screen/common_tooltip.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/modules/home/tooltip/models/just_the_controller.dart';
import 'package:sql_manager/r_widget/r_checkBox.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class CreateTableCommonView extends StatefulWidget implements PreferredSizeWidget {

  const CreateTableCommonView({super.key});

  @override
  State<CreateTableCommonView> createState() => _CreateTableCommonViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _CreateTableCommonViewState extends State<CreateTableCommonView> {
  late HomeBloc homeBloc;
  List<String> typeMenuArray = [
    "INT",
    "VARCHAR",
    "TEXT",
    "DATE",
    "TINYINT",
    "SMALLINT",
    "MEDIUMINT",
    "BIGINT",
    "DECIMAL",
    "FLOAT",
    "DOUBLE",
    "REAL",
    "BIT",
    "BOOLEAN",
    "SERIAL",
    "DATE",
    "DATETIME",
    "TIMESTAMP",
    "TIME",
    "YEAR",
    "CHAR",
    "TINYTEXT",
    "TEXT",
    "MEDIUMTEXT",
    "LONGTEXT",
    "BINARY",
    "VARBINARY",
    "TINYBLOB",
    "BLOB",
    "MEDIUMBLOB",
    "LONGBLOB",
    "ENUM",
    "SET",
    "GEOMETRY",
    "POINT",
    "LINESTRING",
    "POLYGON",
    "MULTIPOINT",
    "MULTILINESTRING",
    "MULTIPOLYGON",
    "GEOMETRYCOLLECTION",
    "JSON"
  ];
  List<String> defaultMenuArray = [
    "NONE",
    "as defined:",
    "NULL",
    "CURRENT_TIMESTAMP"
  ];
  List<String> collationTypes = [
    "utf8_general_ci",
    "utf8_bin",
    "utf8_unicode_ci",
    "utf8mb4_general_ci",
    "utf8mb4_unicode_ci",
    "utf8mb4_bin",
    "utf8mb4_0900_ai_ci",
    "latin1_general_ci",
    "latin1_general_cs",
    "latin1_swedish_ci",
    "binary"
  ];
  List<String> attributeMenuArray = [
    "BINARY",
    "UNSIGNED",
    "UNSIGNED ZEROFILL",
    "on update CURRENT_TIMESTAMP",
    "COMPRESSED=zlib"
  ];

  List<String> indexMenuArray = [
    "PRIMARY",
    "UNIQUE",
    "INDEX",
    "FULLTEXT",
    "SPATIAL"
  ];
  final ValueNotifier<int> _columnValue = ValueNotifier<int>(1);
  final ValueNotifier<int> _partitionValue = ValueNotifier<int>(1);
  List<String> virtualityMenuArray = ["VIRTUAL", "STORED"];
  List<String> moveColumnTypes = [
    "AFTER",
    "First",
  ];
  List<String> mediaTypeMenuArray = [
    "image/png", "image/jpeg", "video/mp4"
  ];
  List<String> displayTransformationMenuArray = [
    "image/jpeg",
    "text/plain",
    "application/octedstream",
    "image/png",
    "text/octetstream"
  ];
  List<String> inputTransformationMenuArray = [
    "image/jpeg",
    "text/plain",
    "application/octedstream",
    "image/png",
    "text/octetstream"
  ];

  // Controller to manage tooltips
  final Map<int, JustTheController> _tooltipControllers = {};
  JustTheController? _activeTooltipController;

  // Method to get or create a tooltip controller for a given index
  JustTheController _getTooltipController(int index) {
    return _tooltipControllers.putIfAbsent(index, () => JustTheController());
  }

  var typeTooltipText = "selection type";
  String defaultTooltipText="For default values, please enter just a single value, without backslash escaping or quotes, using this format: a";
  String valueTooltipText = '''Please enter the values for transformation options using this format: 'a', 100, b, 'c'...
  If you ever need to put a backslash ("\\") or a single quote ("'") amongst those values, precede it with a backslash (for example '\\xyz' or 'a\\'b').''';

  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
  }


  void _increment() {
    _columnValue.value++;
  }

  void _decrement() {
    if (_columnValue.value > 1) _columnValue.value--;
  }

  void _partitionIncrement() {
    _partitionValue.value++;
  }

  void _partitionDecrement() {
    if (_partitionValue.value > 1) _partitionValue.value--;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).backgroundColor,
        ),
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            Expanded(
              child: ScrollConfiguration(
                behavior: MyCustomScrollBehavior(),
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
                        //int index=0;
                        int index=-1;
                        if(state.tableModelClassList.isNotEmpty){
                          if(state.selectedSchemaTableModel!=null){
                            index = state.tableModelClassList.indexWhere((element) => element.tableId == state.selectedSchemaTableModel!.tableId);
                            //if (index== -1) index = 0;
                          }
                        }
                        if(state.selectedRowId!=null && state.selectedRowId!=-1){
                          int selectedTableIndex = state.tableModelClassList.indexWhere((table) =>
                              table.columnModelClass.any((column) => column.columnId == state.selectedRowId.toString()));
                          if (selectedTableIndex != -1) {
                            var selectedColumnIndex = state.tableModelClassList[selectedTableIndex].columnModelClass.indexWhere(
                                    (column) => column.columnId == state.selectedRowId.toString());
                            return state.tableModelClassList.isEmpty || state.tableModelClassList==null || index==-1 ? SizedBox() :
                            ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 17.0, right: 17.0, top: 25,),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            RText(
                                              text: "Table Name:",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: Theme.of(context).colorScheme.onPrimary
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            RInputText(
                                              labelText: '',
                                              //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnName.length)),
                                              maxLines: 1,
                                              isEndContainerShow: true,
                                              height: 30,
                                              width: 271,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0,
                                                  top: 4.0,
                                                  right: 4,
                                                  bottom: 4),
                                              enabled: true,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              onEditingComplete: () {},
                                              onValued: (val) {},
                                              onChange: (String value) async {

                                              },
                                            ),
                                            const SizedBox(width: 15),
                                            RText(
                                              text: "Add",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: Theme.of(context).colorScheme.onPrimary
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Container(
                                              height: 30,
                                              width: 83,
                                              decoration: BoxDecoration(
                                                color: ColorConstants.transparent,
                                                border: Border.all(color: Theme.of(context).dividerColor),
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                                                      child: ValueListenableBuilder<int>(
                                                          valueListenable: _columnValue,
                                                          builder: (context,columnValue,child) {
                                                            return Container(
                                                              child:  RText(
                                                                text: "$columnValue",
                                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                    fontWeight: FontWeight.w400,
                                                                    color: Theme.of(context).colorScheme.onPrimary
                                                                ),
                                                              ),
                                                            );
                                                          }
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    height: 30,
                                                    width: 17,
                                                    decoration: BoxDecoration(
                                                      color: Theme.of(context).dividerColor,
                                                      borderRadius: const BorderRadius.only(
                                                        topRight: Radius.circular(4),
                                                        bottomRight: Radius.circular(4),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        InkWell(
                                                            onTap: _increment,
                                                            child: Icon(
                                                              Icons.keyboard_arrow_up ,
                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                              size: 13.0, // Custom arrow size
                                                            )
                                                        ),
                                                        InkWell(
                                                            onTap: _decrement,
                                                            child: Icon(
                                                              Icons.keyboard_arrow_down,
                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                              size: 13.0, // Custom arrow size
                                                            )
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            RText(
                                              text: "Column(S)",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: Theme.of(context).colorScheme.onPrimary
                                              ),
                                            ),
                                            const SizedBox(width: 15),
                                            RContainerButton(
                                              innerPadding: EdgeInsets.only(left: 10,right: 10),
                                              text: "Go",
                                              height: 30,
                                              width: 57,
                                              bgColor:  AppThemes.commonTableButtonColor,
                                              borderRadius: 4.0,
                                              isIconSvg: false,
                                              svgIconLeft: Padding(
                                                padding: const EdgeInsets.only(left:5.0),
                                                child: RSVGIcon(
                                                  imageName: "contact_plus",
                                                  imagePath: "svg",
                                                  color:Theme.of(context).colorScheme.onPrimary,
                                                  height: 15,
                                                  width: 15,
                                                ),
                                              ),
                                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: ColorConstants.white
                                              ),
                                              onPressed: () {

                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(bottom:15.0),
                                        child: buildTableColumns(index, selectedColumnIndex,state),
                                      ),
                                    ],
                                  )
                              ),
                            );
                          }
                        }

                        return
                          state.tableModelClassList.isEmpty || state.tableModelClassList==null || index==-1 ? SizedBox() :
                          ScrollConfiguration(
                            behavior: MyCustomScrollBehavior(),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 17.0, right: 17.0, top: 25,),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        RText(
                                          text: "Table Name:",
                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                              color: Theme.of(context).colorScheme.onPrimary
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        RInputText(
                                          labelText: '',
                                          //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnName.length)),
                                          maxLines: 1,
                                          isEndContainerShow: true,
                                          height: 30,
                                          width: 271,
                                          textColor: Theme.of(context).colorScheme.onPrimary,
                                          contentPadding: const EdgeInsets.only(
                                              left: 4.0,
                                              top: 4.0,
                                              right: 4,
                                              bottom: 4),
                                          enabled: true,
                                          cursorColor: Theme.of(context).colorScheme.onPrimary,
                                          bgColor: ColorConstants.transparent,
                                          hintTextColor: Theme.of(context).hintColor,
                                          fontSize: 13,
                                          verticalGap: 14,
                                          cornerRadius: 4,
                                          hintTextString: "",
                                          borderWidth: 0,
                                          borderColor: Theme.of(context).dividerColor,
                                          focusColor: Theme.of(context).colorScheme.onPrimary,
                                          fontWeight: FontWeight.w500,
                                          inputType: InputType.Text,
                                          isDropDownShow: false,
                                          inputTextSuffixShow: false,
                                          onEditingComplete: () {},
                                          onValued: (val) {},
                                          onChange: (String value) async {

                                          },
                                        ),
                                        const SizedBox(width: 15),
                                        RText(
                                          text: "Add",
                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                              color: Theme.of(context).colorScheme.onPrimary
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Container(
                                          height: 30,
                                          width: 83,
                                          decoration: BoxDecoration(
                                            color: ColorConstants.transparent,
                                            border: Border.all(color: Theme.of(context).dividerColor),
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                                                  child: ValueListenableBuilder<int>(
                                                    valueListenable: _columnValue,
                                                    builder: (context,columnValue,child) {
                                                      return Container(
                                                        child:  RText(
                                                          text: "$columnValue",
                                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                              fontWeight: FontWeight.w400,
                                                              color: Theme.of(context).colorScheme.onPrimary
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                height: 30,
                                                width: 17,
                                                decoration: BoxDecoration(
                                                  color: Theme.of(context).dividerColor,
                                                  borderRadius: const BorderRadius.only(
                                                    topRight: Radius.circular(4),
                                                    bottomRight: Radius.circular(4),
                                                  ),
                                                ),
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    InkWell(
                                                      onTap: _increment,
                                                      child: Icon(
                                                        Icons.keyboard_arrow_up ,
                                                        color: Theme.of(context).colorScheme.onPrimary,
                                                        size: 12.0, // Custom arrow size
                                                      )
                                                    ),
                                                    InkWell(
                                                      onTap: _decrement,
                                                      child: Icon(
                                                        Icons.keyboard_arrow_down,
                                                        color: Theme.of(context).colorScheme.onPrimary,
                                                        size: 12.0, // Custom arrow size
                                                      )
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        RText(
                                          text: "Column(S)",
                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                              color: Theme.of(context).colorScheme.onPrimary
                                          ),
                                        ),
                                        const SizedBox(width: 15),
                                        RContainerButton(
                                          innerPadding: EdgeInsets.only(left: 10,right: 10),
                                          text: "Go",
                                          height: 30,
                                          width: 57,
                                          bgColor:  AppThemes.commonTableButtonColor,
                                          borderRadius: 4.0,
                                          isIconSvg: false,
                                          svgIconLeft: Padding(
                                            padding: const EdgeInsets.only(left:5.0),
                                            child: RSVGIcon(
                                              imageName: "contact_plus",
                                              imagePath: "svg",
                                              color:Theme.of(context).colorScheme.onPrimary,
                                              height: 15,
                                              width: 15,
                                            ),
                                          ),
                                          textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                              fontWeight: FontWeight.w400,
                                              color: ColorConstants.white
                                          ),
                                          onPressed: () {

                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  for (int i = 0; i < state.tableModelClassList[index??0].columnModelClass.length; i++) ...[
                                    buildTableColumns(index, i,state)
                                  ],
                                ],
                              ),
                            ),
                          );
                      }),
                      Container(
                        width: MediaQuery.sizeOf(context).width,
                        color: Theme.of(context).colorScheme.onSurface,
                        child: Padding(
                          padding: const EdgeInsets.only(left:17.0,right:17.0, top:15.0, bottom: 15.0),
                          child: ScrollConfiguration(
                            behavior: MyCustomScrollBehavior(),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      RText(
                                        text: "Table Comments:",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: Theme.of(context).colorScheme.onPrimary
                                        ),
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnName.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: 38,
                                        width: 351,
                                        contentPadding: const EdgeInsets.only(
                                            left: 4.0,
                                            top: 4.0,
                                            right: 4,
                                            bottom: 4),
                                        enabled: true,
                                        textColor: Theme.of(context).colorScheme.onPrimary,
                                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                                        bgColor: ColorConstants.transparent,
                                        textFieldDecorationFilled:true,
                                        fillColor: Theme.of(context).backgroundColor,
                                        hintTextColor: Theme.of(context).hintColor,
                                        borderColor: Theme.of(context).dividerColor,
                                        focusColor: Theme.of(context).colorScheme.onPrimary,
                                        fontSize: 13,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "",
                                        borderWidth: 0,
                                        fontWeight: FontWeight.w500,
                                        inputType: InputType.Text,
                                        isDropDownShow: false,
                                        inputTextSuffixShow: false,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        onChange: (String value) async {

                                        },
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 10,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Collation:",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 356,height: 200),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(collationTypes.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior: MyCustomScrollBehavior(),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          collationTypes[indexes],
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          });
                                        },
                                        child: IgnorePointer(
                                            ignoring: true,
                                            child: RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                                              labelText: '',
                                              isEndContainerShow: true,
                                              height: 38,
                                              width: 351,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              textFieldDecorationFilled:true,
                                              fillColor: Theme.of(context).backgroundColor,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: true,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){

                                                  },
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){

                                              },
                                            )
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 10,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Storage Engine:",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                          Padding(
                                              padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                              child: InkWell(
                                                onHover: (hovered) {
                                                },
                                                child: RSVGIcon(
                                                    imageName: "information",
                                                    imagePath: "svg",
                                                    width: 12,
                                                    height: 12,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              )
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 164,height: 200),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(collationTypes.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior: MyCustomScrollBehavior(),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          collationTypes[indexes],
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          });
                                        },
                                        child: IgnorePointer(
                                            ignoring: true,
                                            child: RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                                              labelText: '',
                                              isEndContainerShow: true,
                                              height: 38,
                                              width: 159,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              textFieldDecorationFilled:true,
                                              fillColor: Theme.of(context).backgroundColor,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: true,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){

                                                  },
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){

                                              },
                                            )
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left:17.0,right:17.0, top:15.0, bottom: 15.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RText(
                              text: "RARTITION definition",
                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: Theme.of(context).colorScheme.onPrimary
                              ),
                            ),
                            Padding(
                                padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                child: InkWell(
                                  onHover: (hovered) {
                                  },
                                  child: RSVGIcon(
                                      imageName: "information",
                                      imagePath: "svg",
                                      width: 12,
                                      height: 12,
                                      color: Theme.of(context).colorScheme.onPrimary
                                  ),
                                )
                            )
                          ],
                        ),
                      ),
                      Container(
                        width: MediaQuery.sizeOf(context).width,
                        color: Theme.of(context).colorScheme.onSurface,
                        child: Padding(
                          padding: const EdgeInsets.only(left:17.0,right:17.0, top:15.0, bottom: 15.0),
                          child: ScrollConfiguration(
                            behavior: MyCustomScrollBehavior(),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      RText(
                                        text: "Partition By:",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: Theme.of(context).colorScheme.onPrimary
                                        ),
                                      ),
                                      const SizedBox(width: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 233,height: 200),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(collationTypes.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior: MyCustomScrollBehavior(),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          collationTypes[indexes],
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          });
                                        },
                                        child: IgnorePointer(
                                            ignoring: true,
                                            child: RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                                              labelText: '',
                                              isEndContainerShow: true,
                                              height: 30,
                                              width: 228,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              textFieldDecorationFilled:true,
                                              fillColor: Theme.of(context).backgroundColor,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: true,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){

                                                  },
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){

                                              },
                                            )
                                        ),
                                      ),
                                      const SizedBox(width: 9),
                                      RText(
                                        text: "(",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: Theme.of(context).secondaryHeaderColor,
                                        ),
                                      ),
                                      const SizedBox(width: 9),
                                      RInputText(
                                        readOnly: false,
                                        maxLines: 100,
                                        //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                                        labelText: '',
                                        isEndContainerShow: true,
                                        height: 30,
                                        width: 210,
                                        contentPadding: const EdgeInsets.only(
                                            left: 4.0, top: 4.0, right: 4, bottom: 4),
                                        enabled: true,
                                        textColor: Theme.of(context).colorScheme.onPrimary,
                                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                                        bgColor: ColorConstants.transparent,
                                        textFieldDecorationFilled:true,
                                        fillColor: Theme.of(context).backgroundColor,
                                        hintTextColor: Theme.of(context).hintColor,
                                        borderColor: Theme.of(context).dividerColor,
                                        focusColor: Theme.of(context).colorScheme.onPrimary,
                                        fontSize: 13,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "Expression or Column list",
                                        borderWidth: 0,
                                        fontWeight: FontWeight.w500,
                                        inputType: InputType.Text,
                                        isDropDownShow: true,
                                        inputTextSuffixShow: false,
                                        onChange: (val) {

                                        },
                                        onTab: (){

                                        },
                                      ),
                                      const SizedBox(width: 9),
                                      RText(
                                        text: ")",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: Theme.of(context).secondaryHeaderColor,
                                        ),
                                      ),
                                      const SizedBox(width: 9),
                                    ],
                                  ),
                                  SizedBox(height: 10,),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      RText(
                                        text: "Partitions",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: Theme.of(context).colorScheme.onPrimary
                                        ),
                                      ),
                                      const SizedBox(width: 9),
                                      Container(
                                        height: 30,
                                        width: 83,
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).backgroundColor,
                                          border: Border.all(color: Theme.of(context).dividerColor),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                                                child: ValueListenableBuilder<int>(
                                                    valueListenable: _partitionValue,
                                                    builder: (context,partitionValue,child) {
                                                      return Container(
                                                        child:  RText(
                                                          text: "$partitionValue",
                                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                              fontWeight: FontWeight.w400,
                                                              color: Theme.of(context).colorScheme.onPrimary
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                ),
                                              ),
                                            ),
                                            Container(
                                              height: 30,
                                              width: 17,
                                              decoration: BoxDecoration(
                                                color: Theme.of(context).dividerColor,
                                                borderRadius: const BorderRadius.only(
                                                  topRight: Radius.circular(4),
                                                  bottomRight: Radius.circular(4),
                                                ),
                                              ),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  InkWell(
                                                      onTap: _partitionIncrement,
                                                      child: Icon(
                                                        Icons.keyboard_arrow_up ,
                                                        color: Theme.of(context).colorScheme.onPrimary,
                                                        size: 12.0, // Custom arrow size
                                                      )
                                                  ),
                                                  InkWell(
                                                      onTap: _partitionDecrement,
                                                      child: Icon(
                                                        Icons.keyboard_arrow_down,
                                                        color: Theme.of(context).colorScheme.onPrimary,
                                                        size: 12.0, // Custom arrow size
                                                      )
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top:16,bottom:20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            RContainerButton(
                              innerPadding: EdgeInsets.only(left: 10,right: 10),
                              text: "Preview SQL",
                              height: 30,
                              width: 112,
                              decoration: BoxDecoration(
                                color: ColorConstants.transparent,
                                border: Border.all(
                                  color: Theme.of(context).secondaryHeaderColor, // Border color
                                  width: 1, // Border width
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              borderRadius: 4.0,
                              isIconSvg: false,
                              svgIconLeft: Padding(
                                padding: const EdgeInsets.only(left:5.0),
                                child: RSVGIcon(
                                  imageName: "contact_plus",
                                  imagePath: "svg",
                                  color:Theme.of(context).colorScheme.onPrimary,
                                  height: 15,
                                  width: 15,
                                ),
                              ),
                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: Theme.of(context).colorScheme.onPrimary
                              ),
                              onPressed: () {

                              },
                            ),
                            SizedBox(width: 5,),
                            RContainerButton(
                              innerPadding: EdgeInsets.only(left: 10,right: 10),
                              text: "Save",
                              height: 30,
                              width: 68,
                              bgColor:  AppThemes.commonTableButtonColor,
                              borderRadius: 4.0,
                              isIconSvg: false,
                              svgIconLeft: Padding(
                                padding: const EdgeInsets.only(left:5.0),
                                child: RSVGIcon(
                                  imageName: "contact_plus",
                                  imagePath: "svg",
                                  color:Theme.of(context).colorScheme.onPrimary,
                                  height: 15,
                                  width: 15,
                                ),
                              ),
                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: ColorConstants.white
                              ),
                              onPressed: () {

                              },
                            ),
                            SizedBox(width: 17,),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }

  Widget buildTableColumns(int index, int i, HomeState state,) {
    return Padding(
      padding: EdgeInsets.only(left: 17.0, right: 17.0, top: 17, bottom: i ==state.tableModelClassList[index??0].columnModelClass.length-1?17:2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RText(
                text: "Name",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Theme.of(context).colorScheme.onPrimary
                ),
              ),
              const SizedBox(height: 9),
              RInputText(
                labelText: '',
                controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnName.length)),
                maxLines: 1,
                isEndContainerShow: true,
                height: 40,
                width: 120,
                textColor: Theme.of(context).colorScheme.onPrimary,
                contentPadding: const EdgeInsets.only(
                    left: 4.0,
                    top: 4.0,
                    right: 4,
                    bottom: 4),
                enabled: true,
                cursorColor: Theme.of(context).colorScheme.onPrimary,
                bgColor: ColorConstants.transparent,
                hintTextColor: Theme.of(context).hintColor,
                fontSize: 13,
                verticalGap: 14,
                cornerRadius: 4,
                hintTextString: "Name",
                borderWidth: 0,
                borderColor: Theme.of(context).dividerColor,
                focusColor: Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.w500,
                inputType: InputType.Text,
                isDropDownShow: false,
                inputTextSuffixShow: false,
                onEditingComplete: () {},
                onValued: (val) {},
                onChange: (String value) async {
                  ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnName: value);
                  BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                },
              ),
            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Type",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  )
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125,height: 200),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnType: typeMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(typeMenuArray.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (typeMenuArray[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnType)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  typeMenuArray[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child: RInputText(
                      readOnly: true,
                      maxLines: 100,
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                      labelText: '',
                      isEndContainerShow: true,
                      height: 40,
                      width: 120,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: true,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){

                          },
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){

                      },
                    )
                ),
              ),
            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Length/Values",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  Padding(
                      padding: const EdgeInsets.only(top:6.0,left: 7.0),
                      child: InkWell(
                        onHover: (hovered) {
                          if (hovered) {
                            // Hide the previously active tooltip
                            if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1"))) {
                              _activeTooltipController?.hideTooltip();
                            }
                            _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1")).showTooltip();
                            _activeTooltipController = _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1")); // Set the active tooltip controller
                          } else {
                            // Hide the tooltip if the mouse is not hovering
                            _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1")).hideTooltip();
                            if (_activeTooltipController == _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1"))) {
                              _activeTooltipController = null; // Clear the active tooltip controller
                            }
                          }
                        },
                        child: CommonToolTip(
                          key: ValueKey('tooltip_length${state.tableModelClassList[index].columnModelClass[i].columnId}1'),
                          controller: _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1")),
                          text: valueTooltipText,
                          maxWidth: 200.0,
                          child: RSVGIcon(
                              imageName: "information",
                              imagePath: "svg",
                              width: 12,
                              height: 12,
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      )
                  )
                ],
              ),
              const SizedBox(height: 9),
              RInputText(
                labelText: '',
                maxLines: 1,
                controller:TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnLength)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnLength.length)),
                isEndContainerShow: true,
                height: 40,
                width: 120,
                textColor: Theme.of(context).colorScheme.onPrimary,
                cursorColor: Theme.of(context).colorScheme.onPrimary,
                bgColor: ColorConstants.transparent,
                hintTextColor: Theme.of(context).hintColor,
                borderColor: Theme.of(context).dividerColor,
                focusColor: Theme.of(context).colorScheme.onPrimary,
                contentPadding: const EdgeInsets.only(
                    left: 4.0, top: 4.0, right: 4, bottom: 4),
                enabled: true,
                fontSize: 13,
                verticalGap: 14,
                cornerRadius: 4,
                hintTextString: "Length/Values",
                borderWidth: 0,
                fontWeight: FontWeight.w500,
                inputType: InputType.Text,
                isDropDownShow: false,
                inputTextSuffixShow: false,
                onEditingComplete: () {},
                onValued: (val) {},
                onChange: (String value) async {
                  ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnLength: value);
                  BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                },
              )

            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Default",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top:6.0,left: 7.0),
                    child: InkWell(
                      onHover: (hovered) {
                        if (hovered) {
                          // Hide the previously active tooltip
                          if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2"))) {
                            _activeTooltipController?.hideTooltip();
                          }
                          _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2")).showTooltip();
                          _activeTooltipController = _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2")); // Set the active tooltip controller
                        } else {
                          // Hide the tooltip if the mouse is not hovering
                          _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2")).hideTooltip();
                          if (_activeTooltipController == _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2"))) {
                            _activeTooltipController = null; // Clear the active tooltip controller
                          }
                        }
                      },
                      child: CommonToolTip(
                        key: ValueKey('tooltip_default${state.tableModelClassList[index].columnModelClass[i].columnId}2'),
                        controller: _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2")),
                        text: defaultTooltipText,
                        maxWidth: 200.0,
                        child: RSVGIcon(
                            imageName: "information",
                            imagePath: "svg",
                            width: 12,
                            height: 12,
                            color: Theme.of(context).colorScheme.onPrimary
                        ),
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnDefault: defaultMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(defaultMenuArray.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (defaultMenuArray[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnDefault)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  defaultMenuArray[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                  ignoring: true,
                  child: RInputText(
                    readOnly: true,
                    maxLines: 100,
                    controller: TextEditingController(
                      text: state.tableModelClassList[index??0].columnModelClass[i].columnDefault,
                    )..selection = TextSelection.fromPosition(
                      TextPosition(
                        offset: state.tableModelClassList[index??0].columnModelClass[i].columnDefault.length,
                      ),
                    ),
                    labelText: '',
                    isEndContainerShow: true,
                    height: 40,
                    width: 120,
                    textColor: Theme.of(context).colorScheme.onPrimary,
                    cursorColor: Theme.of(context).colorScheme.onPrimary,
                    bgColor: ColorConstants.transparent,
                    hintTextColor: Theme.of(context).hintColor,
                    borderColor: Theme.of(context).dividerColor,
                    focusColor: Theme.of(context).colorScheme.onPrimary,
                    contentPadding: const EdgeInsets.all(4), // Reduce padding inside input
                    enabled: true,
                    fontSize: 13,
                    verticalGap: 14,
                    cornerRadius: 4,
                    hintTextString: "",
                    borderWidth: 0,
                    fontWeight: FontWeight.w500,
                    inputType: InputType.Text,
                    isDropDownShow: false,
                    inputTextSuffixShow: false,
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(left: 14.0, right: 8.0),
                      child: InkWell(
                        onTap: () {},
                        child: RSVGIcon(
                          imageName: "arrow_down",
                          imagePath: "svg",
                          height: 16.0,
                          width: 16.0,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                    ),
                    onChange: (val) {},
                    onTab: () {},
                  ),
                ),
              ),

            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Collation",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125,height: 200),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnCollation: collationTypes[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(collationTypes.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (collationTypes[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnCollation)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  collationTypes[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child: RInputText(
                      readOnly: true,
                      maxLines: 100,
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnCollation),
                      labelText: '',
                      isEndContainerShow: true,
                      height: 40,
                      width: 120,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: false,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){},
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){},
                    )
                ),
              ),

            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Attributes",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnAttributes: attributeMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(attributeMenuArray.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (attributeMenuArray[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnAttributes)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  collationTypes[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child: RInputText(
                      readOnly: true,
                      maxLines: 100,
                      labelText: '',
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnAttributes),
                      isEndContainerShow: true,
                      height: 40,
                      width: 120,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: false,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){},
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){},
                    )
                ),
              ),
            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Null",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Padding(
                padding: const EdgeInsets.only(top:8.0),
                child: BlocBuilder<HomeBloc,HomeState>(
                    builder: (context,state) {
                      return RCheckBox(
                        value: state.tableModelClassList[index??0].columnModelClass[i].columnNull, //  aiController.text.toLowerCase() == 'true',
                        onChanged: (value) {
                          ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnNull: value);
                          BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                        },
                        width: 20,
                        height: 20,
                        border: true,
                        selectionColor: Theme.of(context).dividerColor,
                        unSelectionBorderColor: Theme.of(context).dividerColor,
                        selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                      );
                    }
                ),
              )
            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Index",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnIndex: indexMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(indexMenuArray.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (indexMenuArray[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnIndex)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  indexMenuArray[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child: RInputText(
                      readOnly: true,
                      maxLines: 100,
                      labelText: '',
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnIndex),
                      isEndContainerShow: true,
                      height: 40,
                      width: 120,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: false,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){},
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){},
                    )
                ),
              ),
            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "A_I",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Padding(
                padding: const EdgeInsets.only(top:8.0),
                child: BlocBuilder<HomeBloc,HomeState>(
                    builder: (context,state) {
                      return RCheckBox(
                        value: state.tableModelClassList[index??0].columnModelClass[i].columnAI, //  aiController.text.toLowerCase() == 'true',
                        onChanged: (value) {
                          ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnAI: value);
                          BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                        },
                        width: 20,
                        height: 20,
                        border: true,
                        selectionColor: Theme.of(context).dividerColor,
                        unSelectionBorderColor: Theme.of(context).dividerColor,
                        selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                      );
                    }
                ),
              )
            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RText(
                text: "Comment",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Theme.of(context).colorScheme.onPrimary
                ),
              ),
              const SizedBox(height: 9),
              RInputText(
                labelText: '',
                controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnComment)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnComment.length)),
                maxLines: 1,
                isEndContainerShow: true,
                height: 40,
                width: 349,
                textColor: Theme.of(context).colorScheme.onPrimary,
                cursorColor: Theme.of(context).colorScheme.onPrimary,
                bgColor: ColorConstants.transparent,
                hintTextColor: Theme.of(context).hintColor,
                borderColor: Theme.of(context).dividerColor,
                focusColor: Theme.of(context).colorScheme.onPrimary,
                contentPadding: const EdgeInsets.only(
                    left: 4.0, top: 4.0, right: 4, bottom: 4),
                enabled: true,
                fontSize: 13,
                verticalGap: 14,
                cornerRadius: 4,
                hintTextString: "Comment",
                borderWidth: 0,
                fontWeight: FontWeight.w500,
                inputType: InputType.Text,
                isDropDownShow: false,
                inputTextSuffixShow: false,
                onEditingComplete: () {},
                onValued: (val) {},
                onChange: (String value) async {
                  ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnComment: value);
                  BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                },
              )
            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Virtuality",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnVirtuality: virtualityMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(virtualityMenuArray.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (virtualityMenuArray[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnVirtuality)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  virtualityMenuArray[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child: RInputText(
                      readOnly: true,
                      maxLines: 100,
                      labelText: '',
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnVirtuality),
                      isEndContainerShow: true,
                      height: 40,
                      width: 120,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: false,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){},
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){},
                    )
                ),
              ),

            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Move Column",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnMoveType: moveColumnTypes[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(moveColumnTypes.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (moveColumnTypes[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnMoveType)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  moveColumnTypes[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child:  RInputText(
                      readOnly: true,
                      maxLines: 100,
                      labelText: '',
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnMoveType),
                      isEndContainerShow: true,
                      height: 40,
                      width: 120,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: false,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){},
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){},
                    )
                ),
              ),

            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Media Type",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnMediaType: mediaTypeMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(mediaTypeMenuArray.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (mediaTypeMenuArray[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnMediaType)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  mediaTypeMenuArray[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child:RInputText(
                      readOnly: true,
                      maxLines: 100,
                      labelText: '',
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnMediaType),
                      isEndContainerShow: true,
                      height: 40,
                      width: 120,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: false,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){},
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){},
                    )
                ),
              ),

            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Browser display transformation",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 218),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnDisplayTransformation: displayTransformationMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(displayTransformationMenuArray.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (displayTransformationMenuArray[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnDisplayTransformation)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  displayTransformationMenuArray[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child:RInputText(
                      readOnly: true,
                      maxLines: 100,
                      labelText: '',
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnDisplayTransformation),
                      isEndContainerShow: true,
                      height: 40,
                      width: 213,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: false,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){},
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){},
                    )
                ),
              ),

            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Browser display transformation options",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  Padding(
                      padding: const EdgeInsets.only(top:6.0,left: 7.0),
                      child: InkWell(
                        onHover: (hovered) {
                          if (hovered) {
                            // Hide the previously active tooltip
                            if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3"))) {
                              _activeTooltipController?.hideTooltip();
                            }
                            _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3")).showTooltip();
                            _activeTooltipController = _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3")); // Set the active tooltip controller
                          } else {
                            // Hide the tooltip if the mouse is not hovering
                            _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3")).hideTooltip();
                            if (_activeTooltipController == _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3"))) {
                              _activeTooltipController = null; // Clear the active tooltip controller
                            }
                          }
                        },
                        child: CommonToolTip(
                          key: ValueKey('tooltip_display_option${state.tableModelClassList[index].columnModelClass[i].columnId}3'),
                          controller: _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3")),
                          text: valueTooltipText,
                          maxWidth: 200.0,
                          child: RSVGIcon(
                              imageName: "information",
                              imagePath: "svg",
                              width: 12,
                              height: 12,
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      )
                  )
                ],
              ),
              const SizedBox(height: 9),
              RInputText(
                labelText: '',
                controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnDisplayTransformationOption)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnDisplayTransformationOption.length)),
                maxLines: 1,
                isEndContainerShow: true,
                height: 40,
                width: 282,
                textColor: Theme.of(context).colorScheme.onPrimary,
                cursorColor: Theme.of(context).colorScheme.onPrimary,
                bgColor: ColorConstants.transparent,
                hintTextColor: Theme.of(context).hintColor,
                borderColor: Theme.of(context).dividerColor,
                focusColor: Theme.of(context).colorScheme.onPrimary,
                contentPadding: const EdgeInsets.only(
                    left: 4.0, top: 4.0, right: 4, bottom: 4),
                enabled: true,
                fontSize: 13,
                verticalGap: 14,
                cornerRadius: 4,
                hintTextString: "",
                borderWidth: 0,
                fontWeight: FontWeight.w500,
                inputType: InputType.Text,
                isDropDownShow: false,
                inputTextSuffixShow: false,
                onEditingComplete: () {},
                onValued: (val) {},
                onChange: (String value) async {
                  ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnDisplayTransformationOption: value);
                  BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                },
              )
            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Input transformation",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              PopupMenuButton<int>(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 140),
                offset: Offset(0.0, 45),
                padding: EdgeInsets.zero, // Remove default button padding
                onSelected: (int selectedIndex) {
                  ColumnModelClass newClass = state.tableModelClassList[index??0]
                      .columnModelClass[i]
                      .copyWith(columnInputTransformation: inputTransformationMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                color: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                itemBuilder: (BuildContext context) {
                  return List.generate(inputTransformationMenuArray.length, (indexes) {
                    return PopupMenuItem<int>(
                      height: 25,
                      value: indexes,
                      padding: EdgeInsets.zero, // Remove item padding
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                (inputTransformationMenuArray[indexes] ==
                                    state.tableModelClassList[index??0].columnModelClass[i].columnInputTransformation)?
                                Container(
                                  height: 12.0,
                                  width: 12.0,
                                  child: RSVGIcon(
                                    imageName: "tick",
                                    imagePath: "svg",
                                    height: 12.0,
                                    width: 12.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                )
                                    : Container(
                                  height: 12.0,
                                  width: 12.0,
                                ),
                                SizedBox(width: 8.0,),
                                Text(
                                  inputTransformationMenuArray[indexes],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
                child: IgnorePointer(
                    ignoring: true,
                    child:RInputText(
                      readOnly: true,
                      maxLines: 100,
                      labelText: '',
                      controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnInputTransformation),
                      isEndContainerShow: true,
                      height: 40,
                      width: 135,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      hintTextColor: Theme.of(context).hintColor,
                      borderColor: Theme.of(context).dividerColor,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      contentPadding: const EdgeInsets.only(
                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                      enabled: true,
                      fontSize: 13,
                      verticalGap: 14,
                      cornerRadius: 4,
                      hintTextString: "",
                      borderWidth: 0,
                      fontWeight: FontWeight.w500,
                      inputType: InputType.Text,
                      isDropDownShow: false,
                      inputTextSuffixShow: false,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(left: 14.0, right: 8.0),
                        child: InkWell(
                          onTap:(){},
                          child: RSVGIcon(
                            imageName: "arrow_down",
                            imagePath: "svg",
                            height: 16.0,
                            width: 16.0,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      onChange: (val) {

                      },
                      onTab: (){},
                    )
                ),
              ),

            ],
          ),
          SizedBox(width: 16,),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "Input transformation options",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  Padding(
                      padding: const EdgeInsets.only(top:6.0,left: 7.0),
                      child: InkWell(
                        onHover: (hovered) {
                          if (hovered) {
                            // Hide the previously active tooltip
                            if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4"))) {
                              _activeTooltipController?.hideTooltip();
                            }
                            _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4")).showTooltip();
                            _activeTooltipController = _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4")); // Set the active tooltip controller
                          } else {
                            // Hide the tooltip if the mouse is not hovering
                            _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4")).hideTooltip();
                            if (_activeTooltipController == _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4"))) {
                              _activeTooltipController = null; // Clear the active tooltip controller
                            }
                          }
                        },
                        child: CommonToolTip(
                          key: ValueKey('tooltip_input_option${state.tableModelClassList[index].columnModelClass[i].columnId}4'),
                          controller: _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4")),
                          text: valueTooltipText,
                          maxWidth: 200.0,
                          child: RSVGIcon(
                              imageName: "information",
                              imagePath: "svg",
                              width: 12,
                              height: 12,
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      )
                  )
                ],
              ),
              const SizedBox(height: 9),
              RInputText(
                labelText: '',
                controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnInputTransformationOption)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnInputTransformationOption.length)),
                maxLines: 1,
                isEndContainerShow: true,
                height: 40,
                width: 216,
                textColor: Theme.of(context).colorScheme.onPrimary,
                cursorColor: Theme.of(context).colorScheme.onPrimary,
                bgColor: ColorConstants.transparent,
                hintTextColor: Theme.of(context).hintColor,
                borderColor: Theme.of(context).dividerColor,
                focusColor: Theme.of(context).colorScheme.onPrimary,
                contentPadding: const EdgeInsets.only(
                    left: 4.0, top: 4.0, right: 4, bottom: 4),
                enabled: true,
                fontSize: 13,
                verticalGap: 14,
                cornerRadius: 4,
                hintTextString: "",
                borderWidth: 0,
                fontWeight: FontWeight.w500,
                inputType: InputType.Text,
                isDropDownShow: false,
                inputTextSuffixShow: false,
                onEditingComplete: () {},
                onValued: (val) {},
                onChange: (String value) async {
                  ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnInputTransformationOption: value);
                  BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                },
              )
            ],
          ),
        ],
      ),
    );
  }


}


