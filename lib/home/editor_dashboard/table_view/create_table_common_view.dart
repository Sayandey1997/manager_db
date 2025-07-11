import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/Common/common_all/common_tooltip.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/new_dashboard_common_browser_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/structure_preview_sql.dart';
import 'package:quick_diagram/home/editor_dashboard/table_view/create_table_common_view_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class CreateTableCommonView extends StatefulWidget implements PreferredSizeWidget {
  final Function(String)? onCreateTableSuccessTap;
  const CreateTableCommonView({super.key, this.onCreateTableSuccessTap});

  @override
  State<CreateTableCommonView> createState() => _CreateTableCommonViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _CreateTableCommonViewState extends State<CreateTableCommonView> {
  TextEditingController tableNameController = TextEditingController();
  TextEditingController tableCollationController = TextEditingController();
  ValueNotifier<String> selectedTableCollationList = ValueNotifier<String>("");
  TextEditingController storageEngineController = TextEditingController();
  ValueNotifier<String> selectedStorageEngineList = ValueNotifier<String>("");
  TextEditingController partitionByController = TextEditingController();
  ValueNotifier<String> selectedPartitionByList = ValueNotifier<String>("");
  TextEditingController expressionController = TextEditingController();
  TextEditingController tableCommentController = TextEditingController();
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
  final ValueNotifier<int> _isEditColumnLength = ValueNotifier<int>(-1);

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
  Map<String, List<String>> groupedStorageEngineMenuArray = {};
  List<Map<String, dynamic>> storageEngineMenuArray = [];
  final _formKey = GlobalKey<FormState>();
  ValueNotifier<bool> _isTableNameErrorShow = ValueNotifier<bool>(false);
  List<ValueNotifier<bool>> _columnNameErrorShowList = [];
  bool _isErrorListInitialized = false;
  late TextEditingController columnLengthController;
  List<TextEditingController> columnNameControllers = [];
  List<TextEditingController> columnLengthValueControllers = [];
  List<TextEditingController> columnDefaultValueControllers = [];
  List<TextEditingController> columnCommentControllers = [];
  List<TextEditingController> columnVirtualityExpressionControllers = [];

  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
    columnLengthController = TextEditingController(text: "-1");
  }


  void _increment() {
    if (_columnValue.value <15){
      _columnValue.value++;
      _isErrorListInitialized=false;
    }
  }

  void _decrement() {
    if (_columnValue.value > 1){
      _columnValue.value--;
      _isErrorListInitialized=false;
    }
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
      body: BlocListener<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state.addTableModelClassList!=null &&state.addTableModelClassList.isNotEmpty) {
            columnLengthController = TextEditingController(text: state.addTableModelClassList[0].columnModelClass.length.toString());
            _columnValue.value=state.addTableModelClassList[0].columnModelClass.length;
            if(_columnNameErrorShowList.length!=state.addTableModelClassList[0].columnModelClass.length){
              _isErrorListInitialized = false;
            }
          }
        },
        child: BlocBuilder<HomeBloc, HomeState>(
            buildWhen: (previous, current) =>
            previous.createTableColumnLoading != current.createTableColumnLoading ||
                previous.addTableModelClassList != current.addTableModelClassList ||
            previous.createTableDropdownList != current.createTableDropdownList ||
            previous.createTableDropdownListLoading != current.createTableDropdownListLoading,
            builder: (context, state) {
            int index=0;
            if (state.createTableColumnLoading == true) {
                return CreateTableCommonViewShimmer();
            }
            else if(state.addTableModelClassList!=null && state.addTableModelClassList.isNotEmpty){
              if (!_isErrorListInitialized) {
                _initializeErrorList(state.addTableModelClassList[index??0].columnModelClass.length);
                _isErrorListInitialized = true;
              }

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
                groupedStorageEngineMenuArray = {};
                storageEngineMenuArray = [];
                for(int index=0; index<state.createTableDropdownList!.length; index++){
                  var type=state.createTableDropdownList![index].option;
                  var value= state.createTableDropdownList![index].value;
                  print("type:::${type}");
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
                  else if(type=="StorageEngine"){
                    if (value != null && value.common != null && value.common!.isNotEmpty) {
                      groupedStorageEngineMenuArray[""] = value.common!;
                    }

                    if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                      for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                        final group = value.groups![groupIndex];
                        final groupLabel = group.label ?? "";
                        final types = group.value ?? [];
                        if (groupLabel.isNotEmpty && types.isNotEmpty) {
                          groupedStorageEngineMenuArray[groupLabel] = types;
                        }
                      }
                    }
                    // Flatten into array
                    groupedStorageEngineMenuArray.forEach((group, types) {
                      if (group.isNotEmpty) {
                        storageEngineMenuArray.add({'label': group, 'isGroup': true});
                      }

                      for (var type in types) {
                        storageEngineMenuArray.add({'label': type, 'isGroup': false});
                      }
                    });
                  }
                }
              }
              var columnLength=state.addTableModelClassList[index??0].columnModelClass.length;
              for (int i = 0; i < columnLength; i++) {
                columnNameControllers.add(TextEditingController());
                columnLengthValueControllers.add(TextEditingController());
                columnDefaultValueControllers.add(TextEditingController());
                columnCommentControllers.add(TextEditingController());
                columnVirtualityExpressionControllers.add(TextEditingController());
              }

              return Container(
                decoration: BoxDecoration(
                  color: AppThemes.color2,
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
                              Form(
                                key: _formKey,
                                child: Column(
                                  children: [
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 17.0, right: 17.0, top: 25,),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.only(top:3.0),
                                                  child: RText(
                                                    text: "Table Name:",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w400,
                                                        color: AppThemes.color9
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                ValueListenableBuilder<bool>(
                                                    valueListenable: _isTableNameErrorShow,
                                                    builder: (context,isTableNameErrorShow,child) {
                                                    return HoverBuilder(
                                                      builder: (isHovered) {
                                                        return RInputText(
                                                          labelText: '',
                                                          controller: tableNameController,
                                                          //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                                          maxLines: 1,
                                                          isEndContainerShow: true,
                                                          height: isTableNameErrorShow?45:25,
                                                          width: 271,
                                                          enabled: true,
                                                          cursorColor: AppThemes.color9,
                                                          textColor: AppThemes.color9,
                                                          bgColor: isTableNameErrorShow? ColorConstants.transparent : AppThemes.color5,
                                                          isSetting: true,
                                                          textFieldDecorationFilled: true,
                                                          hintTextColor: AppThemes.color8,
                                                          borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                                          focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                          borderType: BorderType.Default,
                                                          contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                                          errorMessage: "Enter Table Name",
                                                          isValidationRequired: true,
                                                          fontSize: 12,
                                                          verticalGap: 14,
                                                          cornerRadius: 4,
                                                          hintTextString: "Table Name",
                                                          borderWidth: 1,
                                                          fontWeight: FontWeight.w400,
                                                          inputType: InputType.Text,
                                                          isDropDownShow: false,
                                                          inputTextSuffixShow: false,
                                                          onEditingComplete: () {},
                                                          onValued: (val) {},
                                                          onChange: (String value) async {
                                                            /*final oldTable = state.addTableModelClassList[index];
                                                            final oldTableName = oldTable.tableName;
                                                            if (oldTableName != value) {
                                                              final updatedTable = oldTable.copyWith(tableName: value);

                                                              final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                                                ..[index] = updatedTable;

                                                              homeBloc.add(UpdateNewTable(updatedTableList));
                                                            }*/
                                                          },
                                                        );
                                                      }
                                                    );
                                                  }
                                                ),
                                                const SizedBox(width: 15),
                                                Padding(
                                                  padding: const EdgeInsets.only(top:3.0),
                                                  child: RText(
                                                    text: "Add",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w400,
                                                        color: AppThemes.color9
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Container(
                                                  height: 25,
                                                  width: 83,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color5,
                                                    border: Border.all( color: AppThemes.color4),
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      ValueListenableBuilder(
                                                          valueListenable: _isEditColumnLength,
                                                          builder: (context, editValueName, child) {
                                                          return Expanded(
                                                            child: ValueListenableBuilder<int>(
                                                                valueListenable: _columnValue,
                                                                builder: (context,columnValue,child) {
                                                                  columnLengthController.text=columnValue.toString();
                                                                  return Visibility(
                                                                    visible: editValueName == columnValue,
                                                                    replacement: InkWell(
                                                                      onDoubleTap: () {
                                                                        _isEditColumnLength.value = columnValue;
                                                                      },
                                                                      child: HoverBuilder(
                                                                          builder: (isHovered) {
                                                                            return Container(
                                                                              decoration: BoxDecoration(
                                                                                color: AppThemes.color1,
                                                                                border: isHovered? Border.all(color: AppThemes.blueHoverColor): Border.all(color: ColorConstants.transparent),
                                                                                borderRadius: BorderRadius.only(
                                                                                  topLeft: Radius.circular(4),
                                                                                  bottomLeft: Radius.circular(4),
                                                                                ),
                                                                              ),
                                                                            padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                                                                            child:  RText(
                                                                              text: "$columnValue",
                                                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                                fontWeight: FontWeight.w400,
                                                                                color: AppThemes.color9,
                                                                              ),
                                                                            ),
                                                                          );
                                                                        }
                                                                      ),
                                                                    ),
                                                                    child: SizedBox(
                                                                      height: 24,
                                                                      child: TextFormField(
                                                                        keyboardType: TextInputType.number,
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                            RegExp(r'^([1-9]|1[0-5])$'),
                                                                          ),
                                                                        ],
                                                                        onTapOutside: (event) async {
                                                                          final value = int.tryParse(columnLengthController.text);
                                                                          if (value != null && value >= 1 && value <= 15) {
                                                                            _isEditColumnLength.value = -1;
                                                                            _columnValue.value = value;
                                                                            _isErrorListInitialized = false;
                                                                          } else {
                                                                            showToastMessage(context, false, "Value range will be 1 to 15");
                                                                            _isEditColumnLength.value = -1;
                                                                          }
                                                                        },
                                                                        onEditingComplete: () async {
                                                                          final value = int.tryParse(columnLengthController.text);
                                                                          if (value != null && value >= 1 && value <= 15) {
                                                                            _isEditColumnLength.value = -1;
                                                                            _columnValue.value = value;
                                                                            _isErrorListInitialized = false;
                                                                          } else {
                                                                            showToastMessage(context, false, "Value range will be 1 to 15");
                                                                            _isEditColumnLength.value = -1;
                                                                          }
                                                                        },
                                                                        decoration: InputDecoration(
                                                                          contentPadding: EdgeInsets.only(left: 8),
                                                                          border: OutlineInputBorder(
                                                                            borderSide: BorderSide(color:AppThemes.color5),
                                                                            borderRadius: BorderRadius.only(topLeft: Radius.circular(4),bottomLeft: Radius.circular(4)),
                                                                          ),
                                                                          enabledBorder: OutlineInputBorder(
                                                                            borderSide: BorderSide(color:AppThemes.color4),
                                                                            borderRadius: BorderRadius.only(topLeft: Radius.circular(4),bottomLeft: Radius.circular(4)),
                                                                          ),
                                                                          focusedBorder: OutlineInputBorder(
                                                                            borderSide: BorderSide(color:AppThemes.appBlueColor),
                                                                            borderRadius:BorderRadius.only(topLeft: Radius.circular(4),bottomLeft: Radius.circular(4)),
                                                                          ),
                                                                        ),
                                                                        controller: columnLengthController,
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w400,
                                                                          color: AppThemes.color9,
                                                                        ),
                                                                      ),
                                                                    )
                                                                  );
                                                                }
                                                            ),
                                                          );
                                                        }
                                                      ),
                                                      Container(
                                                        height: 25,
                                                        width: 17,
                                                        decoration: BoxDecoration(
                                                          color: AppThemes.color4,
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
                                                                  color: AppThemes.color9,
                                                                  size: 11.0, // Custom arrow size
                                                                )
                                                            ),
                                                            InkWell(
                                                                onTap: _decrement,
                                                                child: Icon(
                                                                  Icons.keyboard_arrow_down,
                                                                  color: AppThemes.color9,
                                                                  size: 11.0, // Custom arrow size
                                                                )
                                                            ),
                                                          ],
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Padding(
                                                  padding: const EdgeInsets.only(top:3.0),
                                                  child: RText(
                                                    text: "Column(S)",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w400,
                                                        color: AppThemes.color9
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 15),
                                                HoverBuilder(
                                                  builder: (isHovered) {
                                                    return RContainerButton(
                                                      innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                      text: "Go",
                                                      height: 25,
                                                      width: 57,
                                                      bgColor:  isHovered? AppThemes.blueHoverColor:AppThemes.appBlueColor,
                                                      borderRadius: 4.0,
                                                      isIconSvg: false,
                                                      svgIconLeft: Padding(
                                                        padding: const EdgeInsets.only(left:5.0),
                                                        child: RSVGIcon(
                                                          imageName: "contact_plus",
                                                          imagePath: "svg",
                                                          color:AppThemes.color9,
                                                          height: 15,
                                                          width: 15,
                                                        ),
                                                      ),
                                                      textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                        fontSize: 12,
                                                          fontWeight: FontWeight.w400,
                                                          color: AppThemes.notificationCountColor
                                                      ),
                                                      onPressed: () {
                                                        _isTableNameErrorShow.value=false;
                                                        int counter = 0;
                                                        int numberOfColumn = _columnValue.value;
                                                        _initializeErrorList(numberOfColumn);
                                                        List<ColumnModelClass> newList = [];

                                                        for (int i = 0; i < numberOfColumn; i++) {
                                                          newList.add(ColumnModelClass(
                                                              columnName: "",
                                                              columnOldName: "",
                                                              columnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                                                              oldColumnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                                                              columnType: "",
                                                              oldColumnType: "",
                                                              columnLength: "",
                                                              oldColumnLength: "",
                                                              columnDefault: "",
                                                              oldColumnDefault: "",
                                                              columnDefaultValue: "",
                                                              oldColumnDefaultValue: "",
                                                              columnCollation: "",
                                                              oldColumnCollation: "",
                                                              columnAttributes: "",
                                                              oldColumnAttributes: "",
                                                              columnNull: false,
                                                              oldColumnNull: false,
                                                              columnIndex: "",
                                                              oldColumnIndex:"",
                                                              columnAI: false,
                                                              oldColumnAI: false,
                                                              columnComment: "",
                                                              oldColumnComment: "",
                                                              columnVirtuality: "",
                                                              oldColumnVirtuality: "",
                                                              columnVirtualityValue: "",
                                                              oldColumnVirtualityValue: "",
                                                              columnMoveType: "",
                                                              oldColumnMoveType: "",
                                                              columnMediaType: "",
                                                              oldColumnMediaType: "",
                                                              columnDisplayTransformation: "",
                                                              oldColumnDisplayTransformation: "",
                                                              columnDisplayTransformationOption: "",
                                                              oldColumnDisplayTransformationOption: "",
                                                              columnInputTransformation: "",
                                                              oldColumnInputTransformation: "",
                                                              columnInputTransformationOption: "",
                                                              oldColumnInputTransformationOption: ""
                                                          ));
                                                        }


                                                        TableModelClass tableModelClass = TableModelClass(
                                                            tableName: state.addTableModelClassList[index??0].tableName,
                                                            tableComments: "",
                                                            numberOfColumn: numberOfColumn.toString(),
                                                            bg_color: "",
                                                            tableId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                                                            columnModelClass: newList);

                                                        BlocProvider.of<HomeBloc>(context).add(AddNewTable(tableModelClass));
                                                      },
                                                    );
                                                  }
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        ValueListenableBuilder<bool>(
                                        valueListenable: _isTableNameErrorShow,
                                        builder: (context,isTableNameErrorShow,child) {
                                          return isTableNameErrorShow?SizedBox(height: 0):SizedBox(height: 20,);
                                        },),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: SizedBox(
                                            width: 1710,
                                            child: ListView.builder(
                                              shrinkWrap: true,
                                              itemCount: state.addTableModelClassList[index??0].columnModelClass.length,
                                              itemBuilder: (context, i) {
                                                return RepaintBoundary(
                                                  child: buildTableColumns(index, i, state),
                                                );
                                              },
                                            ),
                                          ),
                                        )



                                       /* for (int i = 0; i < state.addTableModelClassList[index??0].columnModelClass.length; i++) ...[
                                          buildTableColumns(index, i,state)
                                        ],*/
                                      ],
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width,
                                      color: AppThemes.color5,
                                      child: ScrollConfiguration(
                                        behavior: MyCustomScrollBehavior(),
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Padding(
                                            padding: const EdgeInsets.only(left:17.0,right:17.0, top:15.0, bottom: 15.0),
                                            child: Row(
                                              children: [
                                                Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    RText(
                                                      text: "Table Comments:",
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
                                                          controller: tableCommentController,
                                                          //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableComments)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableComments.length)),
                                                          maxLines: 1,
                                                          isEndContainerShow: true,
                                                          isValidationRequired: false,
                                                          height: 25,
                                                          width: 351,
                                                          borderWidth: 1,
                                                          enabled: true,
                                                          cursorColor: AppThemes.color9,
                                                          textColor: AppThemes.color9,
                                                          bgColor: AppThemes.color2,
                                                          isSetting: true,
                                                          textFieldDecorationFilled: true,
                                                          hintTextColor: AppThemes.color8,
                                                          borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                                          focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                          borderType: BorderType.Default,
                                                          contentPadding: const EdgeInsets.only(
                                                              left: 10.0,
                                                              top: 4.0,
                                                              right: 10,
                                                              bottom: 4),
                                                          fontSize: 12,
                                                          verticalGap: 14,
                                                          cornerRadius: 4,
                                                          hintTextString: "Table Comments",
                                                          fontWeight: FontWeight.w500,
                                                          inputType: InputType.Text,
                                                          isDropDownShow: false,
                                                          inputTextSuffixShow: false,
                                                          onEditingComplete: () {},
                                                          onValued: (val) {},
                                                          onChange: (String value) async {
                                                            /*final oldTable = state.addTableModelClassList[index];
                                                            final oldTableName = oldTable.tableComments;
                                                            if (oldTableName != value) {
                                                              final updatedTable = oldTable.copyWith(tableComments: value);

                                                              final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                                                ..[index] = updatedTable;

                                                              homeBloc.add(UpdateNewTable(updatedTableList));
                                                            }*/
                                                          },
                                                        );
                                                      }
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
                                                      constraints: BoxConstraints.tightFor(width: 356,height: bottomPanelHeight.value-50),
                                                      padding: EdgeInsets.zero,
                                                      backgroundColor: AppThemes.color5,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(4.0),
                                                        side: BorderSide(
                                                          color: AppThemes.color4, width: 0.8,
                                                        ),
                                                      ),
                                                      onTap: List.generate(flattenedCollationMenuArray.length, (selectedIndex) {
                                                        final item = flattenedCollationMenuArray[selectedIndex];
                                                        if (item['isGroup'] == true || item['isDivider'] == true) {
                                                          return () {}; // No-op for group/divider
                                                        }

                                                        return () {
                                                          final oldTable = state.addTableModelClassList[index];

                                                          if (oldTable.table_collation != item['label']) {
                                                            final updatedTable = oldTable.copyWith(table_collation: item['label']);
                                                            final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                                              ..[index] = updatedTable;
                                                            homeBloc.add(UpdateNewTable(updatedTableList));
                                                          }

                                                        };
                                                      }),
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

                                                        final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].table_collation;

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
                                                                  maxLines: 100,
                                                                  controller: TextEditingController(
                                                                    text: state.addTableModelClassList[index ?? 0].table_collation,
                                                                  ),
                                                                  labelText: '',
                                                                  isEndContainerShow: true,
                                                                  height: 25,
                                                                  width: 351,
                                                                  isValidationRequired: false,

                                                                  borderWidth: 1,
                                                                  enabled: true,
                                                                  cursorColor: AppThemes.color9,
                                                                  textColor: AppThemes.color9,
                                                                  bgColor: AppThemes.color2,
                                                                  isSetting: true,
                                                                  textFieldDecorationFilled: true,
                                                                  hintTextColor: AppThemes.color8,
                                                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                  borderType: BorderType.Default,
                                                                  contentPadding: const EdgeInsets.only(
                                                                      left: 10.0,
                                                                      top: 4.0,
                                                                      right: 0,
                                                                      bottom: 4),
                                                                  fontSize: 12,
                                                                  verticalGap: 14,
                                                                  cornerRadius: 4,
                                                                  hintTextString: "Collation",
                                                                  fontWeight: FontWeight.w500,
                                                                  inputType: InputType.Text,
                                                                  isDropDownShow: true,
                                                                  inputTextSuffixShow: false,
                                                                  suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                                                  suffixIcon: Padding(
                                                                    padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                                                    child: InkWell(
                                                                      onTap:(){

                                                                      },
                                                                      child: RSVGIcon(
                                                                        imageName: "arrow_down",
                                                                        imagePath: "svg",
                                                                        height: 16.0,
                                                                        width: 16.0,
                                                                        color: AppThemes.color9,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  onChange: (val) {

                                                                  },
                                                                  onTab: (){

                                                                  },
                                                                )
                                                            );
                                                          }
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
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        RText(
                                                          text: "Storage Engine:",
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
                                                              },
                                                              child: RSVGIcon(
                                                                  imageName: "information",
                                                                  imagePath: "svg",
                                                                  width: 12,
                                                                  height: 12,
                                                                  color: AppThemes.color9
                                                              ),
                                                            )
                                                        )
                                                      ],
                                                    ),
                                                    const SizedBox(height: 9),
                                                    RPopupMenuButton(
                                                      tooltip: "",
                                                      //constraints: BoxConstraints.tightFor(width: 356,height: bottomPanelHeight.value-50),
                                                      constraints: BoxConstraints.tightFor(width: 164),
                                                      padding: EdgeInsets.zero,
                                                      backgroundColor: AppThemes.color5,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(4.0),
                                                        side: BorderSide(
                                                          color: AppThemes.color4, width: 0.8,
                                                        ),
                                                      ),
                                                      onTap: List.generate(storageEngineMenuArray.length, (selectedIndex) {
                                                        final item = storageEngineMenuArray[selectedIndex];
                                                        if (item['isGroup'] == true || item['isDivider'] == true) {
                                                          return () {}; // No-op for group/divider
                                                        }

                                                        return () {
                                                          final oldTable = state.addTableModelClassList[index];

                                                          if (oldTable.tableStorageEngine != item['label']) {
                                                            final updatedTable = oldTable.copyWith(tableStorageEngine: item['label']);
                                                            final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                                              ..[index] = updatedTable;
                                                            homeBloc.add(UpdateNewTable(updatedTableList));
                                                          }

                                                        };
                                                      }),
                                                      children: List.generate(storageEngineMenuArray.length, (idx) {
                                                        final item = storageEngineMenuArray[idx];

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

                                                        final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].tableStorageEngine;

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
                                                                  maxLines: 100,
                                                                  controller: TextEditingController(
                                                                    text: state.addTableModelClassList[index ?? 0].tableStorageEngine,
                                                                  ),
                                                                  labelText: '',
                                                                  isEndContainerShow: true,
                                                                  height: 25,
                                                                  width: 159,
                                                                  isValidationRequired: false,
                                                                  borderWidth: 1,
                                                                  enabled: true,
                                                                  cursorColor: AppThemes.color9,
                                                                  textColor: AppThemes.color9,
                                                                  bgColor: AppThemes.color2,
                                                                  isSetting: true,
                                                                  textFieldDecorationFilled: true,
                                                                  hintTextColor: AppThemes.color8,
                                                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                  borderType: BorderType.Default,
                                                                  contentPadding: const EdgeInsets.only(
                                                                      left: 10.0,
                                                                      top: 4.0,
                                                                      right: 0,
                                                                      bottom: 4),
                                                                  fontSize: 12,
                                                                  verticalGap: 14,
                                                                  cornerRadius: 4,
                                                                  hintTextString: "Storage Engine",
                                                                  fontWeight: FontWeight.w500,
                                                                  inputType: InputType.Text,
                                                                  isDropDownShow: true,
                                                                  inputTextSuffixShow: false,
                                                                  suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                                                  suffixIcon: Padding(
                                                                    padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                                                    child: InkWell(
                                                                      onTap:(){

                                                                      },
                                                                      child: RSVGIcon(
                                                                        imageName: "arrow_down",
                                                                        imagePath: "svg",
                                                                        height: 16.0,
                                                                        width: 16.0,
                                                                        color: AppThemes.color9,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  onChange: (val) {

                                                                  },
                                                                  onTab: (){

                                                                  },
                                                                )
                                                            );
                                                          }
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
                                   /* Padding(
                                      padding: const EdgeInsets.only(left:17.0,right:17.0, top:15.0, bottom: 15.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "RARTITION definition",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                color: AppThemes.color9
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
                                                    color: AppThemes.color9
                                                ),
                                              )
                                          )
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width,
                                      color: AppThemes.color5,
                                      child: ScrollConfiguration(
                                        behavior: MyCustomScrollBehavior(),
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Padding(
                                            padding: const EdgeInsets.only(left:17.0,right:17.0, top:15.0, bottom: 15.0),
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
                                                        fontSize: 14,
                                                          fontWeight: FontWeight.w400,
                                                          color: AppThemes.color9
                                                      ),
                                                    ),
                                                    const SizedBox(width: 9),
                                                    RPopupMenuButton(
                                                        tooltip: "",
                                                        constraints: BoxConstraints.tightFor(width: 233,height: 200),
                                                        //offset: Offset(0.0, 45),
                                                        padding: EdgeInsets.zero,
                                                        backgroundColor: AppThemes.color5,
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(4.0),
                                                          side: BorderSide(
                                                            color: AppThemes.color4, width: 0.8,
                                                          ),
                                                        ),
                                                        onTap: List.generate(collationTypes.length, (selectedIndex) {
                                                          return () {
                                                            final item = collationTypes[selectedIndex];
                                                            selectedPartitionByList.value = item;
                                                            partitionByController.text = item;

                                                          };
                                                        }),
                                                        children: List.generate(collationTypes.length, (idx) {
                                                          final item = collationTypes[idx];
                                                          return ValueListenableBuilder<String>(
                                                              valueListenable: selectedPartitionByList,
                                                              builder: (context, selectedColumnInsertionList, child) {
                                                                final isSelected = item == selectedColumnInsertionList;
                                                                return Container(
                                                                  width: double.infinity,
                                                                  color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                                  child: ScrollConfiguration(
                                                                    behavior: MyCustomScrollBehavior(),
                                                                    child: SingleChildScrollView(
                                                                      scrollDirection: Axis.horizontal,
                                                                      child: Row(
                                                                        children: [
                                                                          Text(
                                                                            collationTypes[idx],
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
                                                              }
                                                          );
                                                        }),
                                                        child: HoverBuilder(
                                                          builder: (isHovered) {
                                                            return IgnorePointer(
                                                                ignoring: true,
                                                                child: RInputText(
                                                                  readOnly: true,
                                                                  maxLines: 100,
                                                                  controller: partitionByController,
                                                                  labelText: '',
                                                                  isEndContainerShow: true,
                                                                  height: 25,
                                                                  width: 228,
                                                                  isValidationRequired: false,
                                                                  borderWidth: 1,
                                                                  enabled: true,
                                                                  cursorColor: AppThemes.color9,
                                                                  textColor: AppThemes.color9,
                                                                  bgColor: AppThemes.color2,
                                                                  isSetting: true,
                                                                  textFieldDecorationFilled: true,
                                                                  hintTextColor: AppThemes.color8,
                                                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                  borderType: BorderType.Default,
                                                                  contentPadding: const EdgeInsets.only(
                                                                      left: 10.0,
                                                                      top: 4.0,
                                                                      right: 0,
                                                                      bottom: 4),
                                                                  fontSize: 12,
                                                                  verticalGap: 14,
                                                                  cornerRadius: 4,
                                                                  hintTextString: "Partition By",
                                                                  fontWeight: FontWeight.w500,
                                                                  inputType: InputType.Text,
                                                                  isDropDownShow: true,
                                                                  inputTextSuffixShow: false,
                                                                  suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                                                  suffixIcon: Padding(
                                                                    padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                                                    child: InkWell(
                                                                      onTap:(){},
                                                                      child: RSVGIcon(
                                                                        imageName: "arrow_down",
                                                                        imagePath: "svg",
                                                                        height: 16.0,
                                                                        width: 16.0,
                                                                        color: AppThemes.color9,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  onChange: (val) {

                                                                  },
                                                                  onTab: (){

                                                                  },
                                                                )
                                                            );
                                                          }
                                                        )
                                                    ),
                                                    const SizedBox(width: 9),
                                                    RText(
                                                      text: "(",
                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w400,
                                                        fontSize: 14,
                                                        color: AppThemes.color8,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 9),
                                                    HoverBuilder(
                                                      builder: (isHovered) {
                                                        return RInputText(
                                                          readOnly: false,
                                                          maxLines: 100,
                                                          controller: expressionController,
                                                          labelText: '',
                                                          isEndContainerShow: true,
                                                          height: 25,
                                                          width: 210,
                                                          isValidationRequired: false,

                                                          borderWidth: 1,
                                                          enabled: true,
                                                          cursorColor: AppThemes.color9,
                                                          textColor: AppThemes.color9,
                                                          bgColor: AppThemes.color2,
                                                          isSetting: true,
                                                          textFieldDecorationFilled: true,
                                                          hintTextColor: AppThemes.color8,
                                                          borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                                          focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                          borderType: BorderType.Default,
                                                          contentPadding: const EdgeInsets.only(
                                                              left: 10.0,
                                                              top: 4.0,
                                                              right: 10,
                                                              bottom: 4),
                                                          fontSize: 12,
                                                          verticalGap: 14,
                                                          cornerRadius: 4,
                                                          hintTextString: "Expression or Column list",
                                                          fontWeight: FontWeight.w500,
                                                          inputType: InputType.Text,
                                                          isDropDownShow: true,
                                                          inputTextSuffixShow: false,
                                                          onChange: (val) {

                                                          },
                                                          onTab: (){

                                                          },
                                                        );
                                                      }
                                                    ),
                                                    const SizedBox(width: 9),
                                                    RText(
                                                      text: ")",
                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w400,
                                                        fontSize: 14,
                                                        color: AppThemes.color8,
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
                                                      height: 25,
                                                      width: 83,
                                                      decoration: BoxDecoration(
                                                        color: AppThemes.color2,
                                                        border: Border.all(color: AppThemes.color4),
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
                                                                          fontSize: 12,
                                                                            fontWeight: FontWeight.w500,
                                                                            color: AppThemes.color9
                                                                        ),
                                                                      ),
                                                                    );
                                                                  }
                                                              ),
                                                            ),
                                                          ),
                                                          Container(
                                                            height: 25,
                                                            width: 17,
                                                            decoration: BoxDecoration(
                                                              color: AppThemes.color4,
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
                                                                      color: AppThemes.color9,
                                                                      size: 11.0, // Custom arrow size
                                                                    )
                                                                ),
                                                                InkWell(
                                                                    onTap: _partitionDecrement,
                                                                    child: Icon(
                                                                      Icons.keyboard_arrow_down,
                                                                      color: AppThemes.color9,
                                                                      size: 11.0, // Custom arrow size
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
                                    ),*/
                                    Padding(
                                      padding: const EdgeInsets.only(top:16,bottom:20.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          BlocListener<HomeBloc, HomeState>(
                                            listenWhen: (previous, current) => previous.isCreateTableErrorQueryLoading != current.isCreateTableErrorQueryLoading,
                                            listener: (context, state) {
                                              final isError = state.isCreateTableErrorQueryLoading ?? false;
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
                                                buildWhen: (previous, current) => previous.isCreateTableQueryLoading != current.isCreateTableQueryLoading||
                                                    previous.addTableModelClassList!= current.addTableModelClassList,
                                                builder: (context, state) {
                                                  final isLoading = state.isCreateTableQueryLoading ?? false;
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
                                                          height: 31,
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
                                                              _isTableNameErrorShow.value=false;
                                                              final columns = state.addTableModelClassList[index].columnModelClass;
                                                              for (int i = 0; i < columns.length; i++) {
                                                                _columnNameErrorShowList[i].value = false;
                                                              }

                                                              final List<Map<String, dynamic>> requestColumns = [];
                                                              for (int i = 0; i < columns.length; i++) {

                                                                requestColumns.add({
                                                                  "name": columns[i].columnName,
                                                                  "type": columns[i].columnType.isEmpty ? "INT" : columns[i].columnType,
                                                                  "length": columns[i].columnLength,
                                                                  "null": columns[i].columnNull,
                                                                  "a_i": columns[i].columnAI,
                                                                  "default": columns[i].columnDefault,
                                                                  "default_value": columns[i].columnDefaultValue,
                                                                  "collation": columns[i].columnCollation,
                                                                  "attributes": columns[i].columnAttributes,
                                                                  "comments": columns[i].columnComment,
                                                                  "virtuality": columns[i].columnVirtuality,
                                                                  "expression": columns[i].columnVirtualityValue

                                                                });
                                                              }

                                                              homeBloc.add(CreateTablePreviewQuery(
                                                                  params: {
                                                                    "inputData": {
                                                                      "db_name": Constants.dbName,
                                                                      "db_id": Constants.dbId,
                                                                      "table_name": state.addTableModelClassList[index].tableName,
                                                                      "action_type": "query",
                                                                      "table_collation": state.addTableModelClassList[index].table_collation,
                                                                      "engine": state.addTableModelClassList[index].tableStorageEngine,
                                                                      "table_comment": state.addTableModelClassList[index].tableComments,
                                                                      "columns": requestColumns
                                                                    }

                                                                  }
                                                              ));


                                                            }else{
                                                              if(state.addTableModelClassList[index??0].tableName.isEmpty){
                                                                _isTableNameErrorShow.value=true;
                                                              }else{
                                                                _isTableNameErrorShow.value=false;
                                                              }

                                                              final columns = state.addTableModelClassList[index].columnModelClass;
                                                              for (int i = 0; i < columns.length; i++) {
                                                                final columnName = columns[i].columnName ?? '';
                                                                print("columnName::${columnName}");
                                                                if(columnName.isEmpty){
                                                                  _columnNameErrorShowList[i].value = true;
                                                                }else{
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
                                            listenWhen: (previous, current) =>
                                                previous.isCreateTableError!= current.isCreateTableError ||
                                                previous.tableListMap!= current.tableListMap,
                                            listener: (context, state) {
                                              final isError = state.isCreateTableError ?? false;
                                              if(isError==false){
                                                widget.onCreateTableSuccessTap!("structure");
                                                context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: Tables(table_name:Constants.tableName,id:Constants.tableId)),);
                                              }
                                            },
                                            child: BlocBuilder<HomeBloc, HomeState>(
                                                buildWhen: (previous, current) => previous.isCreateTableLoading != current.isCreateTableLoading || previous.addTableModelClassList!= current.addTableModelClassList,
                                                builder: (context,state) {
                                                  final isLoading = state.isCreateTableLoading ?? false;
                                                return HoverBuilder(
                                                  builder: (isHovered) {
                                                    return isLoading? RContainer(
                                                        height: 30,
                                                        width: 68,
                                                        alignment: Alignment.center,
                                                        decoration: BoxDecoration(
                                                          color: AppThemes.appBlueColor,
                                                          borderRadius: BorderRadius.circular(4),
                                                        ),
                                                        child: SizedBox(
                                                          height: 20,
                                                          width: 20,
                                                          child: CircularProgressIndicator(
                                                            strokeWidth: 2,
                                                            valueColor: AlwaysStoppedAnimation<Color>(AppThemes.notificationCountColor,),
                                                          ),
                                                        )
                                                    ):
                                                    RContainerButton(
                                                      innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                      text: "Save",
                                                      height: 30,
                                                      width: 68,
                                                      bgColor:  isHovered ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                                      borderRadius: 4.0,
                                                      isIconSvg: false,
                                                      svgIconLeft: Padding(
                                                        padding: const EdgeInsets.only(left:5.0),
                                                        child: RSVGIcon(
                                                          imageName: "contact_plus",
                                                          imagePath: "svg",
                                                          color: AppThemes.appBlueColor,
                                                          height: 15,
                                                          width: 15,
                                                        ),
                                                      ),
                                                      textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                        fontWeight: FontWeight.w400,
                                                        color: AppThemes.notificationCountColor,
                                                      ),
                                                      onPressed: () {
                                                        if(_formKey.currentState!.validate()){
                                                          _isTableNameErrorShow.value=false;
                                                          final columns = state.addTableModelClassList[index].columnModelClass;
                                                          for (int i = 0; i < columns.length; i++) {
                                                            _columnNameErrorShowList[i].value = false;
                                                          }

                                                          final List<Map<String, dynamic>> requestColumns = [];
                                                          for (int i = 0; i < columns.length; i++) {

                                                            requestColumns.add({
                                                              "name": columnNameControllers[i].text,
                                                              "type": columns[i].columnType.isEmpty ? "INT" : columns[i].columnType,
                                                              "length": columnLengthValueControllers[i].text,//columns[i].columnLength,
                                                              "null": columns[i].columnNull,
                                                              "a_i": columns[i].columnAI,
                                                              "default": columns[i].columnDefault,
                                                              "default_value": columnDefaultValueControllers[i].text,//columns[i].columnDefaultValue,
                                                              "collation": columns[i].columnCollation,
                                                              "attributes": columns[i].columnAttributes,
                                                              "comments": columnCommentControllers[i].text,//columns[i].columnComment,
                                                              "virtuality": columns[i].columnVirtuality,
                                                              "expression": columnVirtualityExpressionControllers[i].text,//columns[i].columnVirtualityValue

                                                            });
                                                          }

                                                          homeBloc.add(CreateTableEvent(
                                                           params: {
                                                             "inputData": {
                                                               "db_name": Constants.dbName,
                                                               "db_id": Constants.dbId,
                                                               "table_name": tableNameController.text,//state.addTableModelClassList[index].tableName,
                                                               "action_type": "execute",
                                                               "table_collation": state.addTableModelClassList[index].table_collation,
                                                               "engine": state.addTableModelClassList[index].tableStorageEngine,
                                                               "table_comment": tableCommentController.text,//state.addTableModelClassList[index].tableComments,
                                                               "columns": requestColumns
                                                             }

                                                           }
                                                          ));


                                                        }
                                                        else{
                                                          if(tableNameController.text.isEmpty){
                                                            _isTableNameErrorShow.value=true;
                                                          }else{
                                                            _isTableNameErrorShow.value=false;
                                                          }

                                                          final columns = state.addTableModelClassList[index].columnModelClass;
                                                          for (int i = 0; i < columns.length; i++) {
                                                            final columnName = columnNameControllers[i].text ?? '';
                                                            print("columnName::${columnName}");
                                                            if(columnName.isEmpty){
                                                              _columnNameErrorShowList[i].value = true;
                                                            }else{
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
                                          SizedBox(width: 17,),
                                        ],
                                      ),
                                    )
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
              );
            }
            else{
              return Container();
            }
          }
        ),
      ),
    );

  }
  void _initializeErrorList(int length) {
    print("length::${length}");
    _columnNameErrorShowList = List.generate(length, (_) => ValueNotifier<bool>(false));
    _isTableNameErrorShow.value=false;
  }



  Widget buildTableColumns(int index, int i, HomeState state,) {
    print("_columnNameErrorShowList::${_columnNameErrorShowList.length}");
    print("columnModelClass::${state.addTableModelClassList[index].columnModelClass.length}");
    return ValueListenableBuilder<bool>(
        valueListenable: _columnNameErrorShowList[i],
        builder: (context, isErrorShown, child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 17.0, right: 17.0,),
              child: Row(
                mainAxisSize: MainAxisSize.min,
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
                          fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppThemes.color9
                        ),
                      ),
                      const SizedBox(height: 9),
                      ValueListenableBuilder<bool>(
                          valueListenable: _columnNameErrorShowList[i],
                          builder: (context, isErrorShown, child) {
                            print("isErrorShown::${isErrorShown}");
                            return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: columnNameControllers[i],
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].columnModelClass[i].columnName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isErrorShown?45:25,
                                  width: 120,
                                  contentPadding: const EdgeInsets.only(
                                      left: 10.0,
                                      top: 4.0,
                                      right: 10,
                                      bottom: 4),
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isErrorShown? ColorConstants.transparent : AppThemes.color5,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "Name",
                                  errorMessage: "Enter Column Name",
                                  isValidationRequired: true,
                                  borderWidth: 1,
                                  fontWeight: FontWeight.w500,
                                  inputType: InputType.Text,
                                  isDropDownShow: false,
                                  inputTextSuffixShow: false,
                                  onEditingComplete: () {},
                                  onSubmit: (value){
                                    print("Value::$value");
                                  },
                                  onValued: (val) {},
                                  onChange: (String value) async {
                                   /* final oldTable = state.addTableModelClassList[index];
                                    final oldColumns = oldTable.columnModelClass;
                                    if (oldColumns[i].columnName != value) {
                                      final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                        ..[i] = oldColumns[i].copyWith(columnName: value);

                                      final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                      final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                        ..[index] = updatedTable;

                                      homeBloc.add(UpdateNewTable(updatedTableList));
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
                        constraints: BoxConstraints.expand(width: 125,height: bottomPanelHeight.value-50),
                        //offset: Offset(0.0, 45),
                        padding: EdgeInsets.zero,
                        backgroundColor: AppThemes.color5,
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
                            final oldTable = state.addTableModelClassList[index];
                            final oldColumns = oldTable.columnModelClass;

                            if (oldColumns[i].columnType != item['label']) {
                              final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                ..[i] = oldColumns[i].copyWith(columnType: item['label']);

                              final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                              final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                ..[index] = updatedTable;

                              homeBloc.add(UpdateNewTable(updatedTableList));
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
                                child: Row(
                                  children: [
                                    Text(
                                      item['label'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 10,
                                        color: AppThemes.color9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }

                          final isSelected = item['label'] ==
                              state.addTableModelClassList[index ?? 0].columnModelClass[i].columnType;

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
                                    //SizedBox(width: 4,),
                                    Text(
                                      item['label'],
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400,
                                        color: AppThemes.color9,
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
                                  text: state.addTableModelClassList[index ?? 0]
                                      .columnModelClass[i]
                                      .columnType.isEmpty?"INT":state.addTableModelClassList[index ?? 0]
                                      .columnModelClass[i]
                                      .columnType,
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
                                bgColor: AppThemes.color5,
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
                                suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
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
                                    if (_activeTooltipController != null && _activeTooltipController != _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}1")) {
                                      _activeTooltipController?.hideTooltip();
                                    }
                                    _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}1").showTooltip();
                                    _activeTooltipController = _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}1"); // Set the active tooltip controller
                                  } else {
                                    // Hide the tooltip if the mouse is not hovering
                                    _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}1").hideTooltip();
                                    if (_activeTooltipController == _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}1")) {
                                      _activeTooltipController = null; // Clear the active tooltip controller
                                    }
                                  }
                                },
                                child: CommonToolTip(
                                  key: ValueKey('tooltip_length${state.addTableModelClassList[index].columnModelClass[i].columnId}1'),
                                  controller: _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}1"),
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
                            //controller:TextEditingController(text: state.addTableModelClassList[index??0].columnModelClass[i].columnLength)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].columnModelClass[i].columnLength.length)),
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
                              /*final oldTable = state.addTableModelClassList[index];
                              final oldColumns = oldTable.columnModelClass;

                              if (oldColumns[i].columnLength != value) {
                                final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                  ..[i] = oldColumns[i].copyWith(columnLength: value);

                                final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                  ..[index] = updatedTable;

                                homeBloc.add(UpdateNewTable(updatedTableList));
                              }
                              ColumnModelClass newClass = state.addTableModelClassList[index??0].columnModelClass[i].copyWith(columnLength: value);
                              BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));*/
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
                                  if (_activeTooltipController != null && _activeTooltipController != _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}2")) {
                                    _activeTooltipController?.hideTooltip();
                                  }
                                  _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}2").showTooltip();
                                  _activeTooltipController = _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}2"); // Set the active tooltip controller
                                } else {
                                  // Hide the tooltip if the mouse is not hovering
                                  _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}2").hideTooltip();
                                  if (_activeTooltipController == _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}2")) {
                                    _activeTooltipController = null; // Clear the active tooltip controller
                                  }
                                }
                              },
                              child: CommonToolTip(
                                key: ValueKey('tooltip_default${state.addTableModelClassList[index].columnModelClass[i].columnId}2'),
                                controller: _getTooltipController("${state.addTableModelClassList[index].columnModelClass[i].columnId}2"),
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
                        visible: state.addTableModelClassList[index ?? 0].columnModelClass[i].columnDefault.toLowerCase() != "as defined:",
                        replacement: HoverBuilder(
                            builder: (isHovered) {
                              return Container(
                                height: 25,
                                width:180,
                                decoration: BoxDecoration(
                                  color: AppThemes.color5,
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
                                        controller: columnDefaultValueControllers[i],
                                        //controller: TextEditingController(text: state.addTableModelClassList[index??0].columnModelClass[i].columnDefaultValue)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].columnModelClass[i].columnDefaultValue!.length)),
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
                                          /*final oldTable = state.addTableModelClassList[index];
                                          final oldColumns = oldTable.columnModelClass;
                                          if (oldColumns[i].columnDefaultValue != value) {
                                            final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                              ..[i] = oldColumns[i].copyWith(columnDefaultValue: value);

                                            final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                            final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                              ..[index] = updatedTable;

                                            homeBloc.add(UpdateNewTable(updatedTableList));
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
                                      backgroundColor: AppThemes.color5,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4.0),
                                        side: BorderSide(
                                          color: AppThemes.color4, width: 0.8,
                                        ),
                                      ),
                                      onTap: List.generate(flattenedDefaultMenuArray.length, (selectedIndex) {
                                        final item = flattenedDefaultMenuArray[selectedIndex];
                                        if (item['isGroup'] == true || item['isDivider'] == true) {
                                          return () {}; // No-op for group/divider
                                        }

                                        return () {
                                          final oldTable = state.addTableModelClassList[index];
                                          final oldColumns = oldTable.columnModelClass;

                                          if (oldColumns[i].columnDefault != item['label']) {
                                            final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                              ..[i] = oldColumns[i].copyWith(columnDefault: item['label'], columnDefaultValue: "");

                                            final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                            final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                              ..[index] = updatedTable;

                                            homeBloc.add(UpdateNewTable(updatedTableList));
                                          }

                                        };
                                      }),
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
                                                  fontSize: 10,
                                                  color: AppThemes.color9,
                                                ),
                                              ),
                                            ),
                                          );
                                        }

                                        final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].columnModelClass[i].columnDefault;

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
                          backgroundColor: AppThemes.color5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                            side: BorderSide(
                              color: AppThemes.color4, width: 0.8,
                            ),
                          ),
                          onTap: List.generate(flattenedDefaultMenuArray.length, (selectedIndex) {
                            final item = flattenedDefaultMenuArray[selectedIndex];
                            if (item['isGroup'] == true || item['isDivider'] == true) {
                              return () {}; // No-op for group/divider
                            }

                            return () {
                              final oldTable = state.addTableModelClassList[index];
                              final oldColumns = oldTable.columnModelClass;

                              if (oldColumns[i].columnDefault != item['label']) {
                                final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                  ..[i] = oldColumns[i].copyWith(columnDefault: item['label']);

                                final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                  ..[index] = updatedTable;

                                homeBloc.add(UpdateNewTable(updatedTableList));
                              }

                            };
                          }),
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
                                      fontSize: 10,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                ),
                              );
                            }

                            final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].columnModelClass[i].columnDefault;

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
                                      text: state.addTableModelClassList[index ?? 0].columnModelClass[i].columnDefault,
                                    ),
                                    labelText: '',
                                    isEndContainerShow: true,
                                    height: 25,
                                    width: 175,
                                    isValidationRequired: false,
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
                      RPopupMenuButton(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 125,height: bottomPanelHeight.value-50),
                        padding: EdgeInsets.zero,
                        backgroundColor: AppThemes.color5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: BorderSide(
                            color: AppThemes.color4, width: 0.8,
                          ),
                        ),
                        onTap: List.generate(flattenedCollationMenuArray.length, (selectedIndex) {
                          final item = flattenedCollationMenuArray[selectedIndex];
                          if (item['isGroup'] == true || item['isDivider'] == true) {
                            return () {}; // No-op for group/divider
                          }

                          return () {
                            final oldTable = state.addTableModelClassList[index];
                            final oldColumns = oldTable.columnModelClass;

                            if (oldColumns[i].columnCollation != item['label']) {
                              final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                ..[i] = oldColumns[i].copyWith(columnCollation: item['label']);

                              final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                              final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                ..[index] = updatedTable;

                              homeBloc.add(UpdateNewTable(updatedTableList));
                            }

                          };
                        }),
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

                          final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].columnModelClass[i].columnCollation;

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
                                  text: state.addTableModelClassList[index ?? 0].columnModelClass[i].columnCollation,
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
                        backgroundColor: AppThemes.color5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: BorderSide(
                            color: AppThemes.color4, width: 0.8,
                          ),
                        ),
                        onTap: List.generate(flattenedAttributeMenuArray.length, (selectedIndex) {
                          final item = flattenedAttributeMenuArray[selectedIndex];
                          if (item['isGroup'] == true || item['isDivider'] == true) {
                            return () {}; // No-op for group/divider
                          }

                          return () {
                            final oldTable = state.addTableModelClassList[index];
                            final oldColumns = oldTable.columnModelClass;

                            if (oldColumns[i].columnAttributes != item['label']) {
                              final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                ..[i] = oldColumns[i].copyWith(columnAttributes: item['label']);

                              final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                              final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                ..[index] = updatedTable;

                              homeBloc.add(UpdateNewTable(updatedTableList));
                            }

                          };
                        }),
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
                                    color: AppThemes.color9,
                                  ),
                                ),
                              ),
                            );
                          }

                          final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].columnModelClass[i].columnAttributes;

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
                                  text: state.addTableModelClassList[index ?? 0].columnModelClass[i].columnAttributes,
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
                                value: state.addTableModelClassList[index??0].columnModelClass[i].columnNull, //  aiController.text.toLowerCase() == 'true',
                                onChanged: (value) {
                                  final oldTable = state.addTableModelClassList[index];
                                  final oldColumns = oldTable.columnModelClass;

                                  if (oldColumns[i].columnNull != value) {
                                    final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                      ..[i] = oldColumns[i].copyWith(columnNull: value);

                                    final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                    final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                      ..[index] = updatedTable;

                                    homeBloc.add(UpdateNewTable(updatedTableList));
                                  }

                                  ColumnModelClass newClass = state.addTableModelClassList[index??0].columnModelClass[i].copyWith(columnNull: value);
                                  BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                                },
                                width: 20,
                                height: 20,
                                border: true,
                                selectionColor: AppThemes.appBlueColor,
                                unSelectionColor: AppThemes.color5,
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
                            text: "Index",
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
                        backgroundColor: AppThemes.color5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: BorderSide(
                            color: AppThemes.color4, width: 0.8,
                          ),
                        ),
                        onTap: List.generate(flattenedIndexMenuArray.length, (selectedIndex) {
                          final item = flattenedIndexMenuArray[selectedIndex];
                          if (item['isGroup'] == true || item['isDivider'] == true) {
                            return () {}; // No-op for group/divider
                          }

                          return () {
                            final oldTable = state.addTableModelClassList[index];
                            final oldColumns = oldTable.columnModelClass;

                            if (oldColumns[i].columnIndex != item['label']) {
                              final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                ..[i] = oldColumns[i].copyWith(columnIndex: item['label']);

                              final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                              final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                ..[index] = updatedTable;

                              homeBloc.add(UpdateNewTable(updatedTableList));
                            }

                          };
                        }),
                        children: List.generate(flattenedIndexMenuArray.length, (idx) {
                          final item = flattenedIndexMenuArray[idx];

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

                          final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].columnModelClass[i].columnIndex;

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
                                  text: state.addTableModelClassList[index ?? 0].columnModelClass[i].columnIndex,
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
                                hintTextString: "Index",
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
                                value: state.addTableModelClassList[index??0].columnModelClass[i].columnAI, //  aiController.text.toLowerCase() == 'true',
                                onChanged: (value) {
                                  final oldTable = state.addTableModelClassList[index];
                                  final oldColumns = oldTable.columnModelClass;

                                  if (oldColumns[i].columnAI != value) {
                                    final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                      ..[i] = oldColumns[i].copyWith(columnAI: value);

                                    final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                    final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                      ..[index] = updatedTable;

                                    homeBloc.add(UpdateNewTable(updatedTableList));
                                  }

                                },
                                width: 20,
                                height: 20,
                                border: true,
                                selectionColor: AppThemes.appBlueColor,
                                unSelectionColor: AppThemes.color5,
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
                            fontWeight: FontWeight.w400,
                            color: Theme.of(context).colorScheme.onPrimary
                        ),
                      ),
                      const SizedBox(height: 9),
                      HoverBuilder(
                        builder: (isHovered) {
                          return RInputText(
                            labelText: '',
                            controller: columnCommentControllers[i],
                            //controller: TextEditingController(text: state.addTableModelClassList[index??0].columnModelClass[i].columnComment)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].columnModelClass[i].columnComment.length)),
                            maxLines: 1,
                            isEndContainerShow: true,
                            height: 25,
                            width: 349,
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
                            onTab: () {},
                            onEditingComplete: () {},
                            onValued: (val) {},
                            onChange: (String value) async {
                              /*final oldTable = state.addTableModelClassList[index];
                              final oldColumns = oldTable.columnModelClass;

                              if (oldColumns[i].columnComment != value) {
                                final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                  ..[i] = oldColumns[i].copyWith(columnComment: value);

                                final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                  ..[index] = updatedTable;

                                homeBloc.add(UpdateNewTable(updatedTableList));
                              }
*/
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
                              fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppThemes.color9
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      Visibility(
                        visible: state.addTableModelClassList[index ?? 0].columnModelClass[i].columnVirtuality.toLowerCase() == "" ||
                          state.addTableModelClassList[index ?? 0].columnModelClass[i].columnVirtuality.toLowerCase() =="none",
                        replacement: HoverBuilder(
                            builder: (isHovered) {
                              return Container(
                                height: 25,
                                width:180,
                                decoration: BoxDecoration(
                                  color: AppThemes.color5,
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
                                        //controller: TextEditingController(text: state.addTableModelClassList[index??0].columnModelClass[i].columnVirtualityValue)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].columnModelClass[i].columnVirtualityValue.length)),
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
                                          /*final oldTable = state.addTableModelClassList[index];
                                          final oldColumns = oldTable.columnModelClass;
                                          if (oldColumns[i].columnVirtualityValue != value) {
                                            final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                              ..[i] = oldColumns[i].copyWith(columnVirtualityValue: value);

                                            final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                            final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                              ..[index] = updatedTable;

                                            homeBloc.add(UpdateNewTable(updatedTableList));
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
                                      backgroundColor: AppThemes.color5,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4.0),
                                        side: BorderSide(
                                          color: AppThemes.color4, width: 0.8,
                                        ),
                                      ),
                                      onTap: List.generate(flattenedVirtualityMenuArray.length, (selectedIndex) {
                                        final item = flattenedVirtualityMenuArray[selectedIndex];
                                        if (item['isGroup'] == true || item['isDivider'] == true) {
                                          return () {}; // No-op for group/divider
                                        }

                                        return () {
                                          final oldTable = state.addTableModelClassList[index];
                                          final oldColumns = oldTable.columnModelClass;

                                          if (oldColumns[i].columnVirtuality != item['label']) {
                                            final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                              ..[i] = oldColumns[i].copyWith(columnVirtuality: item['label'],columnVirtualityValue: "");

                                            final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                            final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                              ..[index] = updatedTable;

                                            homeBloc.add(UpdateNewTable(updatedTableList));
                                          }

                                        };
                                      }),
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

                                        final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].columnModelClass[i].columnVirtuality;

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
                          backgroundColor: AppThemes.color5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                            side: BorderSide(
                              color: AppThemes.color4, width: 0.8,
                            ),
                          ),
                          onTap: List.generate(flattenedVirtualityMenuArray.length, (selectedIndex) {
                            final item = flattenedVirtualityMenuArray[selectedIndex];
                            if (item['isGroup'] == true || item['isDivider'] == true) {
                              return () {}; // No-op for group/divider
                            }

                            return () {
                              final oldTable = state.addTableModelClassList[index];
                              final oldColumns = oldTable.columnModelClass;

                              if (oldColumns[i].columnVirtuality != item['label']) {
                                final updatedColumns = List<ColumnModelClass>.of(oldColumns)
                                  ..[i] = oldColumns[i].copyWith(columnVirtuality: item['label']);

                                final updatedTable = oldTable.copyWith(columnModelClass: updatedColumns);

                                final updatedTableList = List<TableModelClass>.of(state.addTableModelClassList)
                                  ..[index] = updatedTable;

                                homeBloc.add(UpdateNewTable(updatedTableList));
                              }

                            };
                          }),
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

                            final isSelected = item['label'] == state.addTableModelClassList[index ?? 0].columnModelClass[i].columnVirtuality;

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
                                      text: state.addTableModelClassList[index ?? 0].columnModelClass[i].columnVirtuality,
                                    ),
                                    labelText: '',
                                    isEndContainerShow: true,
                                    height: 25,
                                    width: 175,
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
                    ],
                  ),
                ],
              ),
            ),
            isErrorShown?SizedBox(height: 0):SizedBox(height: 19,)
          ],
        );
      }
    );
  }
}


