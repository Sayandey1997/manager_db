import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/model/column_model_class.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';
import 'package:sqlparser/sqlparser.dart' as sql;


class NewDashboardCommonBrowse extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;

  const NewDashboardCommonBrowse({super.key, this.onGoTap});

  @override
  State<NewDashboardCommonBrowse> createState() => _NewDashboardCommonBrowseState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonBrowseState extends State<NewDashboardCommonBrowse> {
  final ValueNotifier<int> _columnValue = ValueNotifier<int>(1);
  List<String> typeMenuArray = [
    "1","2"
  ];
  ValueNotifier<bool> editQueryStatus = ValueNotifier<bool>(false);
  ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);
  ValueNotifier<int> lineCountNotifier = ValueNotifier<int>(1);
  final List<String> tabs = ['tabler_icon_search', 'folder2', 'rounded_tick','rounded_cross','clear','battery'];
  double _textFieldWidth = 300;  // Default width
  ScrollController appBarController1= ScrollController();
  late HomeBloc homeBloc;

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
    super.initState();
    // Update the line count on initial load
    lineCountNotifier.value = _calculateLines();
    QueryConstants.queryController.addListener(() {
      // Update the line count whenever the text changes
      lineCountNotifier.value = _calculateLines();
    });
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
  }
  getDBData() async {
    String db_name = dbName;
    String db_id = dbId;
    String table_name = tableName;
    String table_id = tableId;
    String table_item = tableItem;
    String column_name = columnName;
    String column_id = columnId;
    String column_item = columnItem;
  }

  void _increment() {
    _columnValue.value++;
  }

  void _decrement() {
    if (_columnValue.value > 1) _columnValue.value--;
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
        child:  BlocConsumer<ConnectivityBloc, ConnectivityState>(
          listener: (context, state) {
            if (state is ConnectivityLoadSuccess) {
              if (state.isConnected == false) {
                showToastMessage(context, false, "No Network Connection");
              }
            }
          },
          builder: (context, state) {
            if (state is ConnectivityLoadSuccess) {
              // isNetworkConnected = state.isConnected;
              if (state.isConnected == true) {
                return BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) => previous.columnListMap != current.columnListMap ||
                        previous.browseDataListMap != current.browseDataListMap ||
                        previous.isColumnLoadingMap != current.isColumnLoadingMap ||
                        previous.isBrowseLoadingMap != current.isBrowseLoadingMap ||
                        previous.expandedNodes != current.expandedNodes,
                    builder: (context, state) {
                      if (state.isBrowseLoadingMap[tableId] == true) {
                        return Center(
                          child: SizedBox(
                            width: 16, // even smaller width
                            height: 16, // even smaller height
                            child: CircularProgressIndicator(
                              strokeWidth: 1.5, // thinner stroke
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  AppThemes.commonExpansionTileTextColor),
                            ),
                          ),
                        );
                      }
                      else if (state.browseDataListMap!=null && state.browseDataListMap.isNotEmpty) {
                        return Stack(
                          children: [
                            ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.vertical,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ValueListenableBuilder<double>(
                                        valueListenable: Constants.querySectionHeight,
                                        builder: (context,querySectionHeights,child) {
                                          return Container(
                                            height: MediaQuery.sizeOf(context).height+querySectionHeights,
                                            padding: EdgeInsets.only(bottom: 60),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                SingleChildScrollView(
                                                  scrollDirection: Axis.horizontal,
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(left:25,right:25.0, top:10),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top:5.0),
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 9.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary, // Custom icon color
                                                          ),
                                                        ),
                                                        SizedBox(width:5.0),
                                                        RText(
                                                          text: "Showing rows 0 - 24 (24134 total, Query took 0.0017 seconds)",
                                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 13,
                                                              color: Theme.of(context).colorScheme.onPrimary
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                ValueListenableBuilder<bool>(
                                                    valueListenable: editQueryStatus,
                                                    builder: (context,_editQueryStatus,child) {
                                                      return Visibility(
                                                        visible:_editQueryStatus,
                                                        replacement: Padding(
                                                          padding: const EdgeInsets.only(top:10.0),
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              color: Theme.of(context).colorScheme.surface,
                                                              borderRadius: BorderRadius.circular(0),
                                                            ),
                                                            child: TextField(
                                                              controller: QueryConstants.queryController,
                                                              maxLines: 1,
                                                              readOnly:true,
                                                              style: TextStyle(
                                                                  fontSize: 14,
                                                                  color: Theme.of(context).colorScheme.onPrimary,
                                                                  height: 2,
                                                                  fontWeight: FontWeight.w600
                                                              ),
                                                              decoration: InputDecoration(
                                                                border: InputBorder.none,
                                                                contentPadding: EdgeInsets.only(left: 25.0, right: 25.0, top:7, bottom: 10),
                                                                isDense: true,
                                                              ),
                                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                                            ),
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(top:10.0),
                                                          child: Container(
                                                            width: MediaQuery.sizeOf(context).width,
                                                            child: Row(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 8,
                                                                  child: LayoutBuilder(
                                                                    builder: (context, constraints) {
                                                                      _textFieldWidth = constraints.maxWidth;  // Dynamic width adjustment

                                                                      return Padding(
                                                                        padding: const EdgeInsets.only(left:25,right:0.0, top:10,),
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
                                                                                            child: Column(
                                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                              children: [
                                                                                                TextField(
                                                                                                  controller: QueryConstants.queryController,
                                                                                                  maxLines: null,  // Allow unlimited lines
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
                                                                                            )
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
                                                                                                _insertText("$tableName");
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
                                                                                                _validateQuery(QueryConstants.queryController.text);
                                                                                                //editQueryStatus.value=false;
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
                                                                          padding: const EdgeInsets.only(left:18.0, right:25, top: 10),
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
                                                                                    BlocBuilder<HomeBloc, HomeState>(
                                                                                        buildWhen: (previous, current) =>
                                                                                        previous.columnListMap != current.columnListMap || previous.sqlColumnSelectionNode != current.sqlColumnSelectionNode,
                                                                                        builder: (context, sqlColumnSelectionState) {
                                                                                          print("state.columnListMap:::${state.columnListMap}");
                                                                                          print("state.sqlColumnSelectionNode:::${state.sqlColumnSelectionNode}");
                                                                                          return sqlColumnSelectionState.columnListMap[tableId]==null?
                                                                                          Container():
                                                                                          Column(
                                                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                            children: [
                                                                                              for (int i = 0; i < sqlColumnSelectionState.columnListMap[tableId]!.length; i++) ...[
                                                                                                buildTableColumns(i,sqlColumnSelectionState)
                                                                                              ],
                                                                                            ],
                                                                                          );
                                                                                        }
                                                                                    ),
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
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                ),
                                                Container(
                                                  width:double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(context).dividerColor,
                                                  ),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(left:25.0, right:25.0, top: 8.0, bottom: 8.0),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.only(top:2.0),
                                                            child: RCheckBox(
                                                              value: false,
                                                              onChanged: (value) {},
                                                              width: 14,
                                                              height: 14,
                                                              border: true,
                                                              selectionColor: Theme.of(context).secondaryHeaderColor,
                                                              unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                                                              selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                                                            ),
                                                          ),
                                                          SizedBox(width:5),
                                                          RText(text: "Profiling",
                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 13,
                                                                color: Theme.of(context).colorScheme.onPrimary
                                                            ),
                                                          ),
                                                          RText(text: " [ ",
                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 13,
                                                                color: Theme.of(context).colorScheme.onPrimary
                                                            ),
                                                          ),
                                                          InkWell(
                                                            onTap:(){
                                                              editQueryStatus.value=true;
                                                            },
                                                            child: RText(text: "Edit",
                                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 13,
                                                                  color: ColorConstants.information9
                                                              ),
                                                            ),
                                                          ),
                                                          RText(text: " ]",
                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 13,
                                                                color: Theme.of(context).colorScheme.onPrimary
                                                            ),
                                                          ),
                                                          SizedBox(width:14),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: ScrollConfiguration(
                                                    behavior: MyCustomScrollBehavior(),
                                                    child: SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Container(
                                                            decoration: BoxDecoration(
                                                              color: Theme.of(context).backgroundColor,
                                                            ),
                                                            child: state.browseDataListMap[tableId] !=null && state.browseDataListMap[tableId]!.isNotEmpty?
                                                            DataTable(
                                                              headingRowHeight: 30,
                                                              dataRowMinHeight: 0,
                                                              dataRowMaxHeight: 0,
                                                              headingRowColor: MaterialStateColor.resolveWith((states) => Theme.of(context).backgroundColor),
                                                              dataRowColor: MaterialStateProperty.resolveWith<Color?>((states) {
                                                                if (states.contains(MaterialState.hovered)) {
                                                                  return Theme.of(context).colorScheme.onSurface; // Change on hover
                                                                }
                                                                return Theme.of(context).colorScheme.onSurface; // Default row color
                                                              }),
                                                              //dividerThickness: 4,
                                                              border: TableBorder(
                                                                verticalInside: BorderSide(
                                                                  color: Theme.of(context).secondaryHeaderColor, // Change divider color
                                                                  width: .5, // Adjust thickness
                                                                ),
                                                                horizontalInside: BorderSide(
                                                                  color: Theme.of(context).backgroundColor, // Change divider color
                                                                  width: 2, // Adjust thickness
                                                                ),
                                                                left: BorderSide(
                                                                  color: Theme.of(context).backgroundColor, // Change divider color
                                                                  width: .5, // Adjust thickness
                                                                ),
                                                                right: BorderSide(
                                                                  color:Theme.of(context).backgroundColor, // Change divider color
                                                                  width: .5, // Adjust thickness
                                                                ),
                                                                bottom:BorderSide(
                                                                  color: Theme.of(context).backgroundColor, // Change divider color
                                                                  width: .5, // Adjust thickness
                                                                ),
                                                                top:BorderSide(
                                                                  color: Theme.of(context).secondaryHeaderColor, // Change divider color
                                                                  width: .5, // Adjust thickness
                                                                ),
                                                              ),
                                                              columns: [
                                                                DataColumn(label: RSVGIcon(
                                                                    imageName: "t_icon",
                                                                    imagePath: "svg",
                                                                    width: 17,
                                                                    height: 17,
                                                                    color: Theme.of(context).colorScheme.onPrimary
                                                                ),),
                                                                ...state.browseDataListMap[tableId]!.first.toJson().entries.map((entry) =>
                                                                    DataColumn(
                                                                      label: RText(
                                                                        text: entry.key,
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 13,
                                                                          color: Theme.of(context).colorScheme.onPrimary,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                ),
                                                              ],
                                                              rows: state.browseDataListMap[tableId]!.asMap().entries.map((entry) {
                                                                final rowIndex = entry.key;
                                                                final rowMap = entry.value.toJson();
                                                                return DataRow(
                                                                  cells: [
                                                                    DataCell(Row(
                                                                      children: [
                                                                        RCheckBox(
                                                                          value: false,
                                                                          onChanged: (value) {},
                                                                          width: 14,
                                                                          height: 14,
                                                                          border: true,
                                                                          selectionColor: Theme.of(context).secondaryHeaderColor,
                                                                          unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                                                                          selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                                                                        ),
                                                                        SizedBox(width:14),
                                                                        RSVGIcon(
                                                                            imageName: "edit_icon",
                                                                            imagePath: "svg",
                                                                            width: 15,
                                                                            height: 15,
                                                                            color: Theme.of(context).colorScheme.onPrimary
                                                                        ),
                                                                        SizedBox(width:14),
                                                                        RSVGIcon(
                                                                            imageName: "copy",
                                                                            imagePath: "svg",
                                                                            width: 9,
                                                                            height: 17,
                                                                            color: Theme.of(context).colorScheme.onPrimary
                                                                        ),
                                                                        SizedBox(width:14),
                                                                        RSVGIcon(
                                                                            imageName: "deletes",
                                                                            imagePath: "svg",
                                                                            width: 15,
                                                                            height: 15,
                                                                            color: Theme.of(context).colorScheme.onPrimary
                                                                        ),
                                                                      ],
                                                                    )),
                                                                    ...rowMap.values.map((value) => DataCell(
                                                                      RText(
                                                                        text: value.toString(),
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                            fontWeight: FontWeight.w400,
                                                                            color: Theme.of(context).secondaryHeaderColor
                                                                        ),),
                                                                    ))
                                                                  ],
                                                                );
                                                              }).toList(),
                                                            ):
                                                            Container(),
                                                          ),
                                                          Expanded(
                                                            child: state.browseDataListMap[tableId] !=null && state.browseDataListMap[tableId]!.isNotEmpty?
                                                            tableWidget(state):
                                                            Container(),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        }
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Positioned(
                              bottom: 0.0,
                              child: Container(
                                width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                color: Theme.of(context).colorScheme.onSurface,
                                child: ScrollConfiguration(
                                  behavior: MyCustomScrollBehavior(),
                                  child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top:7.0,bottom:7,left: 25),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            RPopupMenuButton(
                                              tooltip: "",
                                              constraints: BoxConstraints.tightFor(width: 56),
                                              padding: EdgeInsets.zero,
                                              backgroundColor: AppThemes.getCardColor(),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.0),
                                              ),
                                              onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                                                return () {
                                                  // Handle your selected index here
                                                  print("Selected Type: ${typeMenuArray[selectedIndex]}");
                                                };
                                              }),
                                              children: List.generate(typeMenuArray.length, (index) {
                                                return Container(
                                                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                                  child: ScrollConfiguration(
                                                    behavior: MyCustomScrollBehavior(),
                                                    child: SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Row(
                                                        children: [
                                                          Container(height: 12.0, width: 12.0),
                                                          SizedBox(width: 8.0),
                                                          Text(
                                                            typeMenuArray[index],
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
                                                  labelText: '',
                                                  isEndContainerShow: true,
                                                  height: 25,
                                                  width: 56,
                                                  contentPadding: const EdgeInsets.only(
                                                      left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                  enabled: true,
                                                  textColor: Theme.of(context).colorScheme.onPrimary,
                                                  cursorColor: Theme.of(context).colorScheme.onPrimary,
                                                  bgColor: ColorConstants.transparent,
                                                  textFieldDecorationFilled: true,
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
                                                  suffixBoxContraints: const BoxConstraints(
                                                    minWidth: 20,
                                                    minHeight: 30,
                                                  ),
                                                  suffixIcon: Padding(
                                                    padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                    child: InkWell(
                                                      onTap: () {
                                                        // This tap won't fire due to IgnorePointer above,
                                                        // but if you remove IgnorePointer, you can use this
                                                      },
                                                      child: RSVGIcon(
                                                        imageName: "arrow_down",
                                                        imagePath: "svg",
                                                        height: 12.0,
                                                        width: 12.0,
                                                        color: Theme.of(context).secondaryHeaderColor,
                                                      ),
                                                    ),
                                                  ),
                                                  onChange: (val) {},
                                                  onTab: () {},
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left:10,top:2.0),
                                              child: RText(text: ">",
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 13,
                                                    color: Theme.of(context).secondaryHeaderColor
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left:10,top:2.0),
                                              child: RText(text: ">>",
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 13,
                                                    color: Theme.of(context).secondaryHeaderColor
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:27),
                                            Padding(
                                              padding: const EdgeInsets.only(top:2.0),
                                              child: RText(text: "Number of rows",
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 13,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:10),
                                            RPopupMenuButton(
                                              tooltip: "",
                                              constraints: BoxConstraints.tightFor(width: 56),
                                              padding: EdgeInsets.zero,
                                              backgroundColor: AppThemes.getCardColor(),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.0),
                                              ),
                                              onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                                                return () {
                                                  // Handle your selected index here
                                                  print("Selected Type: ${typeMenuArray[selectedIndex]}");
                                                };
                                              }),
                                              children: List.generate(typeMenuArray.length, (index) {
                                                return Container(
                                                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                                  child: ScrollConfiguration(
                                                    behavior: MyCustomScrollBehavior(),
                                                    child: SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Row(
                                                        children: [
                                                          Container(height: 12.0, width: 12.0),
                                                          SizedBox(width: 8.0),
                                                          Text(
                                                            typeMenuArray[index],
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
                                                  labelText: '',
                                                  isEndContainerShow: true,
                                                  height: 25,
                                                  width: 56,
                                                  contentPadding: const EdgeInsets.only(
                                                      left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                  enabled: true,
                                                  textColor: Theme.of(context).colorScheme.onPrimary,
                                                  cursorColor: Theme.of(context).colorScheme.onPrimary,
                                                  bgColor: ColorConstants.transparent,
                                                  textFieldDecorationFilled: true,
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
                                                  suffixBoxContraints: const BoxConstraints(
                                                    minWidth: 20,
                                                    minHeight: 30,
                                                  ),
                                                  suffixIcon: Padding(
                                                    padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                    child: InkWell(
                                                      onTap: () {
                                                        // This tap won't fire due to IgnorePointer above,
                                                        // but if you remove IgnorePointer, you can use this
                                                      },
                                                      child: RSVGIcon(
                                                        imageName: "arrow_down",
                                                        imagePath: "svg",
                                                        height: 12.0,
                                                        width: 12.0,
                                                        color: Theme.of(context).secondaryHeaderColor,
                                                      ),
                                                    ),
                                                  ),
                                                  onChange: (val) {},
                                                  onTab: () {},
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:14),
                                            Padding(
                                              padding: const EdgeInsets.only(top:2.0),
                                              child: RText(text: "Filter rows",
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 13,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:10),
                                            RInputText(
                                              labelText: '',
                                              //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnName.length)),
                                              maxLines: 1,
                                              isEndContainerShow: true,
                                              height: 25,
                                              width: 150,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0,
                                                  top: 4.0,
                                                  right: 4,
                                                  bottom: 4),
                                              enabled: true,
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
                                              hintTextString: "Search this table",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              onEditingComplete: () {},
                                              onValued: (val) {},
                                              onChange: (String value) async {
                                                /* ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnName: value);
                                      BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));*/
                                              },
                                            ),
                                            SizedBox(width:14),
                                            Padding(
                                              padding: const EdgeInsets.only(top:2.0),
                                              child: RText(text: "Sort by key",
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 13,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:10),
                                            RPopupMenuButton(
                                              tooltip: "",
                                              constraints: BoxConstraints.tightFor(width: 56),
                                              offset: Offset(0.0, 45),
                                              padding: EdgeInsets.zero,
                                              backgroundColor: AppThemes.getCardColor(),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.0),
                                              ),
                                              onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                                                return () {
                                                  // Handle your selected index here
                                                  print("Selected Type: ${typeMenuArray[selectedIndex]}");
                                                };
                                              }),
                                              children: List.generate(typeMenuArray.length, (index) {
                                                return Container(
                                                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                                  child: ScrollConfiguration(
                                                    behavior: MyCustomScrollBehavior(),
                                                    child: SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Row(
                                                        children: [
                                                          Container(height: 12.0, width: 12.0),
                                                          SizedBox(width: 8.0),
                                                          Text(
                                                            typeMenuArray[index],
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
                                                  labelText: '',
                                                  isEndContainerShow: true,
                                                  height: 25,
                                                  width: 56,
                                                  contentPadding: const EdgeInsets.only(
                                                      left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                  enabled: true,
                                                  textColor: Theme.of(context).colorScheme.onPrimary,
                                                  cursorColor: Theme.of(context).colorScheme.onPrimary,
                                                  bgColor: ColorConstants.transparent,
                                                  textFieldDecorationFilled: true,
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
                                                  suffixBoxContraints: const BoxConstraints(
                                                    minWidth: 20,
                                                    minHeight: 30,
                                                  ),
                                                  suffixIcon: Padding(
                                                    padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                    child: InkWell(
                                                      onTap: () {
                                                        // This tap won't fire due to IgnorePointer above,
                                                        // but if you remove IgnorePointer, you can use this
                                                      },
                                                      child: RSVGIcon(
                                                        imageName: "arrow_down",
                                                        imagePath: "svg",
                                                        height: 12.0,
                                                        width: 12.0,
                                                        color: Theme.of(context).secondaryHeaderColor,
                                                      ),
                                                    ),
                                                  ),
                                                  onChange: (val) {},
                                                  onTab: () {},
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:14),

                                          ],
                                        ),
                                      )
                                  ),
                                ),
                              ),
                            )

                          ],
                        );
                      }
                      else {
                        return Container();
                      }

                    }
                );
              } else {
                return const SizedBox();
              }
            } else {
              return const SizedBox();
            }
          },
        )
      ),
    );

  }

  Widget tableWidget(HomeState state) {
    return ScrollConfiguration(
      behavior: MyCustomScrollBehavior(),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).backgroundColor,
                ),
                child: DataTable(
                  headingRowHeight: 0,
                  dataRowMinHeight: 30,
                  dataRowMaxHeight: 30,
                  headingRowColor: MaterialStateColor.resolveWith((states) => Theme.of(context).backgroundColor),
                  dataRowColor: MaterialStateProperty.resolveWith<Color?>((states) {
                    if (states.contains(MaterialState.hovered)) {
                      return Theme.of(context).colorScheme.onSurface; // Change on hover
                    }
                    return Theme.of(context).colorScheme.onSurface; // Default row color
                  }),
                  //dividerThickness: 4,
                  border: TableBorder(
                    horizontalInside: BorderSide(
                      color: Theme.of(context).backgroundColor, // Change divider color
                      width: 4, // Adjust thickness
                    ),
                    left: BorderSide(
                      color: Theme.of(context).backgroundColor, // Change divider color
                      width: .5, // Adjust thickness
                    ),
                    right: BorderSide(
                      color: Theme.of(context).backgroundColor, // Change divider color
                      width: .5, // Adjust thickness
                    ),
                    bottom:BorderSide(
                      color: Theme.of(context).backgroundColor, // Change divider color
                      width: .5, // Adjust thickness
                    ),
                  ),
                  columns: [
                    DataColumn(label: RSVGIcon(
                        imageName: "t_icon",
                        imagePath: "svg",
                        width: 13,
                        height: 13,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),),
                    ...state.browseDataListMap[tableId]!.first.toJson().entries.map((entry) =>
                        DataColumn(
                          label: RText(
                            text: entry.key,
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                        ),
                    ),
                  ],
                  rows: state.browseDataListMap[tableId]!.asMap().entries.map((entry) {
                    final rowIndex = entry.key;
                    final rowMap = entry.value.toJson();
                    return DataRow(
                      cells: [
                        DataCell(Row(
                          children: [
                            RCheckBox(
                              value: false,
                              onChanged: (value) {},
                              width: 14,
                              height: 14,
                              border: true,
                              selectionColor: Theme.of(context).secondaryHeaderColor,
                              unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                              selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                            ),
                            SizedBox(width:14),
                            RSVGIcon(
                                imageName: "edit_icon",
                                imagePath: "svg",
                                width: 15,
                                height: 15,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
                            SizedBox(width:14),
                            RSVGIcon(
                                imageName: "copy",
                                imagePath: "svg",
                                width: 9,
                                height: 17,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
                            SizedBox(width:14),
                            RSVGIcon(
                                imageName: "deletes",
                                imagePath: "svg",
                                width: 15,
                                height: 15,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
                          ],
                        )),
                        ...rowMap.values.map((value) => DataCell(
                          RText(
                            text: value.toString(),
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                color: Theme.of(context).secondaryHeaderColor
                            ),),
                        ))
                      ],
                    );
                  }).toList(),
                )
            ),
            Padding(
              padding: const EdgeInsets.only(top:20.0,left: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top:3.0),
                    child: RCheckBox(
                      value: false,
                      onChanged: (value) {},
                      width: 14,
                      height: 14,
                      border: true,
                      selectionColor: Theme.of(context).secondaryHeaderColor,
                      unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                      selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  SizedBox(width:10),
                  RText(text: "Check all",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  SizedBox(width:28),
                  RText(
                    text: "with selected",
                    style: TextStyleTypography.typoNormalStyle12.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).secondaryHeaderColor
                    ),),
                  SizedBox(width: 14.0,),
                  Padding(
                    padding: const EdgeInsets.only(top:3.0),
                    child: RSVGIcon(
                        imageName: "browser",
                        imagePath: "svg",
                        width: 12,
                        height: 12,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),SizedBox(width:5),
                  RText(text: "Browse",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  SizedBox(width:14),
                  Padding(
                    padding: const EdgeInsets.only(top:3.0),
                    child: RSVGIcon(
                        imageName: "edit_icon",
                        imagePath: "svg",
                        width: 12,
                        height: 12,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  SizedBox(width:5),
                  RText(text: "Change",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  SizedBox(width:14),
                  Padding(
                    padding: const EdgeInsets.only(top:3.0),
                    child: RSVGIcon(
                        imageName: "deletes",
                        imagePath: "svg",
                        width: 12,
                        height: 12,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  SizedBox(width:5),
                  RText(text: "Drop",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  SizedBox(width:14),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget buildTableColumns(int i, HomeState state) {
    bool isSqlColumnSelection = state.sqlColumnSelectionNode[state.columnListMap[tableId]![i].id] ?? false;
    print("isSqlColumnSelection:::: $isSqlColumnSelection");


    return Padding(
      padding: EdgeInsets.only(left:3.0, right:3.0,top: 3.0, bottom: i ==state.columnListMap[tableId]!.length-1? 3.0 : 2.0),
      child: GestureDetector(
        onTap: (){
          _insertText("${state.columnListMap[tableId]![i].field}");
          for(int i=0; i<state.columnListMap[tableId]!.length; i++){
            context.read<HomeBloc>().add(SqlColumnSelectionEvent(state.columnListMap[tableId]![i].id!, false));
          }
          context.read<HomeBloc>().add(SqlColumnSelectionEvent(state.columnListMap[tableId]![i].id!, true));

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
                text: state.columnListMap[tableId]![i].field!,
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
        print('- ${tableModel.tableName}.${columnName}');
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
      QueryConstants.queryValidationMessage.value = "Invalid SQL:\n" + result.errors.map((e) => e.message).join("\n");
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


}


