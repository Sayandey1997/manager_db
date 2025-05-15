import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/common_screen/common_tooltip.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/new_dashboard_common_table_shimmer.dart';
import 'package:quick_diagram/home/model/column_model_class.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class NewDashboardCommonTableView extends StatefulWidget implements PreferredSizeWidget {

  const NewDashboardCommonTableView({super.key});

  @override
  State<NewDashboardCommonTableView> createState() => _NewDashboardCommonTableViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonTableViewState extends State<NewDashboardCommonTableView> {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
        ),
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            Expanded(
              child: ScrollConfiguration(
                behavior: MyCustomScrollBehavior(),
                child: ListView(
                  scrollDirection: Axis.vertical,
                  children: [
                    BlocBuilder<HomeBloc, HomeState>(
                      buildWhen: (previous, current) =>
                        previous.editStructureLoading != current.editStructureLoading ||
                        previous.editStructureModelClassList != current.editStructureModelClassList,
                      builder: (context, state) {
                        if (state.editStructureLoading == true) {
                          return NewDashboardCommonTableShimmer();
                        }
                        else if(state.editStructureModelClassList!=null && state.editStructureModelClassList.isNotEmpty){
                          return Column(
                            children: [
                              ScrollConfiguration(
                                behavior: MyCustomScrollBehavior(),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      for (int i = 0; i < state.editStructureModelClassList.length; i++) ...[
                                        RepaintBoundary(child: buildTableColumns(i,state))
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: Padding(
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
                                ),
                              )
                            ],
                          );
                        }
                        else{
                          return Container();
                        }

                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }

  Widget buildTableColumns(int i, HomeState state,) {
    return Padding(
      padding: EdgeInsets.only(left: 17.0, right: 17.0, top: 17, bottom: i ==state.editStructureModelClassList.length-1?17:2),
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
                controller: TextEditingController(text: state.editStructureModelClassList[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnName.length)),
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
                  List<ColumnModelClass> newList = [];
                  ColumnModelClass newClass = state.editStructureModelClassList[i].copyWith(columnName: value);

                  BlocProvider.of<HomeBloc>(context).add(NewDashboardSelectEditListEvent(params: newList));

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
              RPopupMenuButton(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125),
                //offset: Offset(0.0, 45),
                padding: EdgeInsets.zero,
                backgroundColor: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                  return () {
                    final newClass = state.editStructureModelClassList[i]
                        .copyWith(columnType: typeMenuArray[selectedIndex]);

                    homeBloc.add(UpdateTableColumn(newClass));
                  };
                }),
                children: List.generate(typeMenuArray.length, (indexes) {
                  final isSelected = typeMenuArray[indexes] ==
                      state.editStructureModelClassList[i].columnType;

                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                    child: ScrollConfiguration(
                      behavior: MyCustomScrollBehavior(),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              height: 12.0,
                              width: 12.0,
                              child: isSelected
                                  ? RSVGIcon(
                                imageName: "tick",
                                imagePath: "svg",
                                height: 12.0,
                                width: 12.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                                  : null,
                            ),
                            SizedBox(width: 8.0),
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
                  );
                }),
                child: IgnorePointer(
                  ignoring: true,
                  child: RInputText(
                    readOnly: true,
                    maxLines: 100,
                    controller: TextEditingController(
                      text: state.editStructureModelClassList[i].columnType,
                    ),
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
                    suffixBoxContraints: const BoxConstraints(minWidth: 20, minHeight: 30),
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(left: 14.0, right: 8.0),
                      child: InkWell(
                        onTap: () {
                          // Tap is blocked by IgnorePointer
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
                            if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}1"))) {
                              _activeTooltipController?.hideTooltip();
                            }
                            _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}1")).showTooltip();
                            _activeTooltipController = _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}1")); // Set the active tooltip controller
                          } else {
                            // Hide the tooltip if the mouse is not hovering
                            _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}1")).hideTooltip();
                            if (_activeTooltipController == _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}1"))) {
                              _activeTooltipController = null; // Clear the active tooltip controller
                            }
                          }
                        },
                        child: CommonToolTip(
                          key: ValueKey('tooltip_length${state.editStructureModelClassList[i].columnId}1'),
                          controller: _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}1")),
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
                controller:TextEditingController(text: state.editStructureModelClassList[i].columnLength)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnLength.length)),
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
                  ColumnModelClass newClass = state.editStructureModelClassList[i].copyWith(columnLength: value);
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
                          if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}2"))) {
                            _activeTooltipController?.hideTooltip();
                          }
                          _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}2")).showTooltip();
                          _activeTooltipController = _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}2")); // Set the active tooltip controller
                        } else {
                          // Hide the tooltip if the mouse is not hovering
                          _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}2")).hideTooltip();
                          if (_activeTooltipController == _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}2"))) {
                            _activeTooltipController = null; // Clear the active tooltip controller
                          }
                        }
                      },
                      child: CommonToolTip(
                        key: ValueKey('tooltip_default${state.editStructureModelClassList[i].columnId}2'),
                        controller: _getTooltipController(int.parse("${state.editStructureModelClassList[i].columnId}2")),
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
              RPopupMenuButton(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: 125),
                padding: EdgeInsets.zero,
                backgroundColor: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                onSelected: (selectedIndex) {
                  ColumnModelClass newClass = state.editStructureModelClassList[i]
                      .copyWith(columnDefault: defaultMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                children: List.generate(defaultMenuArray.length, (indexes) {
                  final isSelected = defaultMenuArray[indexes] ==
                      state.editStructureModelClassList[i].columnDefault;
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                    child: ScrollConfiguration(
                      behavior: MyCustomScrollBehavior(),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              height: 12.0,
                              width: 12.0,
                              child: isSelected
                                  ? RSVGIcon(
                                imageName: "tick",
                                imagePath: "svg",
                                height: 12.0,
                                width: 12.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                                  : null,
                            ),
                            SizedBox(width: 8.0),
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
                  );
                }),
                onTap: List.generate(defaultMenuArray.length, (indexes) {
                  return () {
                    ColumnModelClass newClass = state.editStructureModelClassList[i]
                        .copyWith(columnDefault: defaultMenuArray[indexes]);
                    homeBloc.add(UpdateTableColumn(newClass));
                  };
                }),
                child: IgnorePointer(
                  ignoring: true,
                  child: RInputText(
                    readOnly: true,
                    maxLines: 100,
                    controller: TextEditingController(
                      text: state.editStructureModelClassList[i]
                          .columnDefault,
                    )..selection = TextSelection.fromPosition(
                      TextPosition(
                        offset: state.editStructureModelClassList[i].columnDefault.length,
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
                    contentPadding: const EdgeInsets.all(4),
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
              RPopupMenuButton(
                tooltip: "",
                constraints: const BoxConstraints.tightFor(width: 125,),
                padding: EdgeInsets.zero,
                backgroundColor: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                onSelected: (selectedIndex) {
                  ColumnModelClass newClass = state.editStructureModelClassList[i]
                      .copyWith(columnCollation: collationTypes[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                children: List.generate(collationTypes.length, (indexes) {
                  final isSelected = collationTypes[indexes] ==
                      state.editStructureModelClassList[i].columnCollation;
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                    child: ScrollConfiguration(
                      behavior: MyCustomScrollBehavior(),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              height: 12.0,
                              width: 12.0,
                              child: isSelected
                                  ? RSVGIcon(
                                imageName: "tick",
                                imagePath: "svg",
                                height: 12.0,
                                width: 12.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                                  : null,
                            ),
                            const SizedBox(width: 8.0),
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
                  );
                }),
                onTap: List.generate(collationTypes.length, (indexes) {
                  return () {
                    ColumnModelClass newClass = state.editStructureModelClassList[i]
                        .copyWith(columnCollation: collationTypes[indexes]);
                    homeBloc.add(UpdateTableColumn(newClass));
                  };
                }),
                child: IgnorePointer(
                  ignoring: true,
                  child: RInputText(
                    readOnly: true,
                    maxLines: 100,
                    controller: TextEditingController(
                      text: state.editStructureModelClassList[i].columnCollation,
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
                    contentPadding: const EdgeInsets.only(left: 4.0, top: 4.0, right: 4.0, bottom: 4.0),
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
                      padding: const EdgeInsets.only(left: 14.0, right: 8.0),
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
                    text: "Attributes",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              RPopupMenuButton(
                tooltip: "",
                constraints: const BoxConstraints.tightFor(width: 125),
                padding: EdgeInsets.zero,
                backgroundColor: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                onSelected: (selectedIndex) {
                  ColumnModelClass newClass = state.editStructureModelClassList[i]
                      .copyWith(columnAttributes: attributeMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                children: List.generate(attributeMenuArray.length, (indexes) {
                  final isSelected = attributeMenuArray[indexes] ==
                      state.editStructureModelClassList[i].columnAttributes;
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                    child: ScrollConfiguration(
                      behavior: MyCustomScrollBehavior(),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              height: 12.0,
                              width: 12.0,
                              child: isSelected
                                  ? RSVGIcon(
                                imageName: "tick",
                                imagePath: "svg",
                                height: 12.0,
                                width: 12.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                                  : null,
                            ),
                            const SizedBox(width: 8.0),
                            Text(
                              attributeMenuArray[indexes],
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                onTap: List.generate(attributeMenuArray.length, (indexes) {
                  return () {
                    ColumnModelClass newClass = state.editStructureModelClassList[i]
                        .copyWith(columnAttributes: attributeMenuArray[indexes]);
                    homeBloc.add(UpdateTableColumn(newClass));
                  };
                }),
                child: IgnorePointer(
                  ignoring: true,
                  child: RInputText(
                    readOnly: true,
                    maxLines: 100,
                    controller: TextEditingController(
                      text: state.editStructureModelClassList[i].columnAttributes,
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
                    contentPadding: const EdgeInsets.only(left: 4.0, top: 4.0, right: 4, bottom: 4),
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
                      padding: const EdgeInsets.only(left: 14.0, right: 8.0),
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
                        value: state.editStructureModelClassList[i].columnNull, //  aiController.text.toLowerCase() == 'true',
                        onChanged: (value) {
                          ColumnModelClass newClass = state.editStructureModelClassList[i].copyWith(columnNull: value);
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
                        value: state.editStructureModelClassList[i].columnAI, //  aiController.text.toLowerCase() == 'true',
                        onChanged: (value) {
                          ColumnModelClass newClass = state.editStructureModelClassList[i].copyWith(columnAI: value);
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
                controller: TextEditingController(text: state.editStructureModelClassList[i].columnComment)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnComment.length)),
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
                  ColumnModelClass newClass = state.editStructureModelClassList[i].copyWith(columnComment: value);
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
              RPopupMenuButton(
                tooltip: "",
                constraints: const BoxConstraints.tightFor(width: 125),
                padding: EdgeInsets.zero,
                backgroundColor: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                onSelected: (selectedIndex) {
                  ColumnModelClass newClass = state.editStructureModelClassList[i]
                      .copyWith(columnVirtuality: virtualityMenuArray[selectedIndex]);
                  homeBloc.add(UpdateTableColumn(newClass));
                },
                children: List.generate(virtualityMenuArray.length, (indexes) {
                  final isSelected = virtualityMenuArray[indexes] ==
                      state.editStructureModelClassList[i].columnVirtuality;
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                    child: ScrollConfiguration(
                      behavior: MyCustomScrollBehavior(),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              height: 12.0,
                              width: 12.0,
                              child: isSelected
                                  ? RSVGIcon(
                                imageName: "tick",
                                imagePath: "svg",
                                height: 12.0,
                                width: 12.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                                  : null,
                            ),
                            const SizedBox(width: 8.0),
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
                  );
                }),
                onTap: List.generate(virtualityMenuArray.length, (indexes) {
                  return () {
                    ColumnModelClass newClass = state.editStructureModelClassList[i]
                        .copyWith(columnVirtuality: virtualityMenuArray[indexes]);
                    homeBloc.add(UpdateTableColumn(newClass));
                  };
                }),
                child: IgnorePointer(
                  ignoring: true,
                  child: RInputText(
                    readOnly: true,
                    maxLines: 100,
                    controller: TextEditingController(
                      text: state.editStructureModelClassList[i].columnVirtuality,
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
                    contentPadding: const EdgeInsets.only(left: 4.0, top: 4.0, right: 4, bottom: 4),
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
                      padding: const EdgeInsets.only(left: 14.0, right: 8.0),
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
        ],
      ),
    );
  }


}


