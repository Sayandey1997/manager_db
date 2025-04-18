import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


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

  @override
  void initState() {
    super.initState();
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
        child:  BlocBuilder<HomeBloc, HomeState>(
            buildWhen: (previous, current) => previous.browseDataListMap != current.browseDataListMap ||
                previous.isColumnLoadingMap != current.isColumnLoadingMap ||
                previous.expandedNodes != current.expandedNodes,
            builder: (context, state) {
              bool isExpanded = state.expandedNodes[tableId] ?? false;
              if (state.isColumnLoadingMap[tableId]!=null && state.isColumnLoadingMap[tableId] == true && !isExpanded
                  && state.browseDataListMap[tableId] ==null) {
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
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ScrollConfiguration(
                        behavior: MyCustomScrollBehavior(),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Container(
                            width: MediaQuery.sizeOf(context).width,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                               /* SingleChildScrollView(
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
                                ),*/
                                Expanded(
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: MediaQuery.sizeOf(context).width,
                                          padding: const EdgeInsets.only(bottom: 65.0),
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: SingleChildScrollView(
                                                scrollDirection: Axis.vertical,
                                                child: state.browseDataListMap[tableId] !=null && state.browseDataListMap[tableId]!.isNotEmpty?
                                                Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                        decoration: BoxDecoration(
                                                          color: Theme.of(context).backgroundColor,
                                                        ),
                                                        child:  DataTable(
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
                                                              color:Theme.of(context).secondaryHeaderColor, // Change divider color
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
                                                                      width: 16,
                                                                      height: 16,
                                                                      border: true,
                                                                      selectionColor: Theme.of(context).secondaryHeaderColor,
                                                                      unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                                                                      selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                                                                    ),
                                                                    SizedBox(width:14),
                                                                    RSVGIcon(
                                                                        imageName: "edit_icon",
                                                                        imagePath: "svg",
                                                                        width: 17,
                                                                        height: 17,
                                                                        color: Theme.of(context).colorScheme.onPrimary
                                                                    ),
                                                                    SizedBox(width:14),
                                                                    RSVGIcon(
                                                                        imageName: "copy",
                                                                        imagePath: "svg",
                                                                        width: 9,
                                                                        height: 19,
                                                                        color: Theme.of(context).colorScheme.onPrimary
                                                                    ),
                                                                    SizedBox(width:14),
                                                                    RSVGIcon(
                                                                        imageName: "deletes",
                                                                        imagePath: "svg",
                                                                        width: 17,
                                                                        height: 17,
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
                                                    tableWidget(state)
                                                  ],
                                                ):
                                                SizedBox(
                                                  width: MediaQuery.sizeOf(context).width-Constants.editorLeftPanelWidth,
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
                                        ),
                                        Positioned(
                                          bottom: 0.0,
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Container(
                                                decoration: BoxDecoration(
                                                  color: Theme.of(context).backgroundColor,
                                                ),
                                                child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Padding(
                                                        padding: const EdgeInsets.only(top:0.0,bottom:5),
                                                        child: Container(
                                                          width: MediaQuery.sizeOf(context).width,
                                                          color: Theme.of(context).colorScheme.onSurface,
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
                                                                        height: 30,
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
                                                                    padding: const EdgeInsets.only(left:10,top:7.0),
                                                                    child: RText(text: "> >>",
                                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w400,
                                                                          fontSize: 13,
                                                                          color: Theme.of(context).secondaryHeaderColor
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(width:27),
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(top:7.0),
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
                                                                        height: 30,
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
                                                                    padding: const EdgeInsets.only(top:7.0),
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
                                                                    height: 30,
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
                                                                      /*ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnName: value);
                                                                      BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));*/
                                                                    },
                                                                  ),
                                                                  SizedBox(width:14),
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(top:7.0),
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
                                                                        height: 30,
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
                                    )
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              else {
                return Container();
              }

            }
        ),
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
                              width: 16,
                              height: 16,
                              border: true,
                              selectionColor: Theme.of(context).secondaryHeaderColor,
                              unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                              selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                            ),
                            SizedBox(width:14),
                            RSVGIcon(
                                imageName: "edit_icon",
                                imagePath: "svg",
                                width: 17,
                                height: 17,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
                            SizedBox(width:14),
                            RSVGIcon(
                                imageName: "copy",
                                imagePath: "svg",
                                width: 9,
                                height: 19,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
                            SizedBox(width:14),
                            RSVGIcon(
                                imageName: "deletes",
                                imagePath: "svg",
                                width: 17,
                                height: 17,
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


