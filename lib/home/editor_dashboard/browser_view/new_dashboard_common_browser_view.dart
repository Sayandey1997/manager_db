import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/Common/common_all/common_tooltip.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/browser_delete_popup.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart' show DynamicDataSource, browserCopy, browserEdit, browserOperationType;
import 'package:kuick_diagram/home/editor_dashboard/browser_view/new_dashboard_common_browser_shimmer.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browser_sort_key_list.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import 'package:sqlparser/sqlparser.dart' as sql;


ValueNotifier<bool> editQueryStatus = ValueNotifier<bool>(false);
class NewDashboardCommonBrowse extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;
  final void Function(String)? onEditTap;
  final void Function(String)? onCopyTap;
  const NewDashboardCommonBrowse({super.key, this.onGoTap, this.onEditTap, this.onCopyTap});

  @override
  State<NewDashboardCommonBrowse> createState() => _NewDashboardCommonBrowseState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonBrowseState extends State<NewDashboardCommonBrowse> {
  final TextEditingController _pageController = TextEditingController();
  final TextEditingController _limitController = TextEditingController();
  final TextEditingController _sortKeyController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  List<String> typeMenuArray = [
    "None"
  ];
  ValueNotifier<List<int>> pageMenuArray= ValueNotifier([]);
  ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);
  ValueNotifier<int> lineCountNotifier = ValueNotifier<int>(1);
  double _textFieldWidth = 300;  // Default width
  late HomeBloc homeBloc;

  List<BrowseData> data=[];
  late DynamicDataSource dataSource;
  List<GridColumn> columns = [];
  List<BrowseData> lastBrowserSearchData=[];
  List<BrowseData> browserData = [];
  ValueNotifier<List<BrowseData>> filteredBrowseDataNotifier = ValueNotifier<List<BrowseData>>([]);
  bool _searchListenerAttached = false;
  List<Index> lastIndexListMap=[];
  List<int> limitList = [25, 50, 100, 250, 500];

  bool isManuallyResized = false;
  // Controller to manage tooltips
  final Map<String, JustTheController> _tooltipControllers = {};
  JustTheController? _tooltipController;
  // Method to get or create a tooltip controller for a given index
  JustTheController _getTooltipController(String index) {
    return _tooltipControllers.putIfAbsent(index, () => JustTheController());
  }
  String deleteTooltipText="Delete";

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
    editQueryStatus.value=false;
    //Constants.querySectionHeight.value=200;
    // Update the line count on initial load
    lineCountNotifier.value = _calculateLines();
    QueryConstants.queryController.addListener(() {
      // Update the line count whenever the text changes
      lineCountNotifier.value = _calculateLines();
    });
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
    _sortKeyController.text="None";


    searchController.addListener(_filterSearchResults);


  }

  @override
  void dispose() {
    QueryConstants.queryController.text="Select * From ${Constants.tableName};";
    searchController.removeListener(_filterSearchResults);  // Clean up listener
    filteredBrowseDataNotifier.dispose();
    super.dispose();
  }

  void _filterSearchResults() {
    // Filter the data based on search query
    if (searchController.text.isEmpty) {
      // If search query is empty, show all items
      filteredBrowseDataNotifier.value = List.from(browserData);
    } else {
      // Filter the list based on the search query
      filteredBrowseDataNotifier.value = browserData.where((node) {
        return node.data != null && node.data
            .toString()
            .toLowerCase()
            .contains(searchController.text.toLowerCase());
      }).toList();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.color5,
      body:  BlocConsumer<ConnectivityBloc, ConnectivityState>(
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
                return  BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) =>
                    previous.isBrowseLoadingMap != current.isBrowseLoadingMap ||
                        previous.browseDataMap != current.browseDataMap,
                    builder: (context, state) {
                      if (state.isBrowseLoadingMap[Constants.tableId] == true) {
                        return NewDashboardCommonBrowseShimmer();
                      }
                      else if (state.browseDataMap!=null && state.browseDataMap.isNotEmpty && state.browseDataMap[Constants.tableId]!=null) {

                        ValueNotifier<bool> checkAll = ValueNotifier<bool>(false);
                        ValueNotifier<bool> isUncheckedRow = ValueNotifier<bool>(false);
                        checkAll.addListener(() {
                          dataSource.toggleAll(checkAll.value);
                          // If all are checked again, mark as not having any unchecked rows
                          if (checkAll.value) {
                            isUncheckedRow.value = false;
                          }
                        });


                        int totalRows = int.tryParse((state.browseDataMap[Constants.tableId]?.totalRows?.isNotEmpty ?? false)
                            ? state.browseDataMap[Constants.tableId]!.totalRows!
                            : "0") ??
                            0;

                        int selectedLimit = int.tryParse((state.browseDataMap[Constants.tableId]?.limit?.isNotEmpty ?? false)
                            ? state.browseDataMap[Constants.tableId]!.limit!
                            : "25") ??
                            25;
                        // Set pagination values
                        //int totalRows = int.parse(state.browseDataMap[Constants.tableId]!.totalRows ?? "0");
                        //int selectedLimit = int.parse(state.browseDataMap[Constants.tableId]!.limit ?? "25");

                        int totalPages = (totalRows / selectedLimit).ceil();
                        pageMenuArray.value = List.generate(totalPages, (index) => index + 1);


                        _pageController.text = (state.browseDataMap[Constants.tableId]?.page?.isNotEmpty ?? false)
                            ? state.browseDataMap[Constants.tableId]!.page??"1"
                            : "1";

                        _limitController.text = (state.browseDataMap[Constants.tableId]?.limit?.isNotEmpty ?? false)
                            ? state.browseDataMap[Constants.tableId]!.limit??"25"
                            : "25";
                        //_pageController.text = state.browseDataMap[Constants.tableId]!.page ?? "1";
                        //_limitController.text = state.browseDataMap[Constants.tableId]!.limit ?? "25";

                        // Assign new data
                        var newData = state.browseDataMap[Constants.tableId]?.data ?? [];

                        // Check if new data is different before resetting (optional optimization)
                        if (lastBrowserSearchData != newData) {
                          lastBrowserSearchData = newData;
                          browserData = List<BrowseData>.from(newData);
                          filteredBrowseDataNotifier.value = List.from(browserData);
                          searchController.text = "";
                          if (!QueryConstants.queryController.text.toLowerCase().contains("asc")) {
                            if (!QueryConstants.queryController.text.toLowerCase().contains("desc")) {
                              _sortKeyController.text = "None";
                            }
                          }
                          if (!QueryConstants.queryController.text.toLowerCase().contains("desc")) {
                            if (!QueryConstants.queryController.text.toLowerCase().contains("asc")) {
                              _sortKeyController.text = "None";
                            }
                          }
                         // _sortKeyController.text ="None";
                        }
                        // Ensure listener is added only once
                        if (!_searchListenerAttached) {
                          searchController.addListener(_filterSearchResults);
                          _searchListenerAttached = true;
                        }
                        return ValueListenableBuilder<List<BrowseData>>(
                            valueListenable: filteredBrowseDataNotifier,
                            builder: (context, filteredBrowseData, _) {
                              data = filteredBrowseData??[];
                              if (data.isNotEmpty) {
                                dataSource = DynamicDataSource(data,context,checkAll,
                                    unCheckedRow: (anyUnchecked) {
                                      isUncheckedRow.value = anyUnchecked;
                                    },
                                    onEditTap:(value){
                                      widget.onEditTap!(value);
                                    },
                                    onCopyTap:(value){
                                      widget.onCopyTap!(value);
                                    }
                                );


                                final columnNames = filteredBrowseData.first.toJson().keys;
                                columns =[
                                  GridColumn(
                                    columnName: 'action',
                                    label: Container(
                                      decoration: BoxDecoration(
                                        color: AppThemes.color1,
                                        border: Border(
                                          right: BorderSide(color: AppThemes.color4, width: 1), // Vertical divider color

                                        ),
                                      ),
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left:12.0, right:8),
                                        child: RSVGIcon(
                                          imageName: "t_icon",
                                          imagePath: "svg",
                                          width: 17,
                                          height: 17,
                                          color: AppThemes.color9
                                        ),
                                      ),
                                    ),
                                  ),
                                  ...columnNames.map((name) =>  GridColumn(
                                    columnName: name,
                                    label: Container(
                                      decoration: BoxDecoration(
                                        color: AppThemes.color1,
                                        border: Border(
                                          right: BorderSide( color: AppThemes.color4, width: 1), // Vertical divider color

                                        ),
                                      ),
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left:8.0, right:8.0),
                                        child: RText(
                                            text: name,
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                              color: AppThemes.color9
                                            ),
                                            overflow: TextOverflow.ellipsis
                                        ),
                                      ),
                                    ),
                                  )),

                                ];
                              }
                            return ValueListenableBuilder<double>(
                                valueListenable: bottomPanelHeight,
                                builder: (context, _bottomPanelHeight, _) {

                                return Stack(
                                  children: [
                                    CustomScrollView(
                                      slivers: [
                                        SliverToBoxAdapter(
                                          child: ValueListenableBuilder<bool>(
                                              valueListenable: editQueryStatus,
                                              builder: (context,_editQueryStatus,child) {
                                              return ValueListenableBuilder<double>(
                                                  valueListenable: Constants.querySectionHeight,
                                                  builder: (context,querySectionHeights,child) {
                                                    print("querySectionHeights::$querySectionHeights");
                                                    return Container(
                                                      height: _editQueryStatus?175+querySectionHeights: 135,
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Container(
                                                            width:MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                                                            decoration: BoxDecoration(
                                                              color: AppThemes.color5,
                                                              borderRadius: BorderRadius.circular(0),
                                                            ),
                                                            child: SingleChildScrollView(
                                                              scrollDirection: Axis.horizontal,
                                                              child: Padding(
                                                                padding: const EdgeInsets.only(left:12,right:12.0, top:10, bottom: 10),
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
                                                                        color: AppThemes.color9, // Custom icon color
                                                                      ),
                                                                    ),
                                                                    SizedBox(width:5.0),
                                                                    RText(
                                                                      text: "${state.browseDataMap[Constants.tableId]!.msg}",
                                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 13,
                                                                          color: AppThemes.color9
                                                                      ),
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Visibility(
                                                            visible:_editQueryStatus,
                                                            replacement: Container(
                                                              decoration: BoxDecoration(
                                                                color: AppThemes.color2,
                                                                borderRadius: BorderRadius.circular(0),
                                                              ),
                                                              child: TextField(
                                                                controller: QueryConstants.queryController,
                                                                maxLines: 1,
                                                                readOnly:true,
                                                                style: TextStyle(
                                                                    fontSize: 13,
                                                                    height: 2,
                                                                    fontWeight: FontWeight.w600
                                                                ),
                                                                decoration: InputDecoration(
                                                                  border: InputBorder.none,
                                                                  contentPadding: EdgeInsets.only(left: 12.0, right: 12.0, top:10, bottom: 10),
                                                                  isDense: true,
                                                                ),
                                                              ),
                                                            ),
                                                            child: Container(
                                                              width: MediaQuery.sizeOf(context).width,
                                                              decoration: BoxDecoration(
                                                                color: AppThemes.color6,
                                                                borderRadius: BorderRadius.circular(0),
                                                              ),
                                                              child: Padding(
                                                                padding: const EdgeInsets.only(top:10.0),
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
                                                                            padding: const EdgeInsets.only(left:12,right:0.0, top:10,),
                                                                            child: Column(
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Stack(
                                                                                  children: [
                                                                                    Container(
                                                                                      decoration: BoxDecoration(
                                                                                        color: AppThemes.canvasBg,
                                                                                        borderRadius: BorderRadius.circular(4),
                                                                                      ),
                                                                                      child: Row(
                                                                                        mainAxisSize: MainAxisSize.min,
                                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                                        children: [
                                                                                          // Line Numbers
                                                                                          ValueListenableBuilder<int>(
                                                                                            valueListenable: lineCountNotifier,
                                                                                            builder: (context, lineCount, child) {
                                                                                              return Container(
                                                                                                padding:  EdgeInsets.only(left: 16.0, top: lineCount >1?11: 16, bottom: 11),
                                                                                                child: Column(
                                                                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                                                                  children: List.generate(
                                                                                                    lineCount,
                                                                                                        (index) => Text(
                                                                                                      '${index + 1}',
                                                                                                      style: TextStyle(color: AppThemes.color8, fontSize: 12,fontWeight: FontWeight.w400, height: 2),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          ),
                                                                                          // Code Editor (TextField)
                                                                                          Expanded(
                                                                                            child: Padding(
                                                                                                padding: const EdgeInsets.only(right: 18.0, top: 3, bottom: 0),
                                                                                                child: Column(
                                                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                  children: [
                                                                                                    TextField(
                                                                                                      controller: QueryConstants.queryController,
                                                                                                      maxLines: null,  // Allow unlimited lines
                                                                                                      cursorColor: AppThemes.color9,
                                                                                                      style: TextStyle(
                                                                                                          fontSize: 12,
                                                                                                          //color: Theme.of(context).colorScheme.onPrimary,
                                                                                                          height: 2,
                                                                                                          fontWeight: FontWeight.w400
                                                                                                      ),
                                                                                                      decoration: InputDecoration(
                                                                                                        border: InputBorder.none,
                                                                                                        contentPadding: EdgeInsets.only(left: 11.0, right: 11.0, top:11, bottom: 11),
                                                                                                        constraints: BoxConstraints(
                                                                                                            minHeight: querySectionHeights
                                                                                                        ),

                                                                                                      ),
                                                                                                      /*onChanged: (value) {
                                                                                                        double basePadding = 22;
                                                                                                        int lineCount = '\n'.allMatches(value).length + 1;
                                                                                                        double lineHeight = 14 * 2; // fontSize * height multiplier
                                                                                                        double calculatedHeight = (lineCount * lineHeight)+basePadding;

                                                                                                        // Ensure minimum height of 200
                                                                                                        double newHeight = math.max(200, calculatedHeight);

                                                                                                        if (Constants.querySectionHeight.value != newHeight) {
                                                                                                          print('Height changed: ${Constants.querySectionHeight.value} → $newHeight');
                                                                                                          Constants.querySectionHeight.value = newHeight;
                                                                                                        }
                                                                                                        //_validateQuery(value);
                                                                                                      },*/
                                                                                                      onChanged: (value) {
                                                                                                        double basePadding = 22;
                                                                                                        int lineCount = '\n'.allMatches(value).length + 1;
                                                                                                        double lineHeight = 14 * 2; // fontSize * height
                                                                                                        double calculatedHeight = (lineCount * lineHeight) + basePadding;

                                                                                                        double newHeight = math.max(200, calculatedHeight);

                                                                                                        // If user dragged manually, only allow auto-grow (not shrink)
                                                                                                        if (isManuallyResized) {
                                                                                                          if (newHeight > Constants.querySectionHeight.value) {
                                                                                                            Constants.querySectionHeight.value = newHeight;
                                                                                                          }
                                                                                                        } else {
                                                                                                          Constants.querySectionHeight.value = newHeight;
                                                                                                        }
                                                                                                      },




                                                                                                    ),
                                                                                                  ],
                                                                                                )
                                                                                            ),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                    ValueListenableBuilder<int>(
                                                                                      valueListenable: lineCountNotifier,
                                                                                      builder: (context, lineNo, child) {
                                                                                        return Positioned(
                                                                                          right:0,
                                                                                          bottom:0,
                                                                                          child: GestureDetector(
                                                                                            onVerticalDragUpdate: (details) {
                                                                                              isManuallyResized = true;
                                                                                              double basePadding = 22;
                                                                                              double lineHeight = 14 * 2; // fontSize * height
                                                                                              double calculatedHeight = (lineNo * lineHeight) + basePadding;

                                                                                              // Update height while dragging
                                                                                              double newHeight = Constants.querySectionHeight.value +
                                                                                                  details.primaryDelta!;
                                                                                              newHeight = newHeight.clamp(
                                                                                                  200,
                                                                                                  MediaQuery.sizeOf(context).height -
                                                                                                      100); // Min 100px, Max 500px

                                                                                              if(newHeight>calculatedHeight){
                                                                                                Constants.querySectionHeight.value = newHeight;
                                                                                              }

                                                                                            },
                                                                                            onVerticalDragEnd: (_) {
                                                                                              Future.delayed(Duration(milliseconds: 500), () {
                                                                                                isManuallyResized = false;
                                                                                              });
                                                                                            },

                                                                                            child: RSVGIcon(
                                                                                              imageName: "left_angle_triangle",
                                                                                              imagePath: "svg",
                                                                                              height: 14.0,
                                                                                              width: 12.0,
                                                                                              color: AppThemes.color4, // Custom icon color
                                                                                            ),
                                                                                          ),
                                                                                        );
                                                                                      }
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
                                                                                      child: Row(
                                                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                                        mainAxisSize: MainAxisSize.min,
                                                                                        children: [
                                                                                          HoverBuilder(
                                                                                            builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Select*",
                                                                                                height: 31,
                                                                                                width: 82,
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                  fontWeight: FontWeight.w400,
                                                                                                  color: isHover? AppThemes.color9 :AppThemes.color8,
                                                                                                ),
                                                                                                onPressed: () {
                                                                                                  var text=QueryConstants.queryController.text;
                                                                                                  QueryConstants.queryController.text=text+"Select *";
                                                                                                },
                                                                                                decoration: BoxDecoration(
                                                                                                  border: Border.all(
                                                                                                    color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                  ),
                                                                                                  borderRadius: BorderRadius.circular(4.0),
                                                                                                ),
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          SizedBox(width: 8,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Select",
                                                                                                height: 31,
                                                                                                width: 76,
                                                                                                decoration: BoxDecoration(
                                                                                                  border: Border.all(
                                                                                                      color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                  ),
                                                                                                  borderRadius: BorderRadius.circular(4.0),
                                                                                                ),
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                  fontWeight: FontWeight.w400,
                                                                                                  color:  isHover? AppThemes.color9 : AppThemes.color8
                                                                                                ),
                                                                                                onPressed: () {
                                                                                                  var text=QueryConstants.queryController.text;
                                                                                                  QueryConstants.queryController.text=text+"Select";
                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          SizedBox(width: 8,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Insert",
                                                                                                height: 31,
                                                                                                width: 73,
                                                                                                decoration: BoxDecoration(
                                                                                                  border: Border.all(
                                                                                                      color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                  ),
                                                                                                  borderRadius: BorderRadius.circular(4.0),
                                                                                                ),
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                    fontWeight: FontWeight.w400,
                                                                                                    color:  isHover? AppThemes.color9 : AppThemes.color8
                                                                                                ),
                                                                                                onPressed: () {
                                                                                                  var text=QueryConstants.queryController.text;
                                                                                                  QueryConstants.queryController.text=text+"Insert";
                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          SizedBox(width: 8,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Update",
                                                                                                height: 31,
                                                                                                width: 82,
                                                                                                decoration: BoxDecoration(
                                                                                                  border: Border.all(
                                                                                                      color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                  ),
                                                                                                  borderRadius: BorderRadius.circular(4.0),
                                                                                                ),
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                    fontWeight: FontWeight.w400,
                                                                                                    color:  isHover? AppThemes.color9 : AppThemes.color8
                                                                                                ),
                                                                                                onPressed: () {
                                                                                                  var text=QueryConstants.queryController.text;
                                                                                                  QueryConstants.queryController.text=text+"Update";
                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          SizedBox(width: 8,),

                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Delete",
                                                                                                height: 31,
                                                                                                width: 82,
                                                                                                decoration: BoxDecoration(
                                                                                                  border: Border.all(
                                                                                                      color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                  ),
                                                                                                  borderRadius: BorderRadius.circular(4.0),
                                                                                                ),
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                    fontWeight: FontWeight.w400,
                                                                                                    color:  isHover? AppThemes.color9 : AppThemes.color8
                                                                                                ),
                                                                                                onPressed: () {
                                                                                                  var text=QueryConstants.queryController.text;
                                                                                                  QueryConstants.queryController.text=text+"Delete";
                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          SizedBox(width: 8,),

                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Where",
                                                                                                height: 31,
                                                                                                width: 70,
                                                                                                decoration: BoxDecoration(
                                                                                                  border: Border.all(
                                                                                                      color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                  ),
                                                                                                  borderRadius: BorderRadius.circular(4.0),
                                                                                                ),
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                    fontWeight: FontWeight.w400,
                                                                                                    color:  isHover? AppThemes.color9 : AppThemes.color8
                                                                                                ),
                                                                                                onPressed: () {
                                                                                                  _insertText("Where");
                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          SizedBox(width: 8,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "From",
                                                                                                height: 31,
                                                                                                width: 70,
                                                                                                decoration: BoxDecoration(
                                                                                                  border: Border.all(
                                                                                                      color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                  ),
                                                                                                  borderRadius: BorderRadius.circular(4.0),
                                                                                                ),
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                    fontWeight: FontWeight.w400,
                                                                                                    color:  isHover? AppThemes.color9 : AppThemes.color8
                                                                                                ),
                                                                                                onPressed: () {
                                                                                                  _insertText("From");
                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          SizedBox(width: 8,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Table",
                                                                                                height: 31,
                                                                                                width: 70,
                                                                                                decoration: BoxDecoration(
                                                                                                  border: Border.all(
                                                                                                      color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                  ),
                                                                                                  borderRadius: BorderRadius.circular(4.0),
                                                                                                ),
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                    fontWeight: FontWeight.w400,
                                                                                                    color:  isHover? AppThemes.color9 : AppThemes.color8
                                                                                                ),
                                                                                                onPressed: () {
                                                                                                  _insertText("${Constants.tableName}");
                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          /*SizedBox(width: 5,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Get auto-saved query",
                                                                                                height: 31,
                                                                                                width: 165,
                                                                                                bgColor: isHover? AppThemes.color7 : AppThemes.color5,
                                                                                                color: AppThemes.color5,
                                                                                                borderRadius: 4.0,
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                  fontWeight: FontWeight.w400,
                                                                                                  color: AppThemes.color9,
                                                                                                ),
                                                                                                onPressed: () {

                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),*/
                                                                                          SizedBox(width: 8,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return InkWell(
                                                                                                onTap:(){
                                                                                                  QueryConstants.queryController.text="";
                                                                                                  // _validateQuery(QueryConstants.queryController.text);
                                                                                                },
                                                                                                onHover: (isHovered) {
                                                                                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                                                                                    final controller = _getTooltipController("tooltip_length_delete");

                                                                                                    try {
                                                                                                      if (isHovered) {
                                                                                                        if (_tooltipController != null && _tooltipController != controller) {
                                                                                                          try {
                                                                                                            _tooltipController?.hideTooltip();
                                                                                                          } catch (_) {
                                                                                                            // Ignore if previous tooltip wasn't ready
                                                                                                          }
                                                                                                        }
                                                                                                        controller.showTooltip();
                                                                                                        _tooltipController = controller;
                                                                                                      } else {
                                                                                                        controller.hideTooltip();
                                                                                                        if (_tooltipController == controller) {
                                                                                                          _tooltipController = null;
                                                                                                        }
                                                                                                      }
                                                                                                    } catch (e) {
                                                                                                      // Tooltip hasn't been attached yet — ignore
                                                                                                    }
                                                                                                  });
                                                                                                },
                                                                                                child: CommonToolTip(
                                                                                                  key: ValueKey('tooltip_length_delete'),
                                                                                                  controller: _getTooltipController("tooltip_length_delete"),
                                                                                                  backgroundColor: AppThemes.color4,
                                                                                                  text: deleteTooltipText,
                                                                                                  preferredDirection: AxisDirection.up,
                                                                                                  borderRadius: BorderRadius.circular(10),
                                                                                                  elevation: 0.0,
                                                                                                  boxShadow: [],
                                                                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                    fontWeight: FontWeight.w400,
                                                                                                    color: AppThemes.color9,
                                                                                                  ),
                                                                                                  child: Container(
                                                                                                    height:30,
                                                                                                    width: 32,
                                                                                                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                                                                                                    decoration: BoxDecoration(
                                                                                                      border: Border.all(
                                                                                                          color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                                                                      ),
                                                                                                      borderRadius: BorderRadius.circular(4.0),
                                                                                                    ),
                                                                                                    child: RSVGIcon(
                                                                                                      imageName: "deletes",
                                                                                                      imagePath: "svg",
                                                                                                      height: 14.0,
                                                                                                      width: 12.0,
                                                                                                      color: isHover? AppThemes.fixColor2 : AppThemes.color8, // Custom icon color
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            }
                                                                                          ),
                                                                                          /*SizedBox(width: 5,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return Container(
                                                                                                height:30,
                                                                                                width: 32,
                                                                                                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                                                                decoration: BoxDecoration(
                                                                                                  color: isHover? AppThemes.color7 : AppThemes.color5,
                                                                                                  borderRadius: BorderRadius.circular(4),
                                                                                                ),
                                                                                                child: RSVGIcon(
                                                                                                  imageName: "clear",
                                                                                                  imagePath: "svg",
                                                                                                  height: 14.0,
                                                                                                  width: 12.0,
                                                                                                  color: AppThemes.color9, // Custom icon color
                                                                                                ),
                                                                                              );
                                                                                            }
                                                                                          ),*/
                                                                                          SizedBox(width: 8,),
                                                                                          BlocBuilder<HomeBloc, HomeState>(
                                                                                              buildWhen: (previous, current) =>
                                                                                              previous.isBrowseLoadingMap != current.isBrowseLoadingMap ||
                                                                                                  previous.browseDataMap != current.browseDataMap,
                                                                                              builder: (context, state) {
                                                                                                final isLoading = state.isBrowseLoadingMap[Constants.tableId] ?? false;
                                                                                                return isLoading?
                                                                                                RContainer(
                                                                                                    height: 30,
                                                                                                    width: 57,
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
                                                                                                        valueColor: AlwaysStoppedAnimation<Color>(AppThemes.notificationCountColor),
                                                                                                      ),
                                                                                                    )
                                                                                                ):
                                                                                                HoverBuilder(
                                                                                                    builder: (isHover) {
                                                                                                    return RContainerButton(
                                                                                                      innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                                                                      text: "Go",
                                                                                                      height: 30,
                                                                                                      width: 57,
                                                                                                      bgColor:  isHover? AppThemes.blueHoverColor : AppThemes.fixColor3,
                                                                                                      borderRadius: 4.0,
                                                                                                      isIconSvg: false,
                                                                                                      svgIconLeft: Padding(
                                                                                                        padding: const EdgeInsets.only(left:5.0),
                                                                                                        child: RSVGIcon(
                                                                                                          imageName: "contact_plus",
                                                                                                          imagePath: "svg",
                                                                                                          color:AppThemes.fixColor1,
                                                                                                          height: 15,
                                                                                                          width: 15,
                                                                                                        ),
                                                                                                      ),
                                                                                                      textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                          fontWeight: FontWeight.w400,
                                                                                                          color: AppThemes.fixColor1
                                                                                                      ),
                                                                                                      onPressed: () {
                                                                                                        //_validateQuery(QueryConstants.queryController.text);
                                                                                                        homeBloc.add(
                                                                                                          BrowseDataEvent(params: {
                                                                                                            "inputData": {
                                                                                                              "db_name": Constants.dbName,
                                                                                                              "table_name": Constants.tableName,
                                                                                                              "table_id": Constants.tableId,
                                                                                                              "limit": _limitController.text,
                                                                                                              "page": _pageController.text,
                                                                                                              "custom_query": QueryConstants.queryController.text,
                                                                                                            }
                                                                                                          }),
                                                                                                        );

                                                                                                      },
                                                                                                    );
                                                                                                  }
                                                                                                );
                                                                                              }
                                                                                          ),
                                                                                        ],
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
                                                                              padding: const EdgeInsets.only(left:18.0, right:12, top: 10),
                                                                              child: Container(
                                                                                constraints: BoxConstraints(
                                                                                  minHeight: 35,
                                                                                  maxHeight: querySectionHeights,
                                                                                ),
                                                                                decoration: BoxDecoration(
                                                                                  color: AppThemes.canvasBg,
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
                                                                                              return sqlColumnSelectionState.columnListMap[Constants.tableId]==null?
                                                                                              Container():
                                                                                              Column(
                                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                children: [
                                                                                                  for (int i = 0; i < sqlColumnSelectionState.columnListMap[Constants.tableId]!.length; i++) ...[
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
                                                          ),
                                                          Container(
                                                            width:double.infinity,
                                                            decoration: BoxDecoration(
                                                              color: AppThemes.color5,
                                                            ),
                                                            child: SingleChildScrollView(
                                                              scrollDirection: Axis.horizontal,
                                                              child: Padding(
                                                                padding: const EdgeInsets.only(left:12.0, right:12.0, top: 8.0, bottom: 8.0),
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                   /* Padding(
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
                                                                    ),*/
                                                                    RText(text: " [ ",
                                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 13,
                                                                          color: AppThemes.color9
                                                                      ),
                                                                    ),
                                                                    InkWell(
                                                                      onTap:(){
                                                                        editQueryStatus.value=true;
                                                                        //Constants.querySectionHeight.value=200;
                                                                      },
                                                                      child: RText(text: "Edit",
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                            fontWeight: FontWeight.w500,
                                                                            fontSize: 13,
                                                                            color: AppThemes.appBlueColor
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    RText(text: " ]",
                                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 13,
                                                                          color: AppThemes.color9
                                                                      ),
                                                                    ),
                                                                    SizedBox(width:14),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }
                                              );
                                            }
                                          ),
                                        ),
                                        SliverPersistentHeader(
                                          pinned: true,
                                          delegate: StickyTableDelegate(
                                            height: MediaQuery.of(context).size.height,
                                            child: filteredBrowseData !=null && filteredBrowseData.isNotEmpty?
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                    height: _bottomPanelHeight-95,
                                                    width: MediaQuery.of(context).size.width,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color4,
                                                    ),
                                                    child:Padding(
                                                      padding: const EdgeInsets.only(right:6.0),
                                                      child: RepaintBoundary(
                                                        child: SfDataGrid(
                                                          allowEditing: true,
                                                          selectionMode: SelectionMode.single,
                                                          navigationMode: GridNavigationMode.cell,
                                                          editingGestureType: EditingGestureType.doubleTap,
                                                          showVerticalScrollbar: true,
                                                          showHorizontalScrollbar: true,
                                                          source: dataSource,
                                                          columns: columns,
                                                          columnWidthMode: ColumnWidthMode.auto,
                                                          gridLinesVisibility: GridLinesVisibility.none,
                                                          headerGridLinesVisibility: GridLinesVisibility.none,
                                                          rowHeight: 35,
                                                          headerRowHeight: 35,
                                                        ),
                                                      ),
                                                    )

                                                ),
                                              ],
                                            ):
                                            SizedBox(
                                              width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                                              child: Padding(
                                                padding: const EdgeInsets.only(top: 100.0),
                                                child: Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    RSVGIcon(
                                                      imageName: "no_data_found",
                                                      imagePath: "svg",
                                                      width: 245,
                                                      height: 150,
                                                      color: AppThemes.color8
                                                    ),
                                                    const SizedBox(height: 20),
                                                    RText(
                                                      text: "No Data Found",
                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w400,
                                                        fontSize: 14,
                                                        color: AppThemes.color8
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            )
                                          ),
                                        ),
                                      ],
                                    ),

                                    newData !=null && newData.isNotEmpty?
                                    Positioned(
                                      bottom: 0.0,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                            decoration: BoxDecoration(
                                              color: AppThemes.color5,
                                            ),
                                            child: ScrollConfiguration(
                                              behavior: MyCustomScrollBehavior(),
                                              child: SingleChildScrollView(
                                                  scrollDirection: Axis.horizontal,
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(top:13.0,bottom:13,left: 12,right: 12),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        ValueListenableBuilder<bool>(
                                                          valueListenable: checkAll,
                                                          builder: (context, checkAlls, _) {
                                                            return ValueListenableBuilder<bool>(
                                                                valueListenable: isUncheckedRow,
                                                                builder: (context, isUncheckedRows, _) {
                                                                  final checkboxValue = checkAlls && !isUncheckedRows;
                                                                  return Row(
                                                                    children: [
                                                                      RCheckBox(
                                                                        value: checkboxValue,
                                                                        onChanged: (value) {
                                                                          checkAll.value = value ?? false;
                                                                        },
                                                                        width: 14,
                                                                        height: 14,
                                                                        border: true,
                                                                        selectionColor: AppThemes.fixColor3,
                                                                        unSelectionBorderColor: AppThemes.color9,
                                                                        selectionTickColor: AppThemes.fixColor1,
                                                                        label: "Check all",
                                                                        labelStyle: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 13,
                                                                          color: AppThemes.color9
                                                                        ),
                                                                        labelSpacing: 10,
                                                                      ),
                                                                    ],
                                                                  );
                                                                }
                                                            );
                                                          },
                                                        ),

                                                        SizedBox(width:28),
                                                        RText(
                                                          text: "with selected",
                                                          style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                              fontWeight: FontWeight.w400,
                                                              color: AppThemes.color8
                                                          ),),
                                                        SizedBox(width: 14.0,),
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 3.0),
                                                          child: InkWell(
                                                            onTap: () {
                                                              final selectedRows = dataSource.rowChecked.entries
                                                                  .where((entry) => entry.value)
                                                                  .map((entry) => entry.key)
                                                                  .toList();
                                                              final selectedData = selectedRows.map((row) {
                                                                return row.getCells().first.value as BrowseData;
                                                              }).toList();

                                                              if (selectedData.isEmpty) {
                                                                showToastMessage(ctx!, false, "Please select atleast one table record!");
                                                              }
                                                              else{
                                                                final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                final homeState = homeBloc.state;
                                                                final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
                                                                if(primaryKeyList.isEmpty){
                                                                  showToastMessage(ctx!, false, "Current selection does not contain a unique column. Grid edit features are not available. ");
                                                                }else{
                                                                  browserOperationType = "edit";
                                                                  browserEdit = true;
                                                                  widget.onEditTap!("edit");

                                                                  final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                  final homeState = homeBloc.state;
                                                                  final columns = List<Columns>.from(
                                                                    homeState.columnListMap[Constants.tableId] ?? [],
                                                                  );

                                                                  // ✅ Correctly group inserts per row
                                                                  final List<List<NewDashboardInsertDataModel>> newDashboardAllInsertList = [];

                                                                  for (final browseData in selectedData) {
                                                                    final List<NewDashboardInsertDataModel> newDashboardInsertList = [];

                                                                    for (final column in columns) {
                                                                      final insertModel = NewDashboardInsertDataModel(
                                                                        column: column.name,
                                                                        type: column.type,
                                                                        isNull: "No",
                                                                        value: browseData.toJson()[column.name]?.toString() ?? "",
                                                                      );
                                                                      newDashboardInsertList.add(insertModel);
                                                                    }

                                                                    newDashboardAllInsertList.add(newDashboardInsertList);
                                                                  }

                                                                  BlocProvider.of<HomeBloc>(context).add(
                                                                    NewDashboardInsertListEvent(params: newDashboardAllInsertList),
                                                                  );
                                                                }


                                                              }
                                                            },
                                                            child: Row(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                              children: [
                                                                RSVGIcon(
                                                                  imageName: "edit_icon",
                                                                  imagePath: "svg",
                                                                  width: 12,
                                                                  height: 12,
                                                                  color: AppThemes.color9
                                                                ),
                                                                SizedBox(width:5),
                                                                RText(text: "Edit",
                                                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: 13,
                                                                      color: AppThemes.color9
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),

                                                        SizedBox(width:14),

                                                        Padding(
                                                          padding: const EdgeInsets.only(top:3.0),
                                                          child: InkWell(
                                                            onTap: (){
                                                              final selectedRows = dataSource.rowChecked.entries
                                                                  .where((entry) => entry.value)
                                                                  .map((entry) => entry.key)
                                                                  .toList();
                                                              final selectedData = selectedRows.map((row) {
                                                                return row.getCells().first.value as BrowseData;
                                                              }).toList();

                                                              if (selectedData.isEmpty) {
                                                                showToastMessage(ctx!, false, "Please select atleast one table record!");
                                                              }else{
                                                                final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                final homeState = homeBloc.state;
                                                                final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
                                                                if(primaryKeyList.isEmpty){
                                                                  showToastMessage(ctx!, false, "Current selection does not contain a unique column. Grid copy features are not available. ");
                                                                }else{
                                                                  browserOperationType = "copy";
                                                                  browserCopy = true;
                                                                  widget.onCopyTap!("copy");

                                                                  final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                  final homeState = homeBloc.state;
                                                                  final columns = List<Columns>.from(
                                                                    homeState.columnListMap[Constants.tableId] ?? [],
                                                                  );

                                                                  // ✅ Correctly group inserts per row
                                                                  final List<List<NewDashboardInsertDataModel>> newDashboardAllInsertList = [];

                                                                  for (final browseData in selectedData) {
                                                                    final List<NewDashboardInsertDataModel> newDashboardInsertList = [];

                                                                    for (final column in columns) {
                                                                      final insertModel = NewDashboardInsertDataModel(
                                                                        column: column.name,
                                                                        type: column.type,
                                                                        isNull: "No",
                                                                        value: browseData.toJson()[column.name]?.toString() ?? "",
                                                                      );
                                                                      newDashboardInsertList.add(insertModel);
                                                                    }

                                                                    newDashboardAllInsertList.add(newDashboardInsertList);
                                                                  }

                                                                  BlocProvider.of<HomeBloc>(context).add(
                                                                    NewDashboardInsertListEvent(params: newDashboardAllInsertList),
                                                                  );
                                                                }
                                                              }
                                                            },
                                                            child: Row(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                              children: [
                                                                RSVGIcon(
                                                                    imageName: "copy_icon",
                                                                    imagePath: "svg",
                                                                    width: 12,
                                                                    height: 12,
                                                                    color: AppThemes.color9
                                                                ),
                                                                SizedBox(width:5),
                                                                RText(text: "copy",
                                                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: 13,
                                                                      color: AppThemes.color9
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),

                                                        SizedBox(width:14),

                                                        Padding(
                                                          padding: const EdgeInsets.only(top:3.0),
                                                          child: InkWell(
                                                            onTap: (){
                                                              final selectedRows = dataSource.rowChecked.entries
                                                                  .where((entry) => entry.value)
                                                                  .map((entry) => entry.key)
                                                                  .toList();
                                                              final selectedData = selectedRows.map((row) {
                                                                return row.getCells().first.value as BrowseData;
                                                              }).toList();

                                                              if (selectedData.isEmpty) {
                                                                showToastMessage(ctx!, false, "Please select atleast one table record!");
                                                              }
                                                              else{
                                                                final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                final homeState = homeBloc.state;
                                                                final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
                                                                if(primaryKeyList.isEmpty){
                                                                  showToastMessage(ctx!, false, "Current selection does not contain a unique column. Grid copy features are not available. ");
                                                                }else{
                                                                  showDialog(
                                                                    context: context,
                                                                    builder: (BuildContext context) {
                                                                      return BlocListener<HomeBloc, HomeState>(
                                                                        listenWhen: (previous, current) =>
                                                                        (previous.isBrowseLoadingMap[Constants.tableId] ?? false) && !(current.isBrowseLoadingMap[Constants.tableId] ?? false),
                                                                        listener: (context, state) {Navigator.pop(context);},
                                                                        child: BrowserDeletePopup(
                                                                            onCancelTap: () {
                                                                              Navigator.pop(context);
                                                                            },
                                                                            onDeleteTap: () {
                                                                              final selectedRows = dataSource.rowChecked.entries
                                                                                  .where((entry) => entry.value)
                                                                                  .map((entry) => entry.key)
                                                                                  .toList();

                                                                              final selectedData = selectedRows.map((row) {
                                                                                return row.getCells().first.value as BrowseData;
                                                                              }).toList();

                                                                              if (selectedData.isEmpty) return;

                                                                              final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                              final homeState = homeBloc.state;

                                                                              final columns = List<Columns>.from(
                                                                                homeState.columnListMap[Constants.tableId] ?? [],
                                                                              );
                                                                              final primaryKeyList = List<PrimaryKeys>.from(
                                                                                homeState.primaryKeyListMap[Constants.tableId] ?? [],
                                                                              );

                                                                              // Build the list of insert models grouped per row
                                                                              final List<List<NewDashboardInsertDataModel>> newDashboardAllInsertList = selectedData.map((browseData) {
                                                                                return columns.map((column) {
                                                                                  return NewDashboardInsertDataModel(
                                                                                    column: column.name,
                                                                                    type: column.type,
                                                                                    isNull: "No",
                                                                                    value: browseData.toJson()[column.name]?.toString() ?? "",
                                                                                  );
                                                                                }).toList();
                                                                              }).toList();

                                                                              // Get the primary key column name
                                                                              final primaryKeyColumn = primaryKeyList.isNotEmpty
                                                                                  ? primaryKeyList[0].columnName
                                                                                  : "";

                                                                              // Extract primary key value from each row
                                                                              final List<Map<String?, String?>> tableRecords = newDashboardAllInsertList.map((rowData) {
                                                                                final pkModel = rowData.firstWhere(
                                                                                      (element) => element.column == primaryKeyColumn,
                                                                                  orElse: () => NewDashboardInsertDataModel(
                                                                                    column: primaryKeyColumn,
                                                                                    type: '',
                                                                                    isNull: "Yes",
                                                                                    value: '',
                                                                                  ),
                                                                                );
                                                                                return {primaryKeyColumn: pkModel.value};
                                                                              }).toList();

                                                                              print("tableRecords: $tableRecords");

                                                                              // Trigger the delete event
                                                                              homeBloc.add(BrowserDeleteEvent(params: {
                                                                                "inputData": {
                                                                                  "db_name": Constants.dbName,
                                                                                  "table_name": Constants.tableName,
                                                                                  "table_id": Constants.tableId,
                                                                                  "primary_key_column": primaryKeyColumn,
                                                                                  "table_records": tableRecords,
                                                                                }
                                                                              }));
                                                                            }


                                                                        ),
                                                                      );
                                                                    },
                                                                  );
                                                                }

                                                              }

                                                            },
                                                            child: Row(
                                                              children: [
                                                                RSVGIcon(
                                                                    imageName: "deletes",
                                                                    imagePath: "svg",
                                                                    width: 12,
                                                                    height: 12,
                                                                    color: AppThemes.color9
                                                                ),
                                                                SizedBox(width:5),
                                                                RText(text: "Delete",
                                                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: 13,
                                                                      color: AppThemes.color9
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),

                                                        SizedBox(width:14),

                                                        Padding(
                                                          padding: const EdgeInsets.only(top:3.0),
                                                          child: InkWell(
                                                            onTap: (){
                                                                homeBloc.add(ExportDatabaseEvent(
                                                                    params: {
                                                                      "inputData": {
                                                                        "db_name": Constants.dbName,
                                                                        "export_format": "sql"
                                                                      }

                                                                    }
                                                                )
                                                              );
                                                            },
                                                            child: Row(
                                                              children: [
                                                                RSVGIcon(
                                                                    imageName: "export",
                                                                    imagePath: "svg",
                                                                    width: 12,
                                                                    height: 12,
                                                                    color: AppThemes.color9
                                                                ),
                                                                SizedBox(width:5),
                                                                RText(text: "Export",
                                                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: 13,
                                                                      color: AppThemes.color9
                                                                  ),
                                                                ),
                                                              ],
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
                                          /*Container(
                                            width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                            height:0.5,
                                            decoration: BoxDecoration(
                                              color: AppThemes.color8,
                                            ),
                                          ),*/
                                          Container(
                                            width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                            decoration: BoxDecoration(
                                              color: AppThemes.color5,
                                            ),
                                            child: ScrollConfiguration(
                                              behavior: MyCustomScrollBehavior(),
                                              child: SingleChildScrollView(
                                                  scrollDirection: Axis.horizontal,
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(top:11.0,bottom:11,left: 12),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        ValueListenableBuilder<List<int>>(
                                                            valueListenable: pageMenuArray,
                                                            builder: (context, pages, child) {
                                                              return Row(
                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  int.parse(_pageController.text) < 2 ?
                                                                  Container():
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(left:0,top:2.0),
                                                                    child: InkWell(
                                                                      onTap: (){
                                                                        var pageNo=1;
                                                                        _pageController.text =pageNo.toString();
                                                                        //_sortKeyController.text="None";
                                                                        homeBloc.add(
                                                                          BrowseDataEvent(params: {
                                                                            "inputData": {
                                                                              "db_name": Constants.dbName,
                                                                              "table_name": Constants.tableName,
                                                                              "table_id": Constants.tableId,
                                                                              "limit": _limitController.text,
                                                                              "page": _pageController.text,
                                                                              "custom_query": QueryConstants.queryController.text.isEmpty ? "Select * From ${Constants.tableName};" : QueryConstants.queryController.text,
                                                                            }
                                                                          }),
                                                                        );
                                                                      },
                                                                      child: RText(text: "<<",
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                            fontWeight: FontWeight.w400,
                                                                            fontSize: 13,
                                                                            color: AppThemes.color8
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  int.parse(_pageController.text) < 2 ?
                                                                  Container():
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(left:10,top:2.0,right: 10),
                                                                    child: InkWell(
                                                                      onTap: (){
                                                                        var pageNo=int.parse(_pageController.text)>1?int.parse(_pageController.text)-1:1;
                                                                        _pageController.text =pageNo.toString();
                                                                        //_sortKeyController.text="None";
                                                                        homeBloc.add(
                                                                          BrowseDataEvent(params: {
                                                                            "inputData": {
                                                                              "db_name": Constants.dbName,
                                                                              "table_name": Constants.tableName,
                                                                              "table_id": Constants.tableId,
                                                                              "limit": _limitController.text,
                                                                              "page": _pageController.text,
                                                                              "custom_query": QueryConstants.queryController.text.isEmpty ? "Select * From ${Constants.tableName};" : QueryConstants.queryController.text,
                                                                            }
                                                                          }),
                                                                        );
                                                                      },
                                                                      child: RText(text: "<",
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                            fontWeight: FontWeight.w400,
                                                                            fontSize: 13,
                                                                            color: AppThemes.color8
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  RPopupMenuButton(
                                                                    tooltip: "",
                                                                    constraints: BoxConstraints.tightFor(width: 60),
                                                                    padding: EdgeInsets.zero,
                                                                    backgroundColor: AppThemes.canvasBg,
                                                                    shape: RoundedRectangleBorder(
                                                                      borderRadius: BorderRadius.circular(4.0),
                                                                      side: BorderSide(
                                                                        color: AppThemes.color4, width: 0.8,
                                                                      ),
                                                                    ),
                                                                    onTap: List.generate(pages.length, (selectedIndex) {
                                                                      return () {
                                                                        // Handle your selected index here
                                                                        _pageController.text = pages[selectedIndex].toString();
                                                                        //_sortKeyController.text="None";
                                                                        Future.delayed(Duration(milliseconds: 300), () async {
                                                                          homeBloc.add(
                                                                            BrowseDataEvent(params: {
                                                                              "inputData": {
                                                                                "db_name": Constants.dbName,
                                                                                "table_name": Constants.tableName,
                                                                                "table_id": Constants.tableId,
                                                                                "limit": _limitController.text,
                                                                                "page": _pageController.text,
                                                                                "custom_query": QueryConstants.queryController.text.isEmpty ? "Select * From ${Constants.tableName};" : QueryConstants.queryController.text,
                                                                              }
                                                                            }),
                                                                          );
                                                                        });
                                                                      };
                                                                    }),
                                                                    children: List.generate(pages.length, (index) {
                                                                      return Container(
                                                                        width: double.infinity,
                                                                        alignment: Alignment.centerLeft,
                                                                        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                                        child: ScrollConfiguration(
                                                                          behavior: MyCustomScrollBehavior(),
                                                                          child: SingleChildScrollView(
                                                                            scrollDirection: Axis.horizontal,
                                                                            child: Row(
                                                                              children: [
                                                                                Text(
                                                                                  pages[index].toString(),
                                                                                  style: TextStyle(
                                                                                      fontSize: 10,
                                                                                      fontWeight: FontWeight.w400,
                                                                                      color: AppThemes.color9
                                                                                  ),
                                                                                  textAlign: TextAlign.left,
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
                                                                            controller: _pageController,
                                                                            maxLines: 100,
                                                                            labelText: '',
                                                                            isEndContainerShow: true,
                                                                            height: 25,
                                                                            width: 56,
                                                                            contentPadding: const EdgeInsets.only(
                                                                                left: 8.0, top: 4.0, right: 4, bottom: 4),
                                                                            enabled: true,
                                                                            textColor: AppThemes.color9,
                                                                            bgColor: AppThemes.canvasBg,
                                                                            isSetting: true,
                                                                            textFieldDecorationFilled: true,
                                                                            hintTextColor: AppThemes.color8,
                                                                            borderColor: isHovered? AppThemes.blueHoverColor :  ColorConstants.transparent,
                                                                            focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                            borderType: BorderType.Default,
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
                                                                                  height: 10.0,
                                                                                  width: 10.0,
                                                                                  color: AppThemes.color8,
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
                                                                  int.parse(_pageController.text) >= pages.length ?
                                                                  Container():
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(left:10,top:2.0),
                                                                    child: InkWell(
                                                                      onTap: (){
                                                                        var pageNo=int.parse(_pageController.text)>=pages.length ?
                                                                        pages.length : int.parse(_pageController.text)+1;
                                                                        _pageController.text =pageNo.toString();
                                                                        //_sortKeyController.text="None";
                                                                        homeBloc.add(
                                                                          BrowseDataEvent(params: {
                                                                            "inputData": {
                                                                              "db_name": Constants.dbName,
                                                                              "table_name": Constants.tableName,
                                                                              "table_id": Constants.tableId,
                                                                              "limit": _limitController.text,
                                                                              "page": _pageController.text,
                                                                              "custom_query": QueryConstants.queryController.text.isEmpty ? "Select * From ${Constants.tableName};" : QueryConstants.queryController.text,
                                                                            }
                                                                          }),
                                                                        );
                                                                      },
                                                                      child: RText(text: ">",
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                            fontWeight: FontWeight.w400,
                                                                            fontSize: 13,
                                                                            color: AppThemes.color8
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  int.parse(_pageController.text) >= pages.length ?
                                                                  Container():
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(left:10,top:2.0),
                                                                    child: InkWell(
                                                                      onTap: (){
                                                                        var pageNo=pages.length;
                                                                        _pageController.text =pageNo.toString();
                                                                        //_sortKeyController.text="None";
                                                                        homeBloc.add(
                                                                          BrowseDataEvent(params: {
                                                                            "inputData": {
                                                                              "db_name": Constants.dbName,
                                                                              "table_name": Constants.tableName,
                                                                              "table_id": Constants.tableId,
                                                                              "limit": _limitController.text,
                                                                              "page": _pageController.text,
                                                                              "custom_query": QueryConstants.queryController.text.isEmpty ? "Select * From ${Constants.tableName};" : QueryConstants.queryController.text,
                                                                            }
                                                                          }),
                                                                        );
                                                                      },
                                                                      child: RText(text: ">>",
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                            fontWeight: FontWeight.w400,
                                                                            fontSize: 13,
                                                                            color: AppThemes.color8
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              );
                                                            }
                                                        ),
                                                        SizedBox(width:27),
                                                        Padding(
                                                          padding: const EdgeInsets.only(top:2.0),
                                                          child: RText(text: "Number of rows",
                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 13,
                                                                color: AppThemes.color9
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(width:10),
                                                        RPopupMenuButton(
                                                          tooltip: "",
                                                          constraints: BoxConstraints.tightFor(width: 60),
                                                          padding: EdgeInsets.zero,
                                                          backgroundColor: AppThemes.canvasBg,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(4.0),
                                                            side: BorderSide(
                                                              color: AppThemes.color4, width: 0.8,
                                                            ),
                                                          ),
                                                          onTap: List.generate(limitList.length, (selectedIndex) {
                                                            return () {
                                                              // Handle your selected index here

                                                              var pageNo = 1;
                                                              pageNo = (totalRows ~/ limitList[selectedIndex])+1;
                                                              _limitController.text=limitList[selectedIndex].toString();
                                                              _pageController.text =pageNo.toString();
                                                             // _sortKeyController.text="None";
                                                              Future.delayed(Duration(milliseconds: 300), () async {
                                                                homeBloc.add(
                                                                  BrowseDataEvent(params: {
                                                                    "inputData": {
                                                                      "db_name": Constants.dbName,
                                                                      "table_name": Constants.tableName,
                                                                      "table_id": Constants.tableId,
                                                                      "limit": _limitController.text,
                                                                      "page": _pageController.text,
                                                                      "custom_query": QueryConstants.queryController.text.isEmpty ? "Select * From ${Constants.tableName};" : QueryConstants.queryController.text,
                                                                    }
                                                                  }),
                                                                );
                                                              });
                                                            };
                                                          }),

                                                          children: List.generate(limitList.length, (index) {
                                                            return Container(
                                                              width: double.infinity,
                                                              alignment: Alignment.centerLeft,
                                                              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                              child: ScrollConfiguration(
                                                                behavior: MyCustomScrollBehavior(),
                                                                child: SingleChildScrollView(
                                                                  scrollDirection: Axis.horizontal,
                                                                  child: Row(
                                                                    children: [
                                                                      Text(
                                                                        limitList[index].toString(),
                                                                        style: TextStyle(
                                                                            fontSize: 10,
                                                                            fontWeight: FontWeight.w400,
                                                                            color: AppThemes.color9
                                                                        ),
                                                                        textAlign: TextAlign.left,
                                                                      )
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
                                                                  controller: _limitController,
                                                                  readOnly: true,
                                                                  maxLines: 100,
                                                                  labelText: '',
                                                                  isEndContainerShow: true,
                                                                  height: 25,
                                                                  width: 56,
                                                                  contentPadding: const EdgeInsets.only(
                                                                      left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                                  enabled: true,
                                                                  textColor: AppThemes.color9,
                                                                  bgColor: AppThemes.canvasBg,
                                                                  isSetting: true,
                                                                  textFieldDecorationFilled: true,
                                                                  hintTextColor: AppThemes.color8,
                                                                  borderColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                  borderType: BorderType.Default,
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
                                                                        height: 10.0,
                                                                        width: 10.0,
                                                                        color: AppThemes.color8,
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
                                                        SizedBox(width:14),
                                                        Padding(
                                                          padding: const EdgeInsets.only(top:2.0),
                                                          child: RText(text: "Filter rows",
                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 13,
                                                                color: AppThemes.color9
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(width:10),
                                                        HoverBuilder(
                                                          builder: (isHovered) {
                                                            return RInputText(
                                                              labelText: '',
                                                              controller: searchController,
                                                              maxLines: 1,
                                                              isEndContainerShow: true,
                                                              height: 25,
                                                              width: 150,
                                                              contentPadding: const EdgeInsets.only(
                                                                  left: 4.0,
                                                                  top: 4.0,
                                                                  right: 4,
                                                                  bottom: 4),
                                                              enabled: true,
                                                              cursorColor: AppThemes.color9,
                                                              textColor: AppThemes.color9,
                                                              bgColor: AppThemes.canvasBg,
                                                              isSetting: true,
                                                              textFieldDecorationFilled: true,
                                                              hintTextColor: AppThemes.color8,
                                                              borderColor: isHovered? AppThemes.blueHoverColor :  ColorConstants.transparent,
                                                              focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                              borderType: BorderType.Default,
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

                                                              },
                                                            );
                                                          }
                                                        ),
                                                        SizedBox(width:14),
                                                        Padding(
                                                          padding: const EdgeInsets.only(top:2.0),
                                                          child: RText(text: "Sort by key",
                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 13,
                                                                color: AppThemes.color9
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(width:10),
                                                        BlocBuilder<HomeBloc, HomeState>(
                                                            builder: (context, state) {
                                                              if (state.isStructureLoadingMap[Constants.tableId] == true || state.isColumnLoadingMap[Constants.tableId] == true) {
                                                                return RPopupMenuButton(
                                                                  tooltip: "",
                                                                  constraints: BoxConstraints.tightFor(width: 134),
                                                                  offset: Offset(0.0, 45),
                                                                  padding: EdgeInsets.zero,
                                                                  backgroundColor: AppThemes.canvasBg,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(4.0),
                                                                    side: BorderSide(
                                                                      color: AppThemes.color4, width: 0.8,
                                                                    ),
                                                                  ),
                                                                  onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                                                                    return () {
                                                                      // Handle your selected index here
                                                                    };
                                                                  }),
                                                                  children: List.generate(typeMenuArray.length, (index) {
                                                                    return Padding(
                                                                      padding: const EdgeInsets.only(top:5.0, bottom: 4.0),
                                                                      child: Center(
                                                                        child: SizedBox(
                                                                          width: 20,
                                                                          height: 20,
                                                                          child: CircularProgressIndicator(
                                                                            strokeWidth: 2,
                                                                            color: AppThemes.color9,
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
                                                                          labelText: '',
                                                                          isEndContainerShow: true,
                                                                          height: 25,
                                                                          width: 130,
                                                                          contentPadding: const EdgeInsets.only(
                                                                              left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                                          enabled: true,
                                                                          textColor: AppThemes.color9,
                                                                          bgColor: AppThemes.canvasBg,
                                                                          isSetting: true,
                                                                          textFieldDecorationFilled: true,
                                                                          hintTextColor: AppThemes.color8,
                                                                          borderColor: isHovered? AppThemes.blueHoverColor :  ColorConstants.transparent,
                                                                          focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                          borderType: BorderType.Default,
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
                                                                                height: 10.0,
                                                                                width: 10.0,
                                                                                color: AppThemes.color8,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          onChange: (val) {},
                                                                          onTab: () {},
                                                                        ),
                                                                      );
                                                                    }
                                                                  ),
                                                                );
                                                              }
                                                              else if (state.indexesListMap!=null && state.indexesListMap.isNotEmpty
                                                                  && state.indexesListMap[Constants.tableId]!=null ) {

                                                                var newIndexListMap = state.indexesListMap[Constants.tableId] ?? [];
                                                                List<SortKey> shortIndexLists = <SortKey>[];
                                                                if (lastIndexListMap != newIndexListMap) {
                                                                  lastIndexListMap = newIndexListMap;
                                                                  //_sortKeyController.text="None";
                                                                }

                                                                for (final index in lastIndexListMap) {
                                                                  shortIndexLists.addAll([
                                                                    SortKey(
                                                                      keyName: "${index.keyName} (ASC)",
                                                                      query: "SELECT * FROM ${index.table} ORDER BY ${index.columnName} ASC;",
                                                                    ),
                                                                    SortKey(
                                                                      keyName: "${index.keyName} (DESC)",
                                                                      query: "SELECT * FROM ${index.table} ORDER BY ${index.columnName} DESC;",
                                                                    ),
                                                                  ]);
                                                                }
                                                                shortIndexLists.add(SortKey(keyName: "None", query: ""));



                                                                return state.indexesListMap[Constants.tableId]!=null && state.indexesListMap[Constants.tableId]!.isNotEmpty?
                                                                RPopupMenuButton(
                                                                  tooltip: "",
                                                                  constraints: BoxConstraints.tightFor(width: 134),
                                                                  offset: Offset(0.0, 45),
                                                                  padding: EdgeInsets.zero,
                                                                  backgroundColor: AppThemes.canvasBg,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(4.0),
                                                                    side: BorderSide(
                                                                      color: AppThemes.color4, width: 0.8,
                                                                    ),
                                                                  ),
                                                                  onTap: List.generate(shortIndexLists.length, (selectedIndex) {
                                                                    return () {
                                                                      _sortKeyController.text=shortIndexLists[selectedIndex].keyName.toString();
                                                                      // Handle your selected index here
                                                                      if(shortIndexLists[selectedIndex].keyName=="None"){
                                                                        homeBloc.add(
                                                                          BrowseDataEvent(params: {
                                                                            "inputData": {
                                                                              "db_name": Constants.dbName,
                                                                              "table_name": Constants.tableName,
                                                                              "table_id": Constants.tableId,
                                                                              "limit": _limitController.text,
                                                                              "page": _pageController.text,
                                                                              "custom_query": QueryConstants.queryController.text.isEmpty?"Select * From ${Constants.tableName};":QueryConstants.queryController.text,
                                                                            }
                                                                          }),
                                                                        );
                                                                      }
                                                                      else{
                                                                        homeBloc.add(
                                                                          BrowseDataEvent(params: {
                                                                            "inputData": {
                                                                              "db_name": Constants.dbName,
                                                                              "table_name": Constants.tableName,
                                                                              "table_id": Constants.tableId,
                                                                              "limit": _limitController.text,
                                                                              "page": _pageController.text,
                                                                              "custom_query":
                                                                              shortIndexLists[selectedIndex].query==null?"Select * From ${Constants.tableName};":shortIndexLists[selectedIndex].query,
                                                                            }
                                                                          }),
                                                                        );
                                                                      }

                                                                    };
                                                                  }),
                                                                  children: List.generate(shortIndexLists.length, (index) {
                                                                    return Container(
                                                                      width: double.infinity,
                                                                      alignment: Alignment.centerLeft,
                                                                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                                      child: ScrollConfiguration(
                                                                        behavior: MyCustomScrollBehavior(),
                                                                        child: SingleChildScrollView(
                                                                          scrollDirection: Axis.horizontal,
                                                                          child: Row(
                                                                            children: [
                                                                              Text(
                                                                                shortIndexLists[index].keyName.toString(),
                                                                                style: TextStyle(
                                                                                    fontSize: 10,
                                                                                    fontWeight: FontWeight.w400,
                                                                                    color: AppThemes.color9
                                                                                ),
                                                                                textAlign: TextAlign.left,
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
                                                                          controller: _sortKeyController,
                                                                          readOnly: true,
                                                                          maxLines: 1,
                                                                          labelText: '',
                                                                          isEndContainerShow: true,
                                                                          height: 25,
                                                                          width: 130,
                                                                          contentPadding: const EdgeInsets.only(
                                                                              left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                                          enabled: true,
                                                                          textColor: AppThemes.color9,
                                                                          bgColor: AppThemes.canvasBg,
                                                                          isSetting: true,
                                                                          textFieldDecorationFilled: true,
                                                                          hintTextColor: AppThemes.color8,
                                                                          borderColor: isHovered? AppThemes.blueHoverColor :  ColorConstants.transparent,
                                                                          focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                          borderType: BorderType.Default,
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
                                                                                height: 10.0,
                                                                                width: 10.0,
                                                                                color: AppThemes.color8,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          onChange: (val) {},
                                                                          onTab: () {},
                                                                        ),
                                                                      );
                                                                    }
                                                                  ),
                                                                ):
                                                                RPopupMenuButton(
                                                                  tooltip: "",
                                                                  constraints: BoxConstraints.tightFor(width: 134),
                                                                  offset: Offset(0.0, 45),
                                                                  padding: EdgeInsets.zero,
                                                                  backgroundColor: AppThemes.canvasBg,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(4.0),
                                                                    side: BorderSide(
                                                                      color: AppThemes.color4, width: 0.8,
                                                                    ),
                                                                  ),
                                                                  onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                                                                    return () {
                                                                      // Handle your selected index here
                                                                    };
                                                                  }),
                                                                  children: List.generate(typeMenuArray.length, (index) {
                                                                    return Container(
                                                                      width: double.infinity,
                                                                      alignment: Alignment.centerLeft,
                                                                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                                      child: ScrollConfiguration(
                                                                        behavior: MyCustomScrollBehavior(),
                                                                        child: SingleChildScrollView(
                                                                          scrollDirection: Axis.horizontal,
                                                                          child: Row(
                                                                            children: [
                                                                              Text(
                                                                                typeMenuArray[index].toString(),
                                                                                style: TextStyle(
                                                                                    fontSize: 10,
                                                                                    fontWeight: FontWeight.w400,
                                                                                    color: AppThemes.color9
                                                                                ),
                                                                                textAlign: TextAlign.left,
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
                                                                          labelText: '',
                                                                          isEndContainerShow: true,
                                                                          height: 25,
                                                                          width: 130,
                                                                          contentPadding: const EdgeInsets.only(
                                                                              left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                                          enabled: true,
                                                                          textColor: AppThemes.color9,
                                                                          bgColor: AppThemes.canvasBg,
                                                                          isSetting: true,
                                                                          textFieldDecorationFilled: true,
                                                                          hintTextColor: AppThemes.color8,
                                                                          borderColor: isHovered? AppThemes.blueHoverColor :  ColorConstants.transparent,
                                                                          focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                          borderType: BorderType.Default,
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
                                                                                height: 10.0,
                                                                                width: 10.0,
                                                                                color: AppThemes.color8,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          onChange: (val) {},
                                                                          onTab: () {},
                                                                        ),
                                                                      );
                                                                    }
                                                                  ),
                                                                );

                                                              }
                                                              else {
                                                                return RPopupMenuButton(
                                                                  tooltip: "",
                                                                  constraints: BoxConstraints.tightFor(width: 134),
                                                                  offset: Offset(0.0, 45),
                                                                  padding: EdgeInsets.zero,
                                                                  backgroundColor: AppThemes.canvasBg,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(4.0),
                                                                    side: BorderSide(
                                                                      color: AppThemes.color4, width: 0.8,
                                                                    ),
                                                                  ),
                                                                  onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                                                                    return () {
                                                                      // Handle your selected index here
                                                                    };
                                                                  }),
                                                                  children: List.generate(typeMenuArray.length, (index) {
                                                                    return Container(
                                                                      width: double.infinity,
                                                                      alignment: Alignment.centerLeft,
                                                                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                                      child: ScrollConfiguration(
                                                                        behavior: MyCustomScrollBehavior(),
                                                                        child: SingleChildScrollView(
                                                                          scrollDirection: Axis.horizontal,
                                                                          child: Row(
                                                                            children: [
                                                                              Text(
                                                                                typeMenuArray[index].toString(),
                                                                                style: TextStyle(
                                                                                    fontSize: 10,
                                                                                    fontWeight: FontWeight.w400,
                                                                                    color: AppThemes.color9
                                                                                ),
                                                                                textAlign: TextAlign.left,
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
                                                                          labelText: '',
                                                                          isEndContainerShow: true,
                                                                          height: 25,
                                                                          width: 130,
                                                                          contentPadding: const EdgeInsets.only(
                                                                              left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                                          enabled: true,
                                                                          textColor: AppThemes.color9,
                                                                          bgColor: AppThemes.canvasBg,
                                                                          isSetting: true,
                                                                          textFieldDecorationFilled: true,
                                                                          hintTextColor: AppThemes.color8,
                                                                          borderColor: isHovered? AppThemes.blueHoverColor :  ColorConstants.transparent,
                                                                          focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                                          borderType: BorderType.Default,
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
                                                                                height: 10.0,
                                                                                width: 10.0,
                                                                                color: AppThemes.color8,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          onChange: (val) {},
                                                                          onTab: () {},
                                                                        ),
                                                                      );
                                                                    }
                                                                  ),
                                                                );
                                                              }

                                                            }
                                                        ),
                                                        SizedBox(width:14),

                                                      ],
                                                    ),
                                                  )
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ):Container()

                                  ],
                                );
                              }
                            );
                          }
                        );
                      }
                      else {
                        return SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: SizedBox(
                            width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 100.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  RSVGIcon(
                                      imageName: "no_data_found",
                                      imagePath: "svg",
                                      width: 245,
                                      height: 150,
                                      color: AppThemes.color8
                                  ),
                                  const SizedBox(height: 20),
                                  RText(
                                    text: "No Data Found",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: AppThemes.color8
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                    }
                );
              } else {
                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SizedBox(
                    width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 100.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RSVGIcon(
                              imageName: "no_data_found",
                              imagePath: "svg",
                              width: 245,
                              height: 150,
                              color: AppThemes.color8
                          ),
                          const SizedBox(height: 20),
                          RText(
                            text: "No Data Found",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: AppThemes.color8
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
            }
            else {
              return SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SizedBox(
                  width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 100.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "no_data_found",
                            imagePath: "svg",
                            width: 245,
                            height: 150,
                            color: AppThemes.color8
                        ),
                        const SizedBox(height: 20),
                        RText(
                          text: "No Data Found",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          }
      ),
    );
  }

  Widget buildTableColumns(int i, HomeState state) {
    bool isSqlColumnSelection = state.sqlColumnSelectionNode[state.columnListMap[Constants.tableId]![i].id] ?? false;
    return Padding(
      padding: EdgeInsets.only(left:3.0, right:3.0,top: 3.0, bottom: i ==state.columnListMap[Constants.tableId]!.length-1? 3.0 : 0.0),
      child: GestureDetector(
        onTap: (){
          _insertText("${state.columnListMap[Constants.tableId]![i].name}");
          for(int i=0; i<state.columnListMap[Constants.tableId]!.length; i++){
            context.read<HomeBloc>().add(SqlColumnSelectionEvent(state.columnListMap[Constants.tableId]![i].id!, false));
          }
          context.read<HomeBloc>().add(SqlColumnSelectionEvent(state.columnListMap[Constants.tableId]![i].id!, true));

        },
        child: HoverBuilder(
            builder: (isHover) {
            return Container(
              width: MediaQuery.sizeOf(context).width/8,
              //width: 208,
              decoration: BoxDecoration(
                color: isHover? AppThemes.color7:ColorConstants.transparent,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(top:4.0,bottom: 4.0,left: 4.0, right: 4.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: RText(
                      text: state.columnListMap[Constants.tableId]![i].name!,
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                  ),
                ),
              ),
            );
          }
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

class StickyTableDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  StickyTableDelegate({required this.height, required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(height: height, child: child);
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(covariant StickyTableDelegate oldDelegate) {
    return height != oldDelegate.height || child != oldDelegate.child;
  }
}
