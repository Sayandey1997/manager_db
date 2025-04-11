import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';
import 'package:sqlparser/sqlparser.dart' as sql;

class NewdashboardCommonQuerySection extends StatefulWidget implements PreferredSizeWidget {

  const NewdashboardCommonQuerySection({super.key});

  @override
  State<NewdashboardCommonQuerySection> createState() => _NewdashboardCommonQuerySectionState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewdashboardCommonQuerySectionState extends State<NewdashboardCommonQuerySection> {
  ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);
  ValueNotifier<int> lineCountNotifier = ValueNotifier<int>(1);
  final List<String> tabs = ['tabler_icon_search', 'folder2', 'rounded_tick','rounded_cross','clear','battery'];
  double _textFieldWidth = 300;  // Default width
  ScrollController appBarController1= ScrollController();
  
  // Calculate the number of lines in the code
  int _calculateLines() {
    final text = QueryConstants.queryController.text;
    if (text.isEmpty) return 1;  // Always show at least one line

    final span = TextSpan(
      text: text,
      style: TextStyle(fontSize: 14, height: 2),  // Match TextField style
    );

    final tp = TextPainter(
      text: span,
      maxLines: null,  // Allow unlimited lines
      textDirection: TextDirection.ltr,
    );

    tp.layout(maxWidth: _textFieldWidth);  // Use dynamic width

    // Calculate the total number of visual lines
    return tp.computeLineMetrics().length;
  }
  @override
  void initState() {
    // Update the line count on initial load
    lineCountNotifier.value = _calculateLines();
    QueryConstants.queryController.addListener(() {
      // Update the line count whenever the text changes
      lineCountNotifier.value = _calculateLines();
    });

    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).backgroundColor,
      ),
      height: double.infinity,
      width: double.infinity,
      child: BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
          if(state.tableModelClassList.isEmpty || state.tableModelClassList==null){
            return SizedBox();
          }
          return ScrollConfiguration(
            behavior: MyCustomScrollBehavior(),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: ValueListenableBuilder<double>(
                  valueListenable: Constants.querySectionHeight,
                  builder: (context,querySectionHeights,child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 8,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            _textFieldWidth = constraints.maxWidth;  // Dynamic width adjustment

                            return Padding(
                              padding: const EdgeInsets.only(left:38,right:0.0, top:38, bottom: 38),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).colorScheme.surface,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            // Line Numbers
                                            Container(
                                              padding: const EdgeInsets.only(left: 16.0, top: 12, bottom: 11),
                                              child: ValueListenableBuilder<int>(
                                                valueListenable: lineCountNotifier,
                                                builder: (context, lineCount, child) {
                                                  return Column(
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    children: List.generate(
                                                      lineCount,
                                                          (index) => Text(
                                                        '${index + 1}',
                                                        style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 14, height: 2),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            // Code Editor (TextField)
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(right: 18.0, top: 1, bottom: 0),
                                                child: BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
                                                    int index=-1;
                                                    if(state.tableModelClassList.isNotEmpty){
                                                      if(state.selectedSchemaTableModel!=null){
                                                        index = state.tableModelClassList.indexWhere((element) => element.tableId == state.selectedSchemaTableModel!.tableId);
                                                      }
                                                    }
                                                    return  state.tableModelClassList.isEmpty || state.tableModelClassList==null || index==-1 ? SizedBox() :
                                                    BlocBuilder<HomeBloc, HomeState>(
                                                        buildWhen: (previous, current) =>
                                                        previous.sqlColumnSelectionNode != current.sqlColumnSelectionNode,
                                                        builder: (context, sqlColumnSelectionState) {
                                                        return Column(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            TextField(
                                                              controller: QueryConstants.queryController,
                                                              maxLines: null,  // Allow unlimited lines
                                                              autofocus: true,
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                color: Theme.of(context).colorScheme.onPrimary,
                                                                height: 2,
                                                                fontWeight: FontWeight.w600
                                                              ),
                                                              decoration: InputDecoration(
                                                                border: InputBorder.none,
                                                                contentPadding: EdgeInsets.only(left: 11.0, right: 11.0, top:11, bottom: 11),
                                                                constraints: BoxConstraints(
                                                                  minHeight: querySectionHeights
                                                                ),

                                                              ),
                                                              onChanged: (value) {
                                                                //_validateQuery(value);
                                                              },
                                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                                            ),
                                                          ],
                                                        );
                                                      }
                                                    );
                                                  }
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        right:0,
                                        bottom:0,
                                        child: GestureDetector(
                                          onVerticalDragUpdate: (details) {
                                            // Update height while dragging
                                            double newHeight = Constants.querySectionHeight.value +
                                                details.primaryDelta!;
                                            newHeight = newHeight.clamp(
                                                200,
                                                MediaQuery.sizeOf(context).height -
                                                    100); // Min 100px, Max 500px
                                            Constants.querySectionHeight.value = newHeight;
                                          },
                                          child: RSVGIcon(
                                            imageName: "left_angle_triangle",
                                            imagePath: "svg",
                                            height: 14.0,
                                            width: 12.0,
                                            color: Theme.of(context).dividerColor, // Custom icon color
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  ValueListenableBuilder<String>(
                                      valueListenable: QueryConstants.queryValidationMessage,
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: const EdgeInsets.only(right: 12.0, top: 5, bottom: 5),
                                          child: value=="Query is valid!"?Container():
                                          Text(
                                            value,
                                            style: TextStyle(color: value=="Query is valid!" ? QueryColorConstants.color29BB81 : Theme.of(context).colorScheme.error,
                                                fontSize: 14, height: 2),
                                          ),
                                        );
                                      }
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12, bottom: 12),
                                    child: ScrollConfiguration(
                                      behavior: MyCustomScrollBehavior(),
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: BlocBuilder<HomeBloc, HomeState>(
                                            builder: (context, state) {
                                            int index=-1;
                                            if(state.tableModelClassList.isNotEmpty){
                                              if(state.selectedSchemaTableModel!=null){
                                                index = state.tableModelClassList.indexWhere((element) => element.tableId == state.selectedSchemaTableModel!.tableId);
                                              }
                                            }
                                            return Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                RContainerButton(
                                                  text: "Select*",
                                                  height: 31,
                                                  width: 82,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {
                                                    var text=QueryConstants.queryController.text;
                                                    QueryConstants.queryController.text=text+"Select *";
                                                  },
                                                ),
                                                SizedBox(width: 5,),
                                                RContainerButton(
                                                  text: "Select",
                                                  height: 31,
                                                  width: 76,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {
                                                    var text=QueryConstants.queryController.text;
                                                    QueryConstants.queryController.text=text+"Select";
                                                  },
                                                ),
                                                SizedBox(width: 5,),
                                                RContainerButton(
                                                  text: "Insert",
                                                  height: 31,
                                                  width: 73,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {
                                                    var text=QueryConstants.queryController.text;
                                                    QueryConstants.queryController.text=text+"Insert";
                                                  },
                                                ),
                                                SizedBox(width: 5,),
                                                RContainerButton(
                                                  text: "Update",
                                                  height: 31,
                                                  width: 82,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {
                                                    var text=QueryConstants.queryController.text;
                                                    QueryConstants.queryController.text=text+"Update";
                                                  },
                                                ),
                                                SizedBox(width: 5,),

                                                RContainerButton(
                                                  text: "Delete",
                                                  height: 31,
                                                  width: 82,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {
                                                    var text=QueryConstants.queryController.text;
                                                    QueryConstants.queryController.text=text+"Delete";
                                                  },
                                                ),
                                                SizedBox(width: 5,),

                                                RContainerButton(
                                                  text: "Where",
                                                  height: 31,
                                                  width: 70,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {
                                                    _insertText("Where");
                                                  },
                                                ),
                                                SizedBox(width: 5,),
                                                RContainerButton(
                                                  text: "From",
                                                  height: 31,
                                                  width: 70,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {
                                                    _insertText("From");
                                                  },
                                                ),
                                                SizedBox(width: 5,),
                                                RContainerButton(
                                                  text: "Table",
                                                  height: 31,
                                                  width: 70,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {
                                                    _insertText("${state.tableModelClassList[index ?? 0].tableName}");
                                                  },
                                                ),
                                                SizedBox(width: 5,),
                                                RContainerButton(
                                                  text: "Get auto-saved query",
                                                  height: 31,
                                                  width: 165,
                                                  bgColor: Theme.of(context).colorScheme.surface,
                                                  color: Theme.of(context).colorScheme.surface,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: () {

                                                  },
                                                ),
                                                SizedBox(width: 5,),
                                                GestureDetector(
                                                  onTap:(){
                                                    QueryConstants.queryController.text="";
                                                    _validateQuery(QueryConstants.queryController.text);
                                                  },
                                                  child: Container(
                                                    height:30,
                                                    width: 32,
                                                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                                                    decoration: BoxDecoration(
                                                      color: Theme.of(context).colorScheme.surface,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    child: RSVGIcon(
                                                      imageName: "deletes",
                                                      imagePath: "svg",
                                                      height: 14.0,
                                                      width: 12.0,
                                                      color: Theme.of(context).colorScheme.onPrimary, // Custom icon color
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 5,),
                                                Container(
                                                  height:30,
                                                  width: 32,
                                                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(context).colorScheme.surface,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  child: RSVGIcon(
                                                    imageName: "clear",
                                                    imagePath: "svg",
                                                    height: 14.0,
                                                    width: 12.0,
                                                    color: Theme.of(context).colorScheme.onPrimary, // Custom icon color
                                                  ),
                                                ),
                                                SizedBox(width: 5,),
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
                                                    extractQueryParts(QueryConstants.queryController.text);
                                                    _validateQuery(QueryConstants.queryController.text);
                                                  },
                                                ),
                                              ],
                                            );
                                          }
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Expanded(
                        flex:2,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left:18.0, right:18, top: 38),
                                child: Container(
                                  constraints: BoxConstraints(
                                    minHeight: 35,
                                    maxHeight: querySectionHeights,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.surface,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: ScrollConfiguration(
                                    behavior: MyCustomScrollBehavior(),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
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
                                            return
                                              state.tableModelClassList.isEmpty || state.tableModelClassList==null || index==-1 ? SizedBox() :
                                              BlocBuilder<HomeBloc, HomeState>(
                                                  buildWhen: (previous, current) =>
                                                  previous.sqlColumnSelectionNode != current.sqlColumnSelectionNode,
                                                  builder: (context, sqlColumnSelectionState) {
                                                  return Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      for (int i = 0; i < state.tableModelClassList[index??0].columnModelClass.length; i++) ...[
                                                        buildTableColumns(index, i,state, sqlColumnSelectionState)
                                                      ],
                                                    ],
                                                  );
                                                }
                                              );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  );
                }
              ),
            ),
          );
        }
      ),
    );
  }

  Widget buildTableColumns(int index, int i, HomeState state, HomeState sqlColumnSelectionState,) {
    bool isSqlColumnSelection = state.sqlColumnSelectionNode[int.parse(state.tableModelClassList[index??0].columnModelClass[i].columnId)] ?? false;


    return Padding(
      padding: EdgeInsets.only(left:3.0, right:3.0,top: 3.0, bottom: i ==state.tableModelClassList[index??0].columnModelClass.length-1? 3.0 : 2.0),
      child: GestureDetector(
        onTap: (){
          _insertText("${state.tableModelClassList[index??0].columnModelClass[i].columnName}");

          for(int i=0; i<state.tableModelClassList[index??0].columnModelClass.length; i++){
            context.read<HomeBloc>().add(SqlColumnSelectionEvent(int.parse(state.tableModelClassList[index??0].columnModelClass[i].columnId), false));
          }
          context.read<HomeBloc>().add(SqlColumnSelectionEvent(int.parse(state.tableModelClassList[index??0].columnModelClass[i].columnId), true));

        },
        child: Container(
          width: MediaQuery.sizeOf(context).width/8,
          //width: 208,
          decoration: BoxDecoration(
            color: isSqlColumnSelection? Theme.of(context).hoverColor:ColorConstants.transparent,
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(top:4.0,bottom: 4.0,left: 4.0, right: 4.0),
              child: RText(
                text: state.tableModelClassList[index??0].columnModelClass[i].columnName,
                style: TextStyleTypography.typoNormalStyle12.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Theme.of(context).colorScheme.onPrimary
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  void _insertText(String textToInsert) {
    final text = QueryConstants.queryController.text;
    final selection = QueryConstants.queryController.selection;

    // If there's no valid cursor position, append to the end
    final isValidSelection = selection.start >= 0 && selection.end >= 0;

    final start = isValidSelection ? selection.start : text.length;
    final end = isValidSelection ? selection.end : text.length;

    final newText = text.replaceRange(start, end, textToInsert);
    final newSelectionIndex = start + textToInsert.length;

    QueryConstants.queryController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newSelectionIndex),
    );
  }

  /*void _validateQuery(String query) {
    final engine = sql.SqlEngine();

    // Get state from Bloc
    final state = BlocProvider.of<HomeBloc>(context).state;

    int index = -1;
    if (state.tableModelClassList.isNotEmpty && state.selectedSchemaTableModel != null) {
      index = state.tableModelClassList.indexWhere(
            (element) => element.tableId == state.selectedSchemaTableModel!.tableId,
      );
    }

    if (index == -1) {
      QueryConstants.queryValidationMessage.value = 'Table not found.';
      return;
    }

    final tableModel = state.tableModelClassList[index];
    print('- ${tableModel.tableName}');
    final columns = tableModel.columnModelClass.map((col) {
      final columnType = _mapToBasicType(col.columnType);
      final columnName= col.columnName;
      print('- ${columnName}');
      return sql.TableColumn(
        columnName,
        sql.ResolvedType(type: columnType),
      );
    }).toList();

    final table = sql.Table(
      name: tableModel.tableName,
      resolvedColumns: columns,
    );

    engine.registerTable(table);
    final result = engine.analyze(query);
    if (result.errors.isEmpty) {
      QueryConstants.queryValidationMessage.value = "Query is valid!";
    } else {
      QueryConstants.queryValidationMessage.value = "Invalid SQL:\n" +
          result.errors.map((e) => e.message).join("\n");
    }

  }*/
  void _validateQuery(String query) {
    final engine = sql.SqlEngine();

    // Get state from Bloc
    final state = BlocProvider.of<HomeBloc>(context).state;

    if (state.tableModelClassList.isEmpty) {
      QueryConstants.queryValidationMessage.value = 'No tables found.';
      return;
    }

    // Register all tables
    for (final tableModel in state.tableModelClassList) {
      final columns = tableModel.columnModelClass.map((col) {
        final columnType = _mapToBasicType(col.columnType);
        final columnName = col.columnName;
        return sql.TableColumn(
          columnName,
          sql.ResolvedType(type: columnType),
        );
      }).toList();

      final table = sql.Table(
        name: tableModel.tableName,
        resolvedColumns: columns,
      );

      engine.registerTable(table);
    }

    // Validate the query
    final result = engine.analyze(query);

    if (result.errors.isEmpty) {
      QueryConstants.queryValidationMessage.value = "Query is valid!";
    } else {
      QueryConstants.queryValidationMessage.value = "Invalid SQL:\n" +
          result.errors.map((e) => e.message).join("\n");
    }
  }

  sql.BasicType _mapToBasicType(String type) {
    switch (type.toUpperCase()) {
      case 'INT':
      case 'TINYINT':
      case 'SMALLINT':
      case 'MEDIUMINT':
      case 'BIGINT':
      case 'YEAR':
      case 'BOOLEAN':
      case 'BIT':
      case 'SERIAL':
        return sql.BasicType.int;

      case 'DECIMAL':
      case 'FLOAT':
      case 'DOUBLE':
      case 'REAL':
        return sql.BasicType.real;

      case 'VARCHAR':
      case 'CHAR':
      case 'TEXT':
      case 'TINYTEXT':
      case 'MEDIUMTEXT':
      case 'LONGTEXT':
      case 'ENUM':
      case 'SET':
      case 'JSON':
      case 'DATE':
      case 'DATETIME':
      case 'TIMESTAMP':
      case 'TIME':
        return sql.BasicType.text;

    // Unsupported binary/geospatial types – fallback as text or ignore
      case 'BINARY':
      case 'VARBINARY':
      case 'TINYBLOB':
      case 'BLOB':
      case 'MEDIUMBLOB':
      case 'LONGBLOB':
      case 'GEOMETRY':
      case 'POINT':
      case 'LINESTRING':
      case 'POLYGON':
      case 'MULTIPOINT':
      case 'MULTILINESTRING':
      case 'MULTIPOLYGON':
      case 'GEOMETRYCOLLECTION':
        return sql.BasicType.text; // or throw UnsupportedError if needed

      default:
        return sql.BasicType.text; // fallback
    }
  }

  void extractQueryParts(String query) {
    //Clean the query to handle line breaks, tabs, and multiple spaces
    query = query.replaceAll(RegExp(r'\s+'), ' ').trim();
    String? firstWord;
    String? tableName;
    List<String> columnList=[];
    List<Map<String, String>> orderByList = [];
    List<String> groupByColumns = [];
    List<String> havingConditions = [];

    print('First query: $query');
    final lowerQuery = query.toLowerCase();

    final fromIndex = lowerQuery.indexOf(' from ');
    final groupByIndex = lowerQuery.indexOf(' group by ');
    final havingIndex = lowerQuery.indexOf(' having ');
    final orderByIndex = lowerQuery.indexOf(' order by ');

    if (query.trim().isNotEmpty) {
      firstWord = query.split(RegExp(r'\s+'))[0];
    }

    if (fromIndex != -1) {
      final selectIndex = lowerQuery.indexOf('select') + 6;
      final rawColumnList = query.substring(selectIndex, fromIndex).trim();

      columnList = rawColumnList.split(',').map((col) => col.trim()).toList();

      int tableEndIndex = query.length;
      if (groupByIndex != -1) {
        tableEndIndex = groupByIndex;
      } else if (havingIndex != -1) {
        tableEndIndex = havingIndex;
      } else if (orderByIndex != -1) {
        tableEndIndex = orderByIndex;
      }

      final afterFrom = query.substring(fromIndex + 6, tableEndIndex).trim();
      final tableNameParts = afterFrom.split(RegExp(r'\s+'));
      if (tableNameParts.isNotEmpty) {
        tableName = tableNameParts[0];
      }
    }

    if (groupByIndex != -1) {
      int groupByEnd = (havingIndex != -1)
          ? havingIndex
          : (orderByIndex != -1 ? orderByIndex : query.length);
      String groupByClause = query.substring(groupByIndex + 9, groupByEnd).trim();

      if (groupByClause.endsWith(';')) {
        groupByClause = groupByClause.substring(0, groupByClause.length - 1).trim();
      }

      groupByColumns = groupByClause.split(',').map((col) => col.trim()).toList();
    }

    if (havingIndex != -1) {
      int havingEnd = (orderByIndex != -1) ? orderByIndex : query.length;
      String rawHaving = query.substring(havingIndex + 7, havingEnd).trim();

      if (rawHaving.endsWith(';')) {
        rawHaving = rawHaving.substring(0, rawHaving.length - 1).trim();
      }

      // Split by AND/OR (case insensitive), keep them as part of conditions
      final parts = rawHaving.split(RegExp(r'\s+(AND|OR)\s+', caseSensitive: false));
      for (int i = 0; i < parts.length; i++) {
        havingConditions.add(parts[i].trim());
      }
    }

    if (orderByIndex != -1) {
      String orderByClause = query.substring(orderByIndex + 9).trim();
      if (orderByClause.endsWith(';')) {
        orderByClause = orderByClause.substring(0, orderByClause.length - 1).trim();
      }

      final orderings = orderByClause.split(',');

      for (var part in orderings) {
        final parts = part.trim().split(RegExp(r'\s+'));
        if (parts.isNotEmpty) {
          final column = parts[0];
          final order = (parts.length > 1) ? parts[1].toUpperCase() : 'ASC';
          orderByList.add({'column': column, 'order': order});
        }
      }
    }

    // Print results
    print('First word: $firstWord');
    print('Column list: $columnList');
    print('Table name: $tableName');
    print('Group By Columns: $groupByColumns');
    print('Having Conditions: $havingConditions');
    print('Order By List: $orderByList');
  }

}





