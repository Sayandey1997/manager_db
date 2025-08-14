import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/Common/common_all/common_tooltip.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/new_dashboard_common_table_shimmer.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/new_dashboard_structure_view.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/structure_preview_sql.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class NewDashboardCommonTableView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(String)? onSaveTap;
  const NewDashboardCommonTableView({super.key, this.onSaveTap});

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
  final Map<String, JustTheController> _tooltipControllers = {};
  JustTheController? _activeTooltipController;

  // Method to get or create a tooltip controller for a given index
  JustTheController _getTooltipController(String index) {
    return _tooltipControllers.putIfAbsent(index, () => JustTheController());
  }

  var typeTooltipText = "selection type";
  String defaultTooltipText="For default values, please enter just a single value, without backslash escaping or quotes, using this format: a";
  String valueTooltipText = '''Please enter the values for transformation options using this format: 'a', 100, b, 'c'...
  If you ever need to put a backslash ("\\") or a single quote ("'") amongst those values, precede it with a backslash (for example '\\xyz' or 'a\\'b').''';
  Map<String, List<String>> groupedTypeMenu = {};
  List<Map<String, dynamic>> flattenedTypeMenuArray = [];
  Map<String, List<String>> defaultMenu = {};
  List<Map<String, dynamic>> flattenedDefaultMenuArray = [];
  Map<String, List<String>> groupedCollationMenu = {};
  List<Map<String, dynamic>> flattenedCollationMenuArray = [];
  Map<String, List<String>> groupedAttributeMenu = {};
  List<Map<String, dynamic>> flattenedAttributeMenuArray = [];
  Map<String, List<String>> groupedIndexMenu = {};
  List<Map<String, dynamic>> flattenedIndexMenuArray = [];
  Map<String, List<String>> groupedVirtualityMenu = {};
  List<Map<String, dynamic>> flattenedVirtualityMenuArray = [];

  List<ValueNotifier<bool>> _columnNameErrorShowList = [];
  bool _isErrorListInitialized = false;
  final _formKey = GlobalKey<FormState>();

  List<TextEditingController> columnNameControllers = [];
  List<TextEditingController> columnLengthValueControllers = [];
  List<TextEditingController> columnDefaultValueControllers = [];
  List<TextEditingController> columnCommentControllers = [];
  List<TextEditingController> columnVirtualityExpressionControllers = [];
  ScrollController columnHorizontalScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
  }

  @override
  void dispose() {
    super.dispose();
    columnInsertionController.text="";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: AppThemes.canvasBg,
        ),
        height: double.infinity,
        width: double.infinity,
        child: BlocBuilder<HomeBloc, HomeState>(
            buildWhen: (previous, current) =>
            previous.editStructureLoading != current.editStructureLoading ||
                previous.editStructureModelClassList != current.editStructureModelClassList ||
                previous.createTableDropdownList != current.createTableDropdownList,
            builder: (context, state) {
              if (state.editStructureLoading == true) {
                return NewDashboardCommonTableShimmer();
              }
              else if(state.editStructureModelClassList!=null && state.editStructureModelClassList.isNotEmpty){
                columnNameControllers = [];
                columnLengthValueControllers = [];
                columnDefaultValueControllers = [];
                columnCommentControllers = [];
                columnVirtualityExpressionControllers = [];
                _initializeErrorList(state.editStructureModelClassList.length);
                /*if (_columnNameErrorShowList.length != state.editStructureModelClassList.length) {
                  _isErrorListInitialized = false;
                }
                if (!_isErrorListInitialized) {
                  _initializeErrorList(state.editStructureModelClassList.length);
                  _isErrorListInitialized = true;
                }*/
                if(state.createTableDropdownList!=null){
                  groupedTypeMenu = {};
                  flattenedTypeMenuArray = [];
                  defaultMenu = {};
                  flattenedDefaultMenuArray = [];
                  groupedCollationMenu = {};
                  flattenedCollationMenuArray = [];
                  groupedAttributeMenu = {};
                  flattenedAttributeMenuArray = [];
                  groupedIndexMenu = {};
                  flattenedIndexMenuArray = [];
                  groupedVirtualityMenu = {};
                  flattenedVirtualityMenuArray = [];
                  for(int index=0; index<state.createTableDropdownList!.length; index++){
                    var type=state.createTableDropdownList![index].option;
                    var value= state.createTableDropdownList![index].value;
                    if (type == "Type") {
                      if (value != null && value.common != null && value.common!.isNotEmpty) {
                        groupedTypeMenu[""] = value.common!;
                      }

                      if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                        for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                          final group = value.groups![groupIndex];
                          final groupLabel = group.label ?? "";
                          final types = group.value ?? [];
                          if (groupLabel.isNotEmpty && types.isNotEmpty) {
                            groupedTypeMenu[groupLabel] = types;
                          }
                        }
                      }
                      // Flatten into array
                      groupedTypeMenu.forEach((group, types) {
                        if (group.isNotEmpty) {
                          flattenedTypeMenuArray.add({'label': group, 'isGroup': true});
                        }

                        for (var type in types) {
                          flattenedTypeMenuArray.add({'label': type, 'isGroup': false});
                        }
                      });
                    }
                    else if(type=="Default"){
                      if (value != null && value.common != null && value.common!.isNotEmpty) {
                        defaultMenu[""] = value.common!;
                      }

                      if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                        for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                          final group = value.groups![groupIndex];
                          final groupLabel = group.label ?? "";
                          final types = group.value ?? [];
                          if (groupLabel.isNotEmpty && types.isNotEmpty) {
                            defaultMenu[groupLabel] = types;
                          }
                        }
                      }

                      // Flatten into array
                      defaultMenu.forEach((group, types) {
                        if (group.isNotEmpty) {
                          flattenedDefaultMenuArray.add({'label': group, 'isGroup': true});
                        }

                        for (var type in types) {
                          flattenedDefaultMenuArray.add({'label': type, 'isGroup': false});
                        }
                      });
                    }
                    else if(type=="Collation"){
                      if (value != null && value.common != null && value.common!.isNotEmpty) {
                        groupedCollationMenu[""] = value.common!;
                      }
                      if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                        for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                          final group = value.groups![groupIndex];
                          final groupLabel = group.label ?? "";
                          final types = group.value ?? [];
                          if (groupLabel.isNotEmpty && types.isNotEmpty) {
                            groupedCollationMenu[groupLabel] = types;
                          }
                        }
                      }
                      // Flatten into array
                      groupedCollationMenu.forEach((group, types) {
                        if (group.isNotEmpty) {
                          flattenedCollationMenuArray.add({'label': group, 'isGroup': true});
                        }

                        for (var type in types) {
                          flattenedCollationMenuArray.add({'label': type, 'isGroup': false});
                        }
                      });
                    }
                    else if(type=="Attributes"){
                      if (value != null && value.common != null && value.common!.isNotEmpty) {
                        groupedAttributeMenu[""] = value.common!;
                      }

                      if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                        for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                          final group = value.groups![groupIndex];
                          final groupLabel = group.label ?? "";
                          final types = group.value ?? [];
                          if (groupLabel.isNotEmpty && types.isNotEmpty) {
                            groupedAttributeMenu[groupLabel] = types;
                          }
                        }
                      }
                      // Flatten into array
                      groupedAttributeMenu.forEach((group, types) {
                        if (group.isNotEmpty) {
                          flattenedAttributeMenuArray.add({'label': group, 'isGroup': true});
                        }

                        for (var type in types) {
                          flattenedAttributeMenuArray.add({'label': type, 'isGroup': false});
                        }
                      });
                    }
                    else if(type=="Index"){
                      if (value != null && value.common != null && value.common!.isNotEmpty) {
                        groupedIndexMenu[""] = value.common!;
                      }

                      if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                        for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                          final group = value.groups![groupIndex];
                          final groupLabel = group.label ?? "";
                          final types = group.value ?? [];
                          if (groupLabel.isNotEmpty && types.isNotEmpty) {
                            groupedIndexMenu[groupLabel] = types;
                          }
                        }
                      }
                      // Flatten into array
                      groupedIndexMenu.forEach((group, types) {
                        if (group.isNotEmpty) {
                          flattenedIndexMenuArray.add({'label': group, 'isGroup': true});
                        }

                        for (var type in types) {
                          flattenedIndexMenuArray.add({'label': type, 'isGroup': false});
                        }
                      });
                    }
                    else if(type=="Virtuality"){
                      if (value != null && value.common != null && value.common!.isNotEmpty) {
                        groupedVirtualityMenu[""] = value.common!;
                      }

                      if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                        for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                          final group = value.groups![groupIndex];
                          final groupLabel = group.label ?? "";
                          final types = group.value ?? [];
                          if (groupLabel.isNotEmpty && types.isNotEmpty) {
                            groupedVirtualityMenu[groupLabel] = types;
                          }
                        }
                      }
                      // Flatten into array
                      groupedVirtualityMenu.forEach((group, types) {
                        if (group.isNotEmpty) {
                          flattenedVirtualityMenuArray.add({'label': group, 'isGroup': true});
                        }

                        for (var type in types) {
                          flattenedVirtualityMenuArray.add({'label': type, 'isGroup': false});
                        }
                      });
                    }
                  }
                }

                var columnLength=state.editStructureModelClassList.length;
                for (int i = 0; i < columnLength; i++) {
                  columnNameControllers.add(TextEditingController(text:state.editStructureModelClassList[i].columnName));
                  columnLengthValueControllers.add(TextEditingController(text:state.editStructureModelClassList[i].columnLength));
                  columnDefaultValueControllers.add(TextEditingController(text:state.editStructureModelClassList[i].columnDefaultValue));
                  columnCommentControllers.add(TextEditingController(text:state.editStructureModelClassList[i].columnComment));
                  columnVirtualityExpressionControllers.add(TextEditingController(text:state.editStructureModelClassList[i].columnVirtualityValue));
                }


                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        SizedBox(height:17),
                        ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: Scrollbar(
                            controller: columnHorizontalScrollController,
                            interactive: true,
                            child: SingleChildScrollView(
                              controller: columnHorizontalScrollController,
                              scrollDirection: Axis.horizontal,
                              child: SizedBox(
                                width: 1555,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: state.editStructureModelClassList.length,
                                  itemBuilder: (context, i) {
                                    return RepaintBoundary(
                                      child: buildTableColumns(i, state),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,top:3,bottom:20.0),
                            child:  SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  BlocListener<HomeBloc, HomeState>(
                                    listenWhen: (previous, current) => previous.isStructurePreviewErrorMap[Constants.tableId] != current.isStructurePreviewErrorMap[Constants.tableId],
                                    listener: (context, state) {
                                      final isError = state.isStructurePreviewErrorMap[Constants.tableId] ?? false;
                                      print("isError::${isError}");
                                      if (isError==false) {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return StructurePreviewSql();
                                          },
                                        );
                                      }
                                    },
                                    child: BlocBuilder<HomeBloc, HomeState>(
                                        buildWhen: (previous, current) => previous.isStructurePreviewLoadingMap[Constants.tableId] != current.isStructurePreviewLoadingMap[Constants.tableId],
                                        builder: (context, state) {
                                          final isLoading = state.isStructurePreviewLoadingMap[Constants.tableId] ?? false;
                                          return HoverBuilder(
                                              builder: (isHovered) {
                                              return RContainerButton(
                                                isLoading: isLoading,
                                                loadingWidget: const SizedBox(
                                                  height: 20,
                                                  width: 20,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                    valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                                  ),
                                                ),
                                                innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                text: "Preview SQL",
                                                height: 30,
                                                width: 112,
                                                decoration: BoxDecoration(
                                                  color: ColorConstants.transparent,
                                                  border: Border.all(
                                                    color: isHovered? AppThemes.color9 : AppThemes.color8,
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
                                                    color: AppThemes.color8,
                                                    height: 15,
                                                    width: 15,
                                                  ),
                                                ),
                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: isHovered? AppThemes.color9:AppThemes.color8,
                                                ),
                                                onPressed: () {
                                                  if(_formKey.currentState!.validate()){
                                                    final columns = state.editStructureModelClassList;
                                                    for (int i = 0; i < columns.length; i++) {
                                                      _columnNameErrorShowList[i].value = false;
                                                    }


                                                    if(columnModificationType=="structureEdit"){
                                                      if(!isLoading){
                                                        final columns = state.editStructureModelClassList;
                                                        final List<Map<String, dynamic>> changeColumns = [];
                                                        for (int i = 0; i < columns.length; i++) {

                                                          changeColumns.add({
                                                            "action": "change",
                                                            "name": columns[i].columnOldName,
                                                            "new_name": columnNameControllers[i].text,//columns[i].columnName,
                                                            "type": columns[i].columnType.isEmpty ? "INT" : columns[i].columnType, // adjust based on your model
                                                            "length": columnLengthValueControllers[i].text,//columns[i].columnLength,
                                                            "default": columns[i].columnDefault,
                                                            "default_value": columns[i].columnDefault.toLowerCase() == "as defined:"||
                                                                columns[i].columnDefault.toLowerCase() == "as defined"
                                                                ?columnDefaultValueControllers[i].text ?? "":"",
                                                            //"default_value": columns[i].columnDefaultValue ?? "",
                                                            "collation": columns[i].columnCollation ?? "",
                                                            "attributes": columns[i].columnAttributes ?? "",
                                                            "null": columns[i].columnNull ?? false,
                                                            "a_i": columns[i].columnAI ?? false,
                                                            "comments": columnCommentControllers[i].text,//columns[i].columnComment ?? "",
                                                            "virtuality": columns[i].columnVirtuality,
                                                            "expression": columnVirtualityExpressionControllers[i].text,//columns[i].columnVirtualityValue,
                                                            "move_column": {
                                                              "position": "",
                                                              "column": ""
                                                            }
                                                          });
                                                        }


                                                        homeBloc.add(StructurePreviewSQLEvent(params: {
                                                          "inputData": {
                                                            "db_name": Constants.dbName,
                                                            "table_name": Constants.tableName,
                                                            "table_id": Constants.tableId,
                                                            "modification_type": "change",
                                                            "action_type":"query",
                                                            "change_columns": changeColumns
                                                          }
                                                        }));
                                                      }
                                                    }
                                                    else{
                                                      print("_columnInsertionController::${columnInsertionController.text}");
                                                      String text = columnInsertionController.text.toLowerCase();

                                                      if (text.contains("after")) {
                                                        List<String> parts = text.split(" ");

                                                        if (parts.length >= 2) {
                                                          print("First part: ${parts[0]}"); // "after"
                                                          print("Second part: ${parts[1]}"); // "name"
                                                        }
                                                      }else if (text.contains("beginning")) {

                                                      }else{

                                                      }





                                                      final columns = state.editStructureModelClassList;
                                                      for (int i = 0; i < columns.length; i++) {
                                                        _columnNameErrorShowList[i].value = false;
                                                      }
                                                      if(!isLoading){
                                                        final columns = state.editStructureModelClassList;
                                                        final List<Map<String, dynamic>> changeColumns = [];

                                                        var position="";
                                                        var column="";
                                                        String text = columnInsertionController.text.toLowerCase();
                                                        if (text.contains("after")) {
                                                          List<String> parts = text.split(" ");

                                                          if (parts.length >= 2) {
                                                            position=parts[0];
                                                            column=parts[1];
                                                            print("First part: ${parts[0]}"); // "after"
                                                            print("Second part: ${parts[1]}"); // "name"
                                                          }
                                                        }else if (text.contains("beginning")) {
                                                          position="first";
                                                          column="";
                                                        }else{
                                                          position="";
                                                          column="";
                                                        }
                                                        for (int i = 0; i < columns.length; i++) {

                                                          changeColumns.add({
                                                            "action": "add",
                                                            "name": columnNameControllers[i].text,//columns[i].columnName,
                                                            "new_name": columnNameControllers[i].text,//columns[i].columnName,
                                                            "type": columns[i].columnType.isEmpty ? "INT" : columns[i].columnType, // adjust based on your model
                                                            "length": columnLengthValueControllers[i].text,//columns[i].columnLength,
                                                            "default": columns[i].columnDefault,
                                                            "default_value": columns[i].columnDefault.toLowerCase() == "as defined:"||
                                                                columns[i].columnDefault.toLowerCase() == "as defined"
                                                                ?columnDefaultValueControllers[i].text ?? "":"",
                                                            //"default_value": columns[i].columnDefaultValue ?? "",
                                                            "collation": columns[i].columnCollation ?? "",
                                                            "attributes": columns[i].columnAttributes ?? "",
                                                            "null": columns[i].columnNull ?? false,
                                                            "a_i": columns[i].columnAI ?? false,
                                                            "comments": columnCommentControllers[i].text,//columns[i].columnComment ?? "",
                                                            "virtuality": columns[i].columnVirtuality,
                                                            "expression": columnVirtualityExpressionControllers[i].text,//columns[i].columnVirtualityValue,
                                                            "move_column": {
                                                              "position": position,
                                                              "column": column
                                                            }
                                                          });
                                                        }
                                                        print("changeColumns::$changeColumns");

                                                        homeBloc.add(StructurePreviewSQLEvent(params: {
                                                          "inputData": {
                                                            "db_name": Constants.dbName,
                                                            "table_name": Constants.tableName,
                                                            "table_id": Constants.tableId,
                                                            "modification_type": "change",
                                                            "action_type":"query",
                                                            "change_columns": changeColumns
                                                          }
                                                        }));
                                                      }
                                                    }




                                                  }else{
                                                    //for validation error message set
                                                    final columns = state.editStructureModelClassList;
                                                    for (int i = 0; i < columns.length; i++) {
                                                      final columnName = columnNameControllers[i].text ?? '';
                                                      if(columnName.isEmpty){
                                                        print("columnName1::${columnName}");
                                                        _columnNameErrorShowList[i].value = true;
                                                      }else{
                                                        print("columnName2::${columnName}");
                                                        _columnNameErrorShowList[i].value = false;
                                                      }

                                                    }
                                                  }
                                                },
                                              );
                                            }
                                          );
                                        }
                                    ),
                                  ),
                                  SizedBox(width: 5,),
                                  BlocListener<HomeBloc, HomeState>(
                                    listenWhen: (previous, current) => previous.isStructureEditErrorMap[Constants.tableId] != current.isStructureEditErrorMap[Constants.tableId],
                                    listener: (context, state) {
                                      final isError = state.isStructureEditErrorMap[Constants.tableId] ?? false;
                                      print("isError::${isError}");
                                      if (isError==false) {
                                        columnInsertionController.text="";
                                        widget.onSaveTap!("onStructureSave");
                                      }
                                    },
                                    child: BlocBuilder<HomeBloc, HomeState>(
                                        builder: (context, state) {
                                          final isLoading = state.isStructureLoadingMap[Constants.tableId] ?? false;
                                          final isError = state.isStructureEditErrorMap[Constants.tableId] ?? false;
                                          return HoverBuilder(
                                            builder: (isHovered) {
                                              return RContainerButton(
                                                isLoading: isLoading,
                                                loadingWidget: const SizedBox(
                                                  height: 20,
                                                  width: 20,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                    valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                                  ),
                                                ),
                                                innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                text: "Save",
                                                height: 30,
                                                width: 68,
                                                bgColor:  isHovered ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                                                borderRadius: 4.0,
                                                isIconSvg: false,
                                                svgIconLeft: Padding(
                                                  padding: const EdgeInsets.only(left:5.0),
                                                  child: RSVGIcon(
                                                    imageName: "contact_plus",
                                                    imagePath: "svg",
                                                    color: AppThemes.fixColor3,
                                                    height: 15,
                                                    width: 15,
                                                  ),
                                                ),
                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: AppThemes.fixColor1,
                                                ),
                                                onPressed: () {
                                                  if(_formKey.currentState!.validate()){
                                                    final columns = state.editStructureModelClassList;
                                                    for (int i = 0; i < columns.length; i++) {
                                                      _columnNameErrorShowList[i].value = false;
                                                    }


                                                    if(columnModificationType=="structureEdit"){
                                                      if(!isLoading){
                                                        final columns = state.editStructureModelClassList;
                                                        final List<Map<String, dynamic>> changeColumns = [];
                                                        for (int i = 0; i < columns.length; i++) {
                                                          changeColumns.add({
                                                            "action": "change",
                                                            "name": columns[i].columnOldName,
                                                            "new_name": columnNameControllers[i].text,//columns[i].columnName,
                                                            "type": columns[i].columnType.isEmpty ? "INT" : columns[i].columnType, // adjust based on your model
                                                            "length": columnLengthValueControllers[i].text,//columns[i].columnLength,
                                                            "default": columns[i].columnDefault,
                                                            "default_value": columns[i].columnDefault.toLowerCase() == "as defined:"||
                                                                columns[i].columnDefault.toLowerCase() == "as defined"
                                                                ?columnDefaultValueControllers[i].text ?? "":"",
                                                            //"default_value": columns[i].columnDefault.toLowerCase() == "as defined:"?columns[i].columnDefaultValue ?? "":"",
                                                            "collation": columns[i].columnCollation=="null"?"":columns[i].columnCollation,
                                                            "attributes": columns[i].columnAttributes ?? "",
                                                            "null": columns[i].columnNull ?? false,
                                                            "a_i": columns[i].columnAI ?? false,
                                                            "comments": columnCommentControllers[i].text,//columns[i].columnComment ?? "",
                                                            "virtuality": columns[i].columnVirtuality,
                                                            "expression": columnVirtualityExpressionControllers[i].text,//columns[i].columnVirtualityValue,
                                                            "move_column": {
                                                              "position": "",
                                                              "column": ""
                                                            }
                                                          });
                                                        }


                                                        homeBloc.add(StructureColumnEditEvent(params: {
                                                          "inputData": {
                                                            "db_name": Constants.dbName,
                                                            "table_name": Constants.tableName,
                                                            "table_id": Constants.tableId,
                                                            "modification_type": "change",
                                                            "action_type":"execute",
                                                            "change_columns": changeColumns
                                                          }
                                                        }));
                                                      }
                                                    }
                                                    else{
                                                      print("_columnInsertionController::${columnInsertionController.text}");
                                                      String text = columnInsertionController.text.toLowerCase();

                                                      if (text.contains("after")) {
                                                        List<String> parts = text.split(" ");

                                                        if (parts.length >= 2) {
                                                          print("First part: ${parts[0]}"); // "after"
                                                          print("Second part: ${parts[1]}"); // "name"
                                                        }
                                                      }else if (text.contains("beginning")) {

                                                      }else{

                                                      }





                                                      final columns = state.editStructureModelClassList;
                                                      for (int i = 0; i < columns.length; i++) {
                                                        _columnNameErrorShowList[i].value = false;
                                                      }
                                                      if(!isLoading){
                                                        final columns = state.editStructureModelClassList;
                                                        final List<Map<String, dynamic>> changeColumns = [];

                                                        var position="";
                                                        var column="";
                                                        String text = columnInsertionController.text.toLowerCase();
                                                        if (text.contains("after")) {
                                                          List<String> parts = text.split(" ");

                                                          if (parts.length >= 2) {
                                                            position=parts[0];
                                                            column=parts[1];
                                                            print("First part: ${parts[0]}"); // "after"
                                                            print("Second part: ${parts[1]}"); // "name"
                                                          }
                                                        }else if (text.contains("beginning")) {
                                                          position="first";
                                                          column="";
                                                        }else{
                                                          position="";
                                                          column="";
                                                        }
                                                        for (int i = 0; i < columns.length; i++) {

                                                          changeColumns.add({
                                                            "action": "add",
                                                            "name": columnNameControllers[i].text,//columns[i].columnName,
                                                            "new_name": columnNameControllers[i].text,//columns[i].columnName,
                                                            "type": columns[i].columnType.isEmpty ? "INT" : columns[i].columnType, // adjust based on your model
                                                            "length": columnLengthValueControllers[i].text,//columns[i].columnLength,
                                                            "default": columns[i].columnDefault,
                                                            "default_value": columns[i].columnDefault.toLowerCase() == "as defined:"||
                                                                columns[i].columnDefault.toLowerCase() == "as defined"
                                                                ?columnDefaultValueControllers[i].text ?? "":"",
                                                            //"default_value": columns[i].columnDefaultValue ?? "",
                                                            "collation": columns[i].columnCollation ?? "",
                                                            "attributes": columns[i].columnAttributes ?? "",
                                                            "null": columns[i].columnNull ?? false,
                                                            "a_i": columns[i].columnAI ?? false,
                                                            "comments": columnCommentControllers[i].text,//columns[i].columnComment ?? "",
                                                            "virtuality": columns[i].columnVirtuality,
                                                            "expression": columnVirtualityExpressionControllers[i].text,//columns[i].columnVirtualityValue,
                                                            "move_column": {
                                                              "position": position,
                                                              "column": column
                                                            }
                                                          });
                                                        }
                                                        print("changeColumns::$changeColumns");

                                                        homeBloc.add(StructureColumnEditEvent(params: {
                                                          "inputData": {
                                                            "db_name": Constants.dbName,
                                                            "table_name": Constants.tableName,
                                                            "table_id": Constants.tableId,
                                                            "modification_type": "change",
                                                            "action_type":"execute",
                                                            "change_columns": changeColumns
                                                          }
                                                        }));
                                                      }
                                                    }




                                                  }
                                                  else{

                                                    //for validation error message set
                                                    final columns = state.editStructureModelClassList;
                                                    for (int i = 0; i < columns.length; i++) {
                                                      final columnName = columnNameControllers[i].text?? '';
                                                      if(columnName.isEmpty){
                                                        print("columnName1::${columnName}");
                                                        _columnNameErrorShowList[i].value = true;
                                                      }else{
                                                        print("columnName2::${columnName}");
                                                        _columnNameErrorShowList[i].value = false;
                                                      }

                                                    }
                                                  }
                                                },
                                              );
                                            }
                                          );
                                        }
                                    ),
                                  ),
                                  SizedBox(width: 12,),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }
              else{
                return Container();
              }

            }),
      ),
    );

  }
  void _initializeErrorList(int length) {
    print("length::${length}");
    _columnNameErrorShowList = List.generate(length, (_) => ValueNotifier<bool>(false));
  }
  Widget buildTableColumns(int i, HomeState state,) {
    return ValueListenableBuilder<bool>(
        valueListenable: _columnNameErrorShowList[i],
        builder: (context, isErrorShown, child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 0.0, right: 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 12,),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RText(
                        text: "Name",
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppThemes.color9
                        ),
                      ),
                      const SizedBox(height: 9),
                      ValueListenableBuilder<bool>(
                          valueListenable: _columnNameErrorShowList[i],
                          builder: (context, isErrorShown, child) {
                            return HoverBuilder(
                                builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: columnNameControllers[i],
                                  //controller: TextEditingController(text: state.editStructureModelClassList[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isErrorShown?45:25,
                                  width: 120,
                                  contentPadding: const EdgeInsets.only(
                                      left: 10.0,
                                      top: 4.0,
                                      right: 10,
                                      bottom: 4),
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "Name",
                                  errorMessage: "Enter Column Name",
                                  isValidationRequired: true,
                                  borderWidth: 1,

                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isErrorShown? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,

                                  fontWeight: FontWeight.w500,
                                  inputType: InputType.Text,
                                  isDropDownShow: false,
                                  inputTextSuffixShow: false,
                                  onEditingComplete: () {},
                                  onValued: (val) {},
                                  onChange: (String value) async {
                                    /*final oldClassList = state.editStructureModelClassList;
                                    if (oldClassList[i].columnName != value){
                                      final updatedClass = oldClassList[i].copyWith(columnName: value);
                                      final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                      BlocProvider.of<HomeBloc>(context).add(
                                        NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                      );
                                    }*/
                                  },
                                );
                              }
                            );
                          }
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
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 9),
                      RPopupMenuButton(
                        tooltip: "",
                        elevation: 4,
                        shadowColor: AppThemes.color5,
                        constraints: BoxConstraints.tightFor(width: 125,height: bottomPanelHeight.value-50),
                        //offset: Offset(0.0, 45),
                        padding: EdgeInsets.zero,
                        backgroundColor:AppThemes.canvasBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: BorderSide(
                            color: AppThemes.color4, width: 0.8,
                          ),
                        ),
                        onTap: List.generate(flattenedTypeMenuArray.length, (selectedIndex) {
                          final item = flattenedTypeMenuArray[selectedIndex];
                          if (item['isGroup'] == true || item['isDivider'] == true) {
                            return () {}; // No-op for group/divider
                          }

                          return () {
                            final oldClassList = state.editStructureModelClassList;
                            if (oldClassList[i].columnType != item['label']){
                              final updatedClass = oldClassList[i].copyWith(columnType: item['label']);
                              final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                              BlocProvider.of<HomeBloc>(context).add(
                                NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                              );
                            }

                          };
                        }),
                        children: List.generate(flattenedTypeMenuArray.length, (idx) {
                          final item = flattenedTypeMenuArray[idx];

                          if (item['isDivider'] == true) {
                            return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                          }

                          if (item['isGroup'] == true) {
                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  item['label'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 10,
                                    color: AppThemes.color9,
                                  ),
                                ),
                              ),
                            );
                          }

                          final isSelected = item['label'] == state.editStructureModelClassList[i].columnType;
                          return Container(
                            width: double.infinity,
                            color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    Text(
                                      item['label'],
                                      style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: AppThemes.color9
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        child: HoverBuilder(
                          builder: (isHovered) {
                            return IgnorePointer(
                              ignoring: true,
                              child: RInputText(
                                readOnly: true,
                                maxLines: 1,
                                controller: TextEditingController(
                                  text: state.editStructureModelClassList[i].columnType.isEmpty?"INT":state.editStructureModelClassList[i].columnType,
                                ),
                                labelText: '',
                                isEndContainerShow: true,
                                height: 25,
                                width: 120,
                                contentPadding: const EdgeInsets.only(
                                    left: 10.0, top: 4.0, right: 0, bottom: 4),
                                enabled: true,
                                cursorColor: AppThemes.color9,
                                textColor: AppThemes.color9,
                                bgColor: ColorConstants.transparent,
                                isSetting: true,
                                textFieldDecorationFilled: true,
                                hintTextColor: AppThemes.color8,
                                borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                borderType: BorderType.Default,
                                fontSize: 12,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "Type",
                                borderWidth: 1,
                                fontWeight: FontWeight.w500,
                                inputType: InputType.Text,
                                isDropDownShow: true,
                                isValidationRequired: false,
                                inputTextSuffixShow: false,
                                suffixBoxContraints: const BoxConstraints(minWidth: 20, minHeight: 30),
                                suffixIcon: Padding(
                                  padding: EdgeInsets.only(left: 0.0, right: 10.0),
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
                            );
                          }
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RText(
                            text: "Length/Values",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          ),
                          Padding(
                              padding: const EdgeInsets.only(top:0.0,left: 7.0),
                              child: InkWell(
                                onHover: (hovered) {
                                  if (hovered) {
                                    // Hide the previously active tooltip
                                    if (_activeTooltipController != null && _activeTooltipController != _getTooltipController("${state.editStructureModelClassList[i].columnId}1")) {
                                      _activeTooltipController?.hideTooltip();
                                    }
                                    _getTooltipController("${state.editStructureModelClassList[i].columnId}1").showTooltip();
                                    _activeTooltipController = _getTooltipController("${state.editStructureModelClassList[i].columnId}1"); // Set the active tooltip controller
                                  } else {
                                    // Hide the tooltip if the mouse is not hovering
                                    _getTooltipController("${state.editStructureModelClassList[i].columnId}1").hideTooltip();
                                    if (_activeTooltipController == _getTooltipController("${state.editStructureModelClassList[i].columnId}1")) {
                                      _activeTooltipController = null; // Clear the active tooltip controller
                                    }
                                  }
                                },
                                child: CommonToolTip(
                                  key: ValueKey('tooltip_length${state.editStructureModelClassList[i].columnId}1'),
                                  controller: _getTooltipController("${state.editStructureModelClassList[i].columnId}1"),
                                  text: valueTooltipText,
                                  maxWidth: 200.0,
                                  backgroundColor: AppThemes.color4,
                                  preferredDirection: AxisDirection.down,
                                  borderRadius: BorderRadius.circular(10),
                                  elevation: 0.0,
                                  boxShadow: [],
                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9,
                                  ),

                                  child: RSVGIcon(
                                      imageName: "information",
                                      imagePath: "svg",
                                      width: 12,
                                      height: 12,
                                      color: AppThemes.color9
                                  ),
                                ),
                              )
                          )
                        ],
                      ),
                      const SizedBox(height: 9),
                      HoverBuilder(
                        builder: (isHovered) {
                          return RInputText(
                            labelText: '',
                            maxLines: 1,
                            controller: columnLengthValueControllers[i],
                            //controller:TextEditingController(text: state.editStructureModelClassList[i].columnLength)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnLength.length)),
                            isEndContainerShow: true,
                            height: 25,
                            width: 120,

                            enabled: true,
                            cursorColor: AppThemes.color9,
                            textColor: AppThemes.color9,
                            bgColor: ColorConstants.transparent,
                            isSetting: true,
                            textFieldDecorationFilled: true,
                            hintTextColor: AppThemes.color8,
                            borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                            focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                            borderType: BorderType.Default,
                            contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                            fontSize: 12,
                            verticalGap: 14,
                            cornerRadius: 4,
                            isValidationRequired: false,
                            hintTextString: "Length/Values",
                            borderWidth: 1,
                            fontWeight: FontWeight.w500,
                            inputType: InputType.Text,
                            isDropDownShow: false,
                            inputTextSuffixShow: false,
                            onEditingComplete: () {},
                            onValued: (val) {},
                            onChange: (String value) async {
                             /* final oldClassList = state.editStructureModelClassList;
                              if (oldClassList[i].columnLength != value){
                                final updatedClass = oldClassList[i].copyWith(columnLength: value);
                                final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                BlocProvider.of<HomeBloc>(context).add(
                                  NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                );
                              }*/
                            },
                          );
                        }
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RText(
                            text: "Default",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top:0.0,left: 7.0),
                            child: InkWell(
                              onHover: (hovered) {
                                if (hovered) {
                                  // Hide the previously active tooltip
                                  if (_activeTooltipController != null && _activeTooltipController != _getTooltipController("${state.editStructureModelClassList[i].columnId}2")) {
                                    _activeTooltipController?.hideTooltip();
                                  }
                                  _getTooltipController("${state.editStructureModelClassList[i].columnId}2").showTooltip();
                                  _activeTooltipController = _getTooltipController("${state.editStructureModelClassList[i].columnId}2"); // Set the active tooltip controller
                                } else {
                                  // Hide the tooltip if the mouse is not hovering
                                  _getTooltipController("${state.editStructureModelClassList[i].columnId}2").hideTooltip();
                                  if (_activeTooltipController == _getTooltipController("${state.editStructureModelClassList[i].columnId}2")) {
                                    _activeTooltipController = null; // Clear the active tooltip controller
                                  }
                                }
                              },
                              child: CommonToolTip(
                                key: ValueKey('tooltip_default${state.editStructureModelClassList[i].columnId}2'),
                                controller: _getTooltipController("${state.editStructureModelClassList[i].columnId}2"),
                                text: defaultTooltipText,
                                maxWidth: 200.0,
                                backgroundColor: AppThemes.color4,
                                preferredDirection: AxisDirection.down,
                                borderRadius: BorderRadius.circular(10),
                                elevation: 0.0,
                                boxShadow: [],
                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: AppThemes.color9,
                                ),
                                child: RSVGIcon(
                                    imageName: "information",
                                    imagePath: "svg",
                                    width: 12,
                                    height: 12,
                                    color: AppThemes.color9
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 9),
                      Visibility(
                        visible: state.editStructureModelClassList[i].columnDefault.toLowerCase() != "as defined:",
                        replacement: HoverBuilder(
                            builder: (isHovered) {
                              return Container(
                                height: 25,
                                width:180,
                                decoration: BoxDecoration(
                                  color: ColorConstants.transparent,
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: isHovered? AppThemes.blueHoverColor : AppThemes.color4,
                                  ),
                                ),
                                padding: EdgeInsets.only(
                                  left: 8,
                                  right: 8, // Extra right padding to avoid overlapping icon
                                  top: 0,
                                  bottom: 0,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller:columnDefaultValueControllers[i],
                                        //controller: TextEditingController(text: state.editStructureModelClassList[i].columnDefaultValue)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnDefaultValue!.length)),
                                        maxLines: 1,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppThemes.color9,
                                          height: 1.5,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
                                          hintText: 'As defined:',
                                          hintStyle: TextStyle(
                                            color: AppThemes.color8,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.5,
                                          ),
                                        ),
                                        onChanged: (value) {
                                         /* final oldClassList = state.editStructureModelClassList;
                                          if (oldClassList[i].columnDefaultValue != value){
                                            final updatedClass = oldClassList[i].copyWith(columnDefaultValue: value);
                                            final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                            BlocProvider.of<HomeBloc>(context).add(
                                              NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                            );
                                          }*/
                                        },
                                        cursorColor: AppThemes.color9,
                                      ),
                                    ),
                                    RPopupMenuButton(
                                      tooltip: "",
                                      constraints: BoxConstraints.tightFor(width: 180),
                                      padding: EdgeInsets.zero,
                                      offset: Offset(9, 5),
                                      backgroundColor:AppThemes.canvasBg,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4.0),
                                        side: BorderSide(
                                          color: AppThemes.color4, width: 0.8,
                                        ),
                                      ),
                                      children: List.generate(flattenedDefaultMenuArray.length, (idx) {
                                        final item = flattenedDefaultMenuArray[idx];

                                        if (item['isDivider'] == true) {
                                          return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                                        }

                                        if (item['isGroup'] == true) {
                                          return Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Text(
                                                item['label'],
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 10,
                                                  color: AppThemes.color9,
                                                ),
                                              ),
                                            ),
                                          );
                                        }

                                        final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

                                        return Container(
                                          width: double.infinity,
                                          color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                                          child: ScrollConfiguration(
                                            behavior: MyCustomScrollBehavior(),
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Row(
                                                children: [
                                                  Text(
                                                    item['label'],
                                                    style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w400,
                                                        color: AppThemes.color9
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                      onTap: List.generate(flattenedDefaultMenuArray.length, (selectedIndex) {
                                        final item = flattenedDefaultMenuArray[selectedIndex];
                                        if (item['isGroup'] == true || item['isDivider'] == true) {
                                          return () {}; // No-op for group/divider
                                        }

                                        return () {
                                          final oldClassList = state.editStructureModelClassList;
                                          if (oldClassList[i].columnDefault != item['label']){
                                            final updatedClass = oldClassList[i].copyWith(columnDefault: item['label']);
                                            final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                            BlocProvider.of<HomeBloc>(context).add(
                                              NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                            );
                                          }

                                        };
                                      }),
                                      child: HoverBuilder(
                                          builder: (isHovered) {
                                            return IgnorePointer(
                                              ignoring: true,
                                              child: RSVGIcon(
                                                imageName: "arrow_down",
                                                imagePath: "svg",
                                                height: 16.0,
                                                width: 16.0,
                                                color: AppThemes.color9,
                                              ),
                                            );
                                          }
                                      ),
                                    )
                                  ],
                                ),
                              );
                            }
                        ),
                        child: RPopupMenuButton(
                          tooltip: "",
                          constraints: BoxConstraints.tightFor(width: 180),
                          padding: EdgeInsets.zero,
                          backgroundColor:AppThemes.canvasBg,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                            side: BorderSide(
                              color: AppThemes.color4, width: 0.8,
                            ),
                          ),
                          children: List.generate(flattenedDefaultMenuArray.length, (idx) {
                            final item = flattenedDefaultMenuArray[idx];

                            if (item['isDivider'] == true) {
                              return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                            }

                            if (item['isGroup'] == true) {
                              return Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Text(
                                    item['label'],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 130,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                ),
                              );
                            }

                            final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

                            return Container(
                              width: double.infinity,
                              color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                              child: ScrollConfiguration(
                                behavior: MyCustomScrollBehavior(),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: [

                                      Text(
                                        item['label'],
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w400,
                                            color: AppThemes.color9
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                          onTap: List.generate(flattenedDefaultMenuArray.length, (selectedIndex) {
                            final item = flattenedDefaultMenuArray[selectedIndex];
                            if (item['isGroup'] == true || item['isDivider'] == true) {
                              return () {}; // No-op for group/divider
                            }

                            return () {
                              final oldClassList = state.editStructureModelClassList;
                              if (oldClassList[i].columnDefault != item['label']){
                                final updatedClass = oldClassList[i].copyWith(columnDefault: item['label']);
                                final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                BlocProvider.of<HomeBloc>(context).add(
                                  NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                );
                              }

                            };
                          }),
                          child: HoverBuilder(
                              builder: (isHovered) {
                                return IgnorePointer(
                                  ignoring: true,
                                  child: RInputText(
                                    readOnly: true,
                                    maxLines: 1,
                                    controller: TextEditingController(
                                      text:  state.editStructureModelClassList[i].columnDefault,
                                    ),
                                    labelText: '',
                                    isEndContainerShow: true,
                                    height: 25,
                                    width: 175,
                                    isValidationRequired: false,
                                    enabled: true,
                                    cursorColor: AppThemes.color9,
                                    textColor: AppThemes.color9,
                                    bgColor: ColorConstants.transparent,
                                    isSetting: true,
                                    textFieldDecorationFilled: true,
                                    hintTextColor: AppThemes.color8,
                                    borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                    focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                    borderType: BorderType.Default,
                                    contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 0, bottom: 4),
                                    fontSize: 12,
                                    verticalGap: 14,
                                    cornerRadius: 4,
                                    hintTextString: "Default",
                                    borderWidth: 1,
                                    fontWeight: FontWeight.w500,
                                    inputType: InputType.Text,
                                    isDropDownShow: false,
                                    inputTextSuffixShow: false,
                                    suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                    suffixIcon: Padding(
                                      padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                      child: InkWell(
                                        onTap: () {},
                                        child: RSVGIcon(
                                          imageName: "arrow_down",
                                          imagePath: "svg",
                                          height: 16.0,
                                          width: 16.0,
                                          color: AppThemes.color9,
                                        ),
                                      ),
                                    ),
                                    onChange: (val) {},
                                    onTab: () {},
                                  ),
                                );
                              }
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
                              fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      HoverBuilder(
                        builder: (isHovered) {
                          return RPopupMenuButton(
                            tooltip: "",
                            constraints: BoxConstraints.tightFor(width: 125,height: bottomPanelHeight.value-50),
                            padding: EdgeInsets.zero,
                            backgroundColor:AppThemes.canvasBg,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.0),
                              side: BorderSide(
                                color: AppThemes.color4, width: 0.8,
                              ),
                            ),
                            children: List.generate(flattenedCollationMenuArray.length, (idx) {
                              final item = flattenedCollationMenuArray[idx];

                              if (item['isDivider'] == true) {
                                return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                              }

                              if (item['isGroup'] == true) {
                                return Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Text(
                                      item['label'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 10,
                                        color: AppThemes.color9,
                                      ),
                                    ),
                                  ),
                                );
                              }

                              final isSelected = item['label'] == state.editStructureModelClassList[i].columnCollation;

                              return Container(
                                width: double.infinity,
                                color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                padding: const EdgeInsets.symmetric(vertical:5, horizontal: 16),
                                child: ScrollConfiguration(
                                  behavior: MyCustomScrollBehavior(),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Text(
                                          item['label'],
                                          style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w400,
                                              color: AppThemes.color9
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                            onTap: List.generate(flattenedCollationMenuArray.length, (selectedIndex) {
                              final item = flattenedCollationMenuArray[selectedIndex];
                              if (item['isGroup'] == true || item['isDivider'] == true) {
                                return () {}; // No-op for group/divider
                              }

                              return () {
                                final oldClassList = state.editStructureModelClassList;
                                if (oldClassList[i].columnCollation != item['label']){
                                  final updatedClass = oldClassList[i].copyWith(columnCollation: item['label']);
                                  final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                  BlocProvider.of<HomeBloc>(context).add(
                                    NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                  );
                                }

                              };
                            }),
                            child: IgnorePointer(
                              ignoring: true,
                              child: RInputText(
                                readOnly: true,
                                maxLines: 1,
                                controller: TextEditingController(
                                  text: state.editStructureModelClassList[i].columnCollation=="null"?"":state.editStructureModelClassList[i].columnCollation,
                                ),
                                labelText: '',
                                isEndContainerShow: true,
                                height: 25,
                                width: 120,
                                enabled: true,
                                cursorColor: AppThemes.color9,
                                textColor: AppThemes.color9,
                                bgColor: ColorConstants.transparent,
                                isSetting: true,
                                textFieldDecorationFilled: true,
                                hintTextColor: AppThemes.color8,
                                borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                borderType: BorderType.Default,
                                contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 0, bottom: 4),
                                isValidationRequired: false,
                                fontSize: 12,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "Collation",
                                borderWidth: 1,
                                fontWeight: FontWeight.w500,
                                inputType: InputType.Text,
                                isDropDownShow: false,
                                inputTextSuffixShow: false,
                                suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 0.0, right: 10.0),
                                  child: InkWell(
                                    onTap: () {},
                                    child: RSVGIcon(
                                      imageName: "arrow_down",
                                      imagePath: "svg",
                                      height: 16.0,
                                      width: 16.0,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                ),
                                onChange: (val) {},
                                onTab: () {},
                              ),
                            ),
                          );
                        }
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
                              fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      RPopupMenuButton(
                        tooltip: "",
                        constraints: const BoxConstraints.tightFor(width: 125),
                        padding: EdgeInsets.zero,
                        backgroundColor:AppThemes.canvasBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: BorderSide(
                            color: AppThemes.color4, width: 0.8,
                          ),
                        ),
                        children: List.generate(flattenedAttributeMenuArray.length, (idx) {
                          final item = flattenedAttributeMenuArray[idx];

                          if (item['isDivider'] == true) {
                            return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                          }

                          if (item['isGroup'] == true) {
                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  item['label'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 10,
                                    color:AppThemes.color9,
                                  ),
                                ),
                              ),
                            );
                          }

                          final isSelected = item['label'] == state.editStructureModelClassList[i].columnAttributes;

                          return Container(
                            width: double.infinity,
                            color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    Text(
                                      item['label'],
                                      style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: AppThemes.color9
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        onTap: List.generate(flattenedAttributeMenuArray.length, (selectedIndex) {
                          final item = flattenedAttributeMenuArray[selectedIndex];
                          if (item['isGroup'] == true || item['isDivider'] == true) {
                            return () {}; // No-op for group/divider
                          }

                          return () {
                            final oldClassList = state.editStructureModelClassList;
                            if (oldClassList[i].columnAttributes != item['label']){
                              final updatedClass = oldClassList[i].copyWith(columnAttributes: item['label']);
                              final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                              BlocProvider.of<HomeBloc>(context).add(
                                NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                              );
                            }

                          };
                        }),
                        child: HoverBuilder(
                          builder: (isHovered) {
                            return IgnorePointer(
                              ignoring: true,
                              child: RInputText(
                                readOnly: true,
                                maxLines: 1,
                                controller: TextEditingController(
                                  text: state.editStructureModelClassList[i].columnAttributes,
                                ),
                                labelText: '',
                                isEndContainerShow: true,
                                height: 25,
                                width: 120,
                                enabled: true,
                                cursorColor: AppThemes.color9,
                                textColor: AppThemes.color9,
                                bgColor: ColorConstants.transparent,
                                isSetting: true,
                                textFieldDecorationFilled: true,
                                hintTextColor: AppThemes.color8,
                                borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                borderType: BorderType.Default,
                                contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 0, bottom: 4),
                                isValidationRequired: false,
                                fontSize: 12,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "Attributes",
                                borderWidth: 1,
                                fontWeight: FontWeight.w500,
                                inputType: InputType.Text,
                                isDropDownShow: false,
                                inputTextSuffixShow: false,
                                suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 0.0, right: 8.0),
                                  child: InkWell(
                                    onTap: () {},
                                    child: RSVGIcon(
                                      imageName: "arrow_down",
                                      imagePath: "svg",
                                      height: 16.0,
                                      width: 16.0,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                ),
                                onChange: (val) {},
                                onTab: () {},
                              ),
                            );
                          }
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
                              fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      Padding(
                        padding: const EdgeInsets.only(top:2.5),
                        child: BlocBuilder<HomeBloc,HomeState>(
                            builder: (context,state) {
                              return RCheckBox(
                                value: state.editStructureModelClassList[i].columnNull, //  aiController.text.toLowerCase() == 'true',
                                onChanged: (value) {
                                  final oldClassList = state.editStructureModelClassList;
                                  if (oldClassList[i].columnNull != value){
                                    final updatedClass = oldClassList[i].copyWith(columnNull: value);
                                    final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                    BlocProvider.of<HomeBloc>(context).add(
                                      NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                    );
                                  }
                                },
                                width: 20,
                                height: 20,
                                border: true,
                                selectionColor: AppThemes.appBlueColor,
                                unSelectionColor: ColorConstants.transparent,
                                unSelectionBorderColor: AppThemes.color4,
                                selectionTickColor: AppThemes.notificationCountColor,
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
                              fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      Padding(
                        padding: const EdgeInsets.only(top:2.5),
                        child: BlocBuilder<HomeBloc,HomeState>(
                            builder: (context,state) {
                              return RCheckBox(
                                value: state.editStructureModelClassList[i].columnAI, //  aiController.text.toLowerCase() == 'true',
                                onChanged: (value) {
                                  final oldClassList = state.editStructureModelClassList;
                                  if (oldClassList[i].columnAI != value){
                                    final updatedClass = oldClassList[i].copyWith(columnAI: value);
                                    final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                    BlocProvider.of<HomeBloc>(context).add(
                                      NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                    );
                                  }
                                },
                                width: 20,
                                height: 20,
                                border: true,
                                selectionColor: AppThemes.appBlueColor,
                                unSelectionColor:ColorConstants.transparent,
                                unSelectionBorderColor: AppThemes.color4,
                                selectionTickColor: AppThemes.notificationCountColor,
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
                          fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppThemes.color9
                        ),
                      ),
                      const SizedBox(height: 9),
                      HoverBuilder(
                        builder: (isHovered) {
                          return RInputText(
                            labelText: '',
                            controller: columnCommentControllers[i],
                            //controller: TextEditingController(text: state.editStructureModelClassList[i].columnComment)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnComment.length)),
                            maxLines: 1,
                            isEndContainerShow: true,
                            height: 25,
                            width: 349,
                            enabled: true,
                            cursorColor: AppThemes.color9,
                            textColor: AppThemes.color9,
                            bgColor: ColorConstants.transparent,
                            isSetting: true,
                            textFieldDecorationFilled: true,
                            hintTextColor: AppThemes.color8,
                            borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                            focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                            borderType: BorderType.Default,
                            contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                            isValidationRequired: false,
                            fontSize: 12,
                            verticalGap: 14,
                            cornerRadius: 4,
                            hintTextString: "Comment",
                            borderWidth: 1,
                            fontWeight: FontWeight.w500,
                            inputType: InputType.Text,
                            isDropDownShow: false,
                            inputTextSuffixShow: false,
                            onEditingComplete: () {},
                            onValued: (val) {},
                            onChange: (String value) async {
                              /*final oldClassList = state.editStructureModelClassList;
                              if (oldClassList[i].columnComment != value){
                                final updatedClass = oldClassList[i].copyWith(columnComment: value);
                                final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                BlocProvider.of<HomeBloc>(context).add(
                                  NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                );
                              }*/
                            },
                          );
                        }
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
                              fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      Visibility(
                          visible: state.editStructureModelClassList[i].columnVirtuality.toLowerCase() == ""||
                              state.editStructureModelClassList[i].columnVirtuality.toLowerCase() =="none",
                          replacement: HoverBuilder(
                              builder: (isHovered) {
                                return Container(
                                  height: 25,
                                  width:180,
                                  decoration: BoxDecoration(
                                    color: ColorConstants.transparent,
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(
                                      color: isHovered? AppThemes.blueHoverColor : AppThemes.color4,
                                    ),
                                  ),
                                  padding: EdgeInsets.only(
                                    left: 8,
                                    right: 8, // Extra right padding to avoid overlapping icon
                                    top: 0,
                                    bottom: 0,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: TextField(
                                          controller: columnVirtualityExpressionControllers[i],
                                          //controller: TextEditingController(text: state.editStructureModelClassList[i].columnVirtualityValue)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnVirtualityValue.length)),
                                          maxLines: 1,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: AppThemes.color9,
                                            height: 1.5,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            isDense: true,
                                            contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
                                            hintText: 'Virtuality:',
                                            hintStyle: TextStyle(
                                              color: AppThemes.color8,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              height: 1.5,
                                            ),
                                          ),
                                          onChanged: (String value) async {
                                            /*final oldClassList = state.editStructureModelClassList;
                                            if (oldClassList[i].columnVirtualityValue != value){
                                              final updatedClass = oldClassList[i].copyWith(columnVirtualityValue: value);
                                              final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                              BlocProvider.of<HomeBloc>(context).add(
                                                NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                              );
                                            }*/
                                          },
                                          cursorColor: AppThemes.color9,
                                        ),
                                      ),
                                      RPopupMenuButton(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 180),
                                        padding: EdgeInsets.zero,
                                        offset: Offset(9, 5),
                                        backgroundColor:AppThemes.canvasBg,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                          side: BorderSide(
                                            color: AppThemes.color4, width: 0.8,
                                          ),
                                        ),
                                        children: List.generate(flattenedVirtualityMenuArray.length, (idx) {
                                          final item = flattenedVirtualityMenuArray[idx];

                                          if (item['isDivider'] == true) {
                                            return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                                          }

                                          if (item['isGroup'] == true) {
                                            return Container(
                                              width: double.infinity,
                                              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                                              child: SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Text(
                                                  item['label'],
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 10,
                                                    color: AppThemes.color9,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }

                                          final isSelected = item['label'] == state.editStructureModelClassList[i].columnVirtuality;

                                          return Container(
                                            width: double.infinity,
                                            color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                                            child: ScrollConfiguration(
                                              behavior: MyCustomScrollBehavior(),
                                              child: SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      item['label'],
                                                      style: TextStyle(
                                                          fontSize: 10,
                                                          fontWeight: FontWeight.w400,
                                                          color: AppThemes.color9
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        }),
                                        onTap: List.generate(flattenedVirtualityMenuArray.length, (selectedIndex) {
                                          final item = flattenedVirtualityMenuArray[selectedIndex];
                                          if (item['isGroup'] == true || item['isDivider'] == true) {
                                            return () {}; // No-op for group/divider
                                          }

                                          return () {
                                            final oldClassList = state.editStructureModelClassList;
                                            if (oldClassList[i].columnVirtuality != item['label']){
                                              final updatedClass = oldClassList[i].copyWith(columnVirtuality: item['label']);
                                              final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                              BlocProvider.of<HomeBloc>(context).add(
                                                NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                              );
                                            }

                                          };
                                        }),
                                        child: HoverBuilder(
                                            builder: (isHovered) {
                                              return IgnorePointer(
                                                ignoring: true,
                                                child: RSVGIcon(
                                                  imageName: "arrow_down",
                                                  imagePath: "svg",
                                                  height: 16.0,
                                                  width: 16.0,
                                                  color: AppThemes.color9,
                                                ),
                                              );
                                            }
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              }
                          ),
                          child:RPopupMenuButton(
                            tooltip: "",
                            constraints: const BoxConstraints.tightFor(width: 180),
                            padding: EdgeInsets.zero,
                            backgroundColor:AppThemes.canvasBg,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.0),
                              side: BorderSide(
                                color: AppThemes.color4, width: 0.8,
                              ),
                            ),
                            children: List.generate(flattenedVirtualityMenuArray.length, (idx) {
                              final item = flattenedVirtualityMenuArray[idx];

                              if (item['isDivider'] == true) {
                                return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                              }

                              if (item['isGroup'] == true) {
                                return Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Text(
                                      item['label'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 10,
                                        color: AppThemes.color9,
                                      ),
                                    ),
                                  ),
                                );
                              }

                              final isSelected = item['label'] == state.editStructureModelClassList[i].columnVirtuality;

                              return Container(
                                width: double.infinity,
                                color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                                child: ScrollConfiguration(
                                  behavior: MyCustomScrollBehavior(),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        const SizedBox(width: 4.0),
                                        Text(
                                          item['label'],
                                          style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w400,
                                              color: AppThemes.color9
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                            onTap: List.generate(flattenedVirtualityMenuArray.length, (selectedIndex) {
                              final item = flattenedVirtualityMenuArray[selectedIndex];
                              if (item['isGroup'] == true || item['isDivider'] == true) {
                                return () {}; // No-op for group/divider
                              }

                              return () {
                                final oldClassList = state.editStructureModelClassList;
                                if (oldClassList[i].columnVirtuality != item['label']){
                                  final updatedClass = oldClassList[i].copyWith(columnVirtuality: item['label']);
                                  final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                  BlocProvider.of<HomeBloc>(context).add(
                                    NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                  );
                                }

                              };
                            }),
                            child: HoverBuilder(
                                builder: (isHovered) {
                                  return IgnorePointer(
                                    ignoring: true,
                                    child: RInputText(
                                      readOnly: true,
                                      maxLines: 1,
                                      controller: TextEditingController(
                                        text: state.editStructureModelClassList[i].columnVirtuality,
                                      ),
                                      labelText: '',
                                      isEndContainerShow: true,
                                      height: 25,
                                      width: 175,
                                      enabled: true,
                                      cursorColor: AppThemes.color9,
                                      textColor: AppThemes.color9,
                                      bgColor: ColorConstants.transparent,
                                      isSetting: true,
                                      textFieldDecorationFilled: true,
                                      hintTextColor: AppThemes.color8,
                                      borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                      focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                      borderType: BorderType.Default,
                                      contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 0, bottom: 4),
                                      isValidationRequired: false,
                                      fontSize: 12,
                                      verticalGap: 14,
                                      cornerRadius: 4,
                                      hintTextString: "Virtuality",
                                      borderWidth: 1,
                                      fontWeight: FontWeight.w500,
                                      inputType: InputType.Text,
                                      isDropDownShow: false,
                                      inputTextSuffixShow: false,
                                      suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                      suffixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 0.0, right: 8.0),
                                        child: InkWell(
                                          onTap: () {},
                                          child: RSVGIcon(
                                            imageName: "arrow_down",
                                            imagePath: "svg",
                                            height: 16.0,
                                            width: 16.0,
                                            color: AppThemes.color9,
                                          ),
                                        ),
                                      ),
                                      onChange: (val) {},
                                      onTab: () {},
                                    ),
                                  );
                                }
                            ),
                          )
                      ),
                      /*RPopupMenuButton(
                        tooltip: "",
                        constraints: const BoxConstraints.tightFor(width: 125),
                        padding: EdgeInsets.zero,
                        backgroundColor:AppThemes.canvasBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        children: List.generate(flattenedVirtualityMenuArray.length, (idx) {
                          final item = flattenedVirtualityMenuArray[idx];

                          if (item['isDivider'] == true) {
                            return Divider(height: 1, thickness: 1, color: AppThemes.color5);
                          }

                          if (item['isGroup'] == true) {
                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  item['label'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                    color: AppThemes.color8,
                                  ),
                                ),
                              ),
                            );
                          }

                          final isSelected = item['label'] == state.editStructureModelClassList[i].columnVirtuality;

                          return Container(
                            width: double.infinity,
                            color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      height: 12.0,
                                      width: 12.0,
                                      child: isSelected
                                          ? RSVGIcon(
                                        imageName: "tick",
                                        imagePath: "svg",
                                        height: 12.0,
                                        width: 12.0,
                                        color: AppThemes.color9,
                                      )
                                          : null,
                                    ),
                                    const SizedBox(width: 8.0),
                                    Text(
                                      item['label'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppThemes.color9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        onTap: List.generate(flattenedVirtualityMenuArray.length, (selectedIndex) {
                          final item = flattenedVirtualityMenuArray[selectedIndex];
                          if (item['isGroup'] == true || item['isDivider'] == true) {
                            return () {}; // No-op for group/divider
                          }

                          return () {
                            final oldClassList = state.editStructureModelClassList;
                            if (oldClassList[i].columnVirtuality != item['label']){
                              final updatedClass = oldClassList[i].copyWith(columnVirtuality: item['label']);
                              final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                              BlocProvider.of<HomeBloc>(context).add(
                                NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                              );
                            }

                          };
                        }),
                        child: HoverBuilder(
                          builder: (isHovered) {
                            return IgnorePointer(
                              ignoring: true,
                              child: RInputText(
                                readOnly: true,
                                maxLines: 1,
                                controller: TextEditingController(
                                  text: state.editStructureModelClassList[i].columnVirtuality,
                                ),
                                labelText: '',
                                isEndContainerShow: true,
                                height: 25,
                                width: 120,
                                enabled: true,
                                cursorColor: AppThemes.color9,
                                textColor: AppThemes.color9,
                                bgColor: AppThemes.color5,
                                isSetting: true,
                                textFieldDecorationFilled: true,
                                hintTextColor: AppThemes.color8,
                                borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                borderType: BorderType.Default,
                                contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 0, bottom: 4),
                                isValidationRequired: false,
                                fontSize: 12,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "",
                                borderWidth: 1,
                                fontWeight: FontWeight.w500,
                                inputType: InputType.Text,
                                isDropDownShow: false,
                                inputTextSuffixShow: false,
                                suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 0.0, right: 10.0),
                                  child: InkWell(
                                    onTap: () {},
                                    child: RSVGIcon(
                                      imageName: "arrow_down",
                                      imagePath: "svg",
                                      height: 16.0,
                                      width: 16.0,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                ),
                                onChange: (val) {},
                                onTab: () {},
                              ),
                            );
                          }
                        ),
                      ),
                      state.editStructureModelClassList[i].columnVirtuality.toLowerCase() != "" ?
                      SizedBox(height: 9):
                      SizedBox(height: 0,),
                      state.editStructureModelClassList[i].columnVirtuality.toLowerCase() != "" ?
                      HoverBuilder(
                        builder: (isHovered) {
                          return RInputText(
                            labelText: '',
                            controller: TextEditingController(text: state.editStructureModelClassList[i].columnVirtualityValue)..selection = TextSelection.fromPosition(TextPosition(offset: state.editStructureModelClassList[i].columnVirtualityValue.length)),
                            maxLines: 1,
                            isEndContainerShow: true,
                            height: 25,
                            width: 120,
                            enabled: true,
                            cursorColor: AppThemes.color9,
                            textColor: AppThemes.color9,
                            bgColor: AppThemes.color5,
                            isSetting: true,
                            textFieldDecorationFilled: true,
                            hintTextColor: AppThemes.color8,
                            borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                            focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                            borderType: BorderType.Default,
                            contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right:10, bottom: 4),
                            fontSize: 12,
                            verticalGap: 14,
                            cornerRadius: 4,
                            hintTextString: "Expression",
                            isValidationRequired: false,
                            borderWidth: 1,
                            fontWeight: FontWeight.w500,
                            inputType: InputType.Text,
                            isDropDownShow: false,
                            inputTextSuffixShow: false,
                            onEditingComplete: () {},
                            onValued: (val) {},
                            onChange: (String value) async {
                              final oldClassList = state.editStructureModelClassList;
                              if (oldClassList[i].columnVirtualityValue != value){
                                final updatedClass = oldClassList[i].copyWith(columnVirtualityValue: value);
                                final updatedClassList = List<ColumnModelClass>.of(oldClassList)..[i] = updatedClass;
                                BlocProvider.of<HomeBloc>(context).add(
                                  NewDashboardUpdateSelectEditListEvent(params: updatedClassList),
                                );
                              }
                            },
                          );
                        }
                      ):
                      Container(),*/
                    ],
                  ),
                  SizedBox(width: 12,),
                ],
              ),
            ),
            isErrorShown?SizedBox(height: 0):SizedBox(height: 20,),
          ],
        );
      }
    );
  }


}


