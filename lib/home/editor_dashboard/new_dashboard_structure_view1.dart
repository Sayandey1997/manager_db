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
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class NewDashboardStructureView1 extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;

  const NewDashboardStructureView1({super.key, this.onGoTap});

  @override
  State<NewDashboardStructureView1> createState() => _NewDashboardStructureViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardStructureViewState extends State<NewDashboardStructureView1> {
  final ValueNotifier<int> _columnValue = ValueNotifier<int>(1);
  List<String> typeMenuArray = [
    "1","2"
  ];
  late HomeBloc homeBloc;

  @override
  void initState() {
    super.initState();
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
          color: Theme.of(context).scaffoldBackgroundColor,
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
                        previous.isColumnLoadingMap != current.isColumnLoadingMap ||
                        previous.isStructureLoadingMap != current.isStructureLoadingMap ||
                        previous.expandedNodes != current.expandedNodes,
                    builder: (context, state) {
                      if (state.isStructureLoadingMap[tableId] == true || state.isColumnLoadingMap[tableId] == true) {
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
                      else if (state.columnListMap!=null && state.columnListMap.isNotEmpty) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  ScrollConfiguration(
                                    behavior: MyCustomScrollBehavior(),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Container(
                                        width: MediaQuery.sizeOf(context).width,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Padding(
                                                padding: const EdgeInsets.only(left: 25.0,top: 15,bottom: 15),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    RText(
                                                      text: "Table structure",
                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 13,
                                                          color: Theme.of(context).colorScheme.onPrimary
                                                      ),
                                                    ),
                                                    SizedBox(width: 40,),
                                                    RText(
                                                      text: "Relation view",
                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 13,
                                                          color: Theme.of(context).colorScheme.onPrimary
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                                child: Container(
                                                  width: MediaQuery.sizeOf(context).width,
                                                  padding: const EdgeInsets.only(bottom: 50.0),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: SingleChildScrollView(
                                                        scrollDirection: Axis.vertical,
                                                        child: state.columnListMap[tableId] !=null && state.columnListMap[tableId]!.isNotEmpty?
                                                        Column(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Container(
                                                                decoration: BoxDecoration(
                                                                  color: Theme.of(context).scaffoldBackgroundColor,
                                                                ),
                                                                child: DataTable(
                                                                  headingRowHeight: 30,
                                                                  dataRowMinHeight: 30,
                                                                  dataRowMaxHeight: 30,
                                                                  headingRowColor: MaterialStateColor.resolveWith(
                                                                        (states) => Theme.of(context).scaffoldBackgroundColor,
                                                                  ),
                                                                  dataRowColor: MaterialStateProperty.resolveWith<Color?>((states) {
                                                                    return Theme.of(context).colorScheme.onSurface;
                                                                  }),
                                                                  border: TableBorder(

                                                                    horizontalInside: BorderSide(
                                                                      color: Theme.of(context).scaffoldBackgroundColor, // <-- Change this
                                                                      width: 3,
                                                                    ),
                                                                    left: BorderSide(
                                                                      color: Theme.of(context).scaffoldBackgroundColor,
                                                                      width: .5,
                                                                    ),
                                                                    right: BorderSide(
                                                                      color: Theme.of(context).secondaryHeaderColor,
                                                                      width: .2,
                                                                    ),
                                                                    top: BorderSide(
                                                                      color: Theme.of(context).secondaryHeaderColor,
                                                                      width: .5,
                                                                    ),
                                                                  ),
                                                                  columns: [
                                                                    const DataColumn(label: SizedBox(width: 0)),
                                                                    DataColumn(
                                                                      label: Container(width: 1, height: 30, color: Theme.of(context).secondaryHeaderColor),
                                                                    ),
                                                                    DataColumn(
                                                                      label: RText(
                                                                        text: "#",
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 13,
                                                                          color: Theme.of(context).colorScheme.onPrimary,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label: Container(width: 1, height: 30, color: Theme.of(context).secondaryHeaderColor),
                                                                    ),
                                                                    ...state.columnListMap[tableId]!
                                                                        .first
                                                                        .toJson()
                                                                        .entries
                                                                        .where((entry) => entry.key != 'id')
                                                                        .toList()
                                                                        .asMap()
                                                                        .entries
                                                                        .expand((indexedEntry) {
                                                                      final index = indexedEntry.key;
                                                                      final entry = indexedEntry.value;
                                                                      final total = state.columnListMap[tableId]!.first.toJson().length - 1;

                                                                      return [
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
                                                                        if (index != total - 1) // 👈 prevent divider after last column
                                                                          DataColumn(
                                                                            label: Container(
                                                                              width: 1,
                                                                              height: 30,
                                                                              color: Theme.of(context).secondaryHeaderColor,
                                                                            ),
                                                                          ),
                                                                      ];
                                                                    }),
                                                                    DataColumn(
                                                                      label: Container(width: 1, height: 30, color: Theme.of(context).secondaryHeaderColor),
                                                                    ),
                                                                    DataColumn(
                                                                      label: RText(
                                                                        text: "Action",
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 13,
                                                                          color: Theme.of(context).colorScheme.onPrimary,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                  rows: state.columnListMap[tableId]!.asMap().entries.map((entry) {
                                                                    final rowIndex = entry.key;
                                                                    final rowMap = entry.value.toJson()..remove('id');
                                                                    final total = rowMap.length;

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
                                                                              selectionTickColor: Theme.of(context).colorScheme.onPrimary,
                                                                            ),
                                                                          ],
                                                                        )),
                                                                        DataCell(Container(width: 1, height: 30, color: ColorConstants.transparent)),
                                                                        DataCell(RText(
                                                                          text: (rowIndex + 1).toString(),
                                                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                            fontWeight: FontWeight.w400,
                                                                            color: Theme.of(context).secondaryHeaderColor,
                                                                          ),
                                                                        )),
                                                                        DataCell(Container(width: 1, height: 30, color: ColorConstants.transparent)),
                                                                        ...rowMap.values.toList().asMap().entries.expand((indexedEntry) {
                                                                          final index = indexedEntry.key;
                                                                          final value = indexedEntry.value;

                                                                          return [
                                                                            DataCell(
                                                                              RText(
                                                                                text: value?.toString() ?? '',
                                                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                                  fontWeight: FontWeight.w400,
                                                                                  color: Theme.of(context).secondaryHeaderColor,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            if (index != total - 1)
                                                                              DataCell(
                                                                                Container(
                                                                                  width: 1,
                                                                                  height: 30,
                                                                                  color: ColorConstants.transparent,
                                                                                ),
                                                                              ),
                                                                          ];
                                                                        }),
                                                                        DataCell(Container(width: 1, height: 30, color: ColorConstants.transparent)),
                                                                        DataCell(Row(
                                                                          children: [
                                                                            RSVGIcon(
                                                                              imageName: "edit_icon",
                                                                              imagePath: "svg",
                                                                              width: 15,
                                                                              height: 15,
                                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                                            ),
                                                                            const SizedBox(width: 14),
                                                                            RSVGIcon(
                                                                              imageName: "deletes",
                                                                              imagePath: "svg",
                                                                              width: 15,
                                                                              height: 15,
                                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                                            ),
                                                                          ],
                                                                        )),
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
                                                                  RCheckBox(
                                                                    value: false,
                                                                    onChanged: (value) {},
                                                                    width: 16,
                                                                    height: 16,
                                                                    border: true,
                                                                    selectionColor: Theme.of(context).secondaryHeaderColor,
                                                                    unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                                                                    selectionTickColor:Theme.of(context).colorScheme.onPrimary,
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
                                                                  RSVGIcon(
                                                                      imageName: "browser",
                                                                      imagePath: "svg",
                                                                      width: 14,
                                                                      height: 14,
                                                                      color: Theme.of(context).colorScheme.onPrimary
                                                                  ),SizedBox(width:5),
                                                                  RText(text: "Browse",
                                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                        fontWeight: FontWeight.w500,
                                                                        fontSize: 13,
                                                                        color: Theme.of(context).colorScheme.onPrimary
                                                                    ),
                                                                  ),
                                                                  SizedBox(width:14),
                                                                  RSVGIcon(
                                                                      imageName: "edit_icon",
                                                                      imagePath: "svg",
                                                                      width: 14,
                                                                      height: 14,
                                                                      color: Theme.of(context).colorScheme.onPrimary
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
                                                                  RSVGIcon(
                                                                      imageName: "deletes",
                                                                      imagePath: "svg",
                                                                      width: 12,
                                                                      height: 14,
                                                                      color: Theme.of(context).colorScheme.onPrimary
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
                                                        ):
                                                        SizedBox(
                                                          width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(top: 100.0),
                                                            child: Align(
                                                              alignment: Alignment.center,
                                                              child: Column(
                                                                mainAxisSize: MainAxisSize.min,
                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                children: [
                                                                  RSVGIcon(
                                                                    imageName: "no_data_found",
                                                                    imagePath: "svg",
                                                                    width: 245,
                                                                    height: 150,
                                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                                  ),
                                                                  const SizedBox(height: 20),
                                                                  RText(
                                                                    text: "No Data Found",
                                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: 14,
                                                                      color: AppThemes.commonExpansionTileTextColor,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                    ),
                                                  ),
                                                )
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0.0,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Container(
                                          decoration: BoxDecoration(
                                            color: Theme.of(context).scaffoldBackgroundColor,
                                          ),
                                          child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  width: MediaQuery.sizeOf(context).width,
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(top:5.0,bottom:5,left: 25),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.only(top:4.0),
                                                            child: RSVGIcon(
                                                                imageName: "print",
                                                                imagePath: "svg",
                                                                width: 14,
                                                                height: 14,
                                                                color: Theme.of(context).colorScheme.onPrimary
                                                            ),
                                                          ),
                                                          SizedBox(width:10),
                                                          Padding(
                                                            padding: const EdgeInsets.only(top:2.0),
                                                            child: RText(text: "Print",
                                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 13,
                                                                  color: Theme.of(context).colorScheme.onPrimary
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(width:14),
                                                          Padding(
                                                            padding: const EdgeInsets.only(top:5.0),
                                                            child: RSVGIcon(
                                                                imageName: "move_column",
                                                                imagePath: "svg",
                                                                width: 12,
                                                                height: 12,
                                                                color: Theme.of(context).colorScheme.onPrimary
                                                            ),
                                                          ),
                                                          SizedBox(width:10),
                                                          Padding(
                                                            padding: const EdgeInsets.only(top:2.0),
                                                            child: RText(text: "Move Column",
                                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 13,
                                                                  color: Theme.of(context).colorScheme.onPrimary
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(width:14),
                                                          Padding(
                                                            padding: const EdgeInsets.only(top:2.0),
                                                            child: RText(text: "Add",
                                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 13,
                                                                  color: Theme.of(context).colorScheme.onPrimary
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(width:10),
                                                          Container(
                                                            height: 25,
                                                            width: 172,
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
                                                                  height: 25,
                                                                  width: 18,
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
                                                                            size: 11.0, // Custom arrow size
                                                                          )
                                                                      ),
                                                                      InkWell(
                                                                          onTap: _decrement,
                                                                          child: Icon(
                                                                            Icons.keyboard_arrow_down,
                                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                                            size: 11.0, // Custom arrow size
                                                                          )
                                                                      ),
                                                                    ],
                                                                  ),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(width:14),
                                                          Padding(
                                                            padding: const EdgeInsets.only(top:2.0),
                                                            child: RText(text: "Column(s)",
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
                                                            constraints: BoxConstraints.tightFor(width: 177),
                                                            //offset: Offset(0.0, 45),
                                                            padding: EdgeInsets.zero,
                                                            backgroundColor: AppThemes.getCardColor(),
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(4.0),
                                                            ),
                                                            onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                                                              return () {
                                                                // Handle selection
                                                                print("Selected: ${typeMenuArray[selectedIndex]}");

                                                                // Example: Update controller or Bloc/callback
                                                                // selectedColumnTypeNotifier.value = typeMenuArray[selectedIndex];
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
                                                                        Container(
                                                                          height: 12.0,
                                                                          width: 12.0,
                                                                          // Optional: Add tick icon logic here
                                                                          // child: selected == typeMenuArray[index]
                                                                          //   ? RSVGIcon(...)
                                                                          //   : SizedBox(),
                                                                        ),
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
                                                                width: 172,
                                                                contentPadding: const EdgeInsets.only(left: 4.0, top: 4.0, right: 4, bottom: 4),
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
                                                                suffixBoxContraints: const BoxConstraints(minWidth: 18, minHeight: 25),
                                                                suffixIcon: Padding(
                                                                  padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                                  child: InkWell(
                                                                    onTap: () {
                                                                      // Taps are ignored by IgnorePointer
                                                                    },
                                                                    child: Container(
                                                                      decoration: BoxDecoration(
                                                                        color: Theme.of(context).dividerColor,
                                                                      ),
                                                                      child: RSVGIcon(
                                                                        imageName: "arrow_down",
                                                                        imagePath: "svg",
                                                                        height: 10.0,
                                                                        width: 10.0,
                                                                        color: Theme.of(context).colorScheme.onPrimary,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                onChange: (val) {},
                                                                onTab: () {},
                                                              ),
                                                            ),
                                                          ),

                                                          SizedBox(width:14),
                                                          RContainerButton(
                                                            innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                            text: "Go",
                                                            height: 25, // Adjust as needed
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
                                                              widget.onGoTap!(1);
                                                            },
                                                          ),
                                                          SizedBox(width:14),

                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              ]
                                          )
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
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
              //width: MediaQuery.sizeOf(context).width,
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
              ),
              child: DataTable(
                headingRowHeight: 0,
                dataRowMinHeight: 30,
                dataRowMaxHeight: 30,
                headingRowColor: MaterialStateColor.resolveWith((states) => Theme.of(context).scaffoldBackgroundColor),
                dataRowColor: MaterialStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(MaterialState.hovered)) {
                    return Theme.of(context).colorScheme.onSurface; // Change on hover
                  }
                  return Theme.of(context).colorScheme.onSurface; // Default row color
                }),
                //dividerThickness: 4,
                border: TableBorder(
                  horizontalInside: BorderSide(
                    color: Theme.of(context).scaffoldBackgroundColor, // Change divider color
                    width: 4, // Adjust thickness
                  ),
                  left: BorderSide(
                    color: Theme.of(context).scaffoldBackgroundColor, // Change divider color
                    width: .5, // Adjust thickness
                  ),
                  right: BorderSide(
                    color: Theme.of(context).scaffoldBackgroundColor, // Change divider color
                    width: .5, // Adjust thickness
                  ),
                  bottom:BorderSide(
                    color: Theme.of(context).scaffoldBackgroundColor, // Change divider color
                    width: .5, // Adjust thickness
                  ),
                ),
                columns: [
                  const DataColumn(label: SizedBox(width: 0)),
                  DataColumn(
                    label: RText(
                      text: "#",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ),
                  ...state.columnListMap[tableId]!.first.toJson().entries
                      .where((entry) => entry.key != 'id') // 👈 exclude "id" from columns
                      .map((entry) =>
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
                  DataColumn(
                    label: RText(
                      text: "Action",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ],
                rows: state.columnListMap[tableId]!.asMap().entries.map((entry) {
                  final rowIndex = entry.key;
                  final rowMap = entry.value.toJson()
                    ..remove('id'); // 👈 exclude "id" from row values

                  return DataRow(
                    cells: [
                      DataCell(Row(
                        children: [
                          RCheckBox(
                            value: false,
                            onChanged: (value) {},
                            width: 16,
                            height: 16,
                            border: true,
                            selectionColor: Theme.of(context).secondaryHeaderColor,
                            unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                            selectionTickColor: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ],
                      )),
                      DataCell(Row(
                        children: [
                          RText(
                            text: (rowIndex+1).toString(),
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              color: Theme.of(context).secondaryHeaderColor,
                            ),
                          ),
                        ],
                      )),
                      ...rowMap.values.map(
                            (value) => DataCell(
                          RText(
                            text: value?.toString() ?? '',
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              color: Theme.of(context).secondaryHeaderColor,
                            ),
                          ),
                        ),
                      ),
                      DataCell(Row(
                        children: [
                          RSVGIcon(
                            imageName: "edit_icon",
                            imagePath: "svg",
                            width: 17,
                            height: 17,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                          const SizedBox(width: 14),
                          RSVGIcon(
                            imageName: "deletes",
                            imagePath: "svg",
                            width: 17,
                            height: 17,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ],
                      )),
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
                  RCheckBox(
                    value: false,
                    onChanged: (value) {},
                    width: 16,
                    height: 16,
                    border: true,
                    selectionColor: Theme.of(context).secondaryHeaderColor,
                    unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                    selectionTickColor:Theme.of(context).colorScheme.onPrimary,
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
                  RSVGIcon(
                      imageName: "browser",
                      imagePath: "svg",
                      width: 14,
                      height: 14,
                      color: Theme.of(context).colorScheme.onPrimary
                  ),SizedBox(width:5),
                  RText(text: "Browse",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary
                    ),
                  ),
                  SizedBox(width:14),
                  RSVGIcon(
                      imageName: "edit_icon",
                      imagePath: "svg",
                      width: 14,
                      height: 14,
                      color: Theme.of(context).colorScheme.onPrimary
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
                  RSVGIcon(
                      imageName: "deletes",
                      imagePath: "svg",
                      width: 12,
                      height: 14,
                      color: Theme.of(context).colorScheme.onPrimary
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


}


