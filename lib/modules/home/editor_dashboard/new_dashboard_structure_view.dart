import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_checkBox.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class NewDashboardStructureView extends StatefulWidget implements PreferredSizeWidget {

  const NewDashboardStructureView({super.key});

  @override
  State<NewDashboardStructureView> createState() => _NewDashboardStructureViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardStructureViewState extends State<NewDashboardStructureView> {
  List<String> typeMenuArray = [
    "1","2"
  ];
  final List<Map<String, String>> data = [
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},
    {'#': '1', 'Name': 'driver_lead_id', 'Type': 'bigint', 'Collation':"latin1_swedish_ci",'Attributes':"On Updated CURRENT_TIMESTAMP",'Null': 'No', 'Default': 'None',"Common":"","Extra":"DEFAULT_GENERATED ON UPDATE"},


  ];
  @override
  void initState() {
    super.initState();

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
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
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
                      Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).backgroundColor,
                        ),
                        child: DataTable(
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
                            top:BorderSide(
                              color: Theme.of(context).secondaryHeaderColor, // Change divider color
                              width: .5, // Adjust thickness
                            ),
                          ),
                          columns: [
                            DataColumn(label: SizedBox(width: 0,)),
                            ...data.first.keys.map((key) => DataColumn(
                              label: RText(
                                text: key,
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: Theme.of(context).colorScheme.onPrimary
                                ),
                              ),
                            )),
                            DataColumn(label: RText(
                              text: "Action",
                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                  color: Theme.of(context).colorScheme.onPrimary
                              ),
                            ),),
                          ],
                          rows: data.asMap().entries.map((entry) {
                            int rowIndex = entry.key;
                            var row = entry.value;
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
                                    )
                                  ],
                                )),
                                ...row.values.map((value) => DataCell(
                                  RText(
                                    text: value.toString(),
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: Theme.of(context).secondaryHeaderColor
                                    ),),
                                )),
                                DataCell(Row(
                                  children: [
                                    RSVGIcon(
                                        imageName: "edit_icon",
                                        imagePath: "svg",
                                        width: 17,
                                        height: 17,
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
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                      Expanded(
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 125.0),
                                child: tableWidget(),
                              ),
                              Positioned(
                                bottom: 0.0,
                                child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).backgroundColor,
                                    ),
                                    child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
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
                                                )
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(top:10.0,left: 45),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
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
                                          Padding(
                                            padding: const EdgeInsets.only(top:15.0,bottom:10,left: 25),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.only(top:10.0),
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
                                                  padding: const EdgeInsets.only(top:7.0),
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
                                                  padding: const EdgeInsets.only(top:10.0),
                                                  child: RSVGIcon(
                                                      imageName: "move_column",
                                                      imagePath: "svg",
                                                      width: 14,
                                                      height: 14,
                                                      color: Theme.of(context).colorScheme.onPrimary
                                                  ),
                                                ),
                                                SizedBox(width:10),
                                                Padding(
                                                  padding: const EdgeInsets.only(top:7.0),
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
                                                  padding: const EdgeInsets.only(top:7.0),
                                                  child: RText(text: "Add",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 13,
                                                        color: Theme.of(context).colorScheme.onPrimary
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width:10),
                                                PopupMenuButton<int>(
                                                  tooltip: "",
                                                  constraints: BoxConstraints.tightFor(width: 177),
                                                  offset: Offset(0.0, 45),
                                                  padding: EdgeInsets.zero, // Remove default button padding
                                                  onSelected: (int selectedIndex) {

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
                                                                  /*(typeMenuArray[indexes] ==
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
                                                                    :*/ Container(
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
                                                        //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                                                        labelText: '',
                                                        isEndContainerShow: true,
                                                        height: 30,
                                                        width: 172,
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
                                                        suffixBoxContraints: const BoxConstraints(
                                                          minWidth: 20,
                                                          minHeight: 30,
                                                        ),
                                                        suffixIcon: Padding(
                                                          padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                          child: InkWell(
                                                              onTap:(){

                                                              },
                                                              child: Container(
                                                                decoration: BoxDecoration(
                                                                  color: Theme.of(context).dividerColor,
                                                                ),
                                                                child: Padding(
                                                                  padding: const EdgeInsets.all(4.0),
                                                                  child: RSVGIcon(
                                                                    imageName: "up_down_arrow",
                                                                    imagePath: "svg",
                                                                    height: 12.0,
                                                                    width: 12.0,
                                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                                  ),
                                                                ),
                                                              )
                                                          ),
                                                        ),
                                                        onChange: (val) {

                                                        },
                                                        onTab: (){

                                                        },
                                                      )
                                                  ),
                                                ),
                                                SizedBox(width:14),
                                                Padding(
                                                  padding: const EdgeInsets.only(top:7.0),
                                                  child: RText(text: "Column(s)",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 13,
                                                        color: Theme.of(context).colorScheme.onPrimary
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width:10),
                                                PopupMenuButton<int>(
                                                  tooltip: "",
                                                  constraints: BoxConstraints.tightFor(width: 177,),
                                                  offset: Offset(0.0, 45),
                                                  padding: EdgeInsets.zero, // Remove default button padding
                                                  onSelected: (int selectedIndex) {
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
                                                                  /*(typeMenuArray[indexes] ==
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
                                                                    :*/ Container(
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
                                                        //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                                                        labelText: '',
                                                        isEndContainerShow: true,
                                                        height: 30,
                                                        width: 172,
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
                                                        suffixBoxContraints: const BoxConstraints(
                                                          minWidth: 20,
                                                          minHeight: 30,
                                                        ),
                                                        suffixIcon: Padding(
                                                          padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                          child: InkWell(
                                                            onTap:(){

                                                            },
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                color: Theme.of(context).dividerColor,
                                                              ),
                                                              child: RSVGIcon(
                                                                imageName: "arrow_down",
                                                                imagePath: "svg",
                                                                height: 12.0,
                                                                width: 12.0,
                                                                color: Theme.of(context).colorScheme.onPrimary,
                                                              ),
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
                                                SizedBox(width:14),
                                                RContainerButton(
                                                  innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                  text: "Go",
                                                  height: 30, // Adjust as needed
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
                                                SizedBox(width:14),

                                              ],
                                            ),
                                          )
                                        ]
                                    )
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
          ],
        ),
      ),
    );

  }
  Widget tableWidget() {
    return ScrollConfiguration(
      behavior: MyCustomScrollBehavior(),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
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
              DataColumn(label: SizedBox(width: 0,)), // Empty for icons
              ...data.first.keys.map((key) => DataColumn(
                label: RText(
                  text: key,
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onPrimary
                  ),
                ),
              )),
              DataColumn(label: RText(
                text: "Action",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onPrimary
                ),
              ),),
            ],
            rows: data.asMap().entries.map((entry) {
              int rowIndex = entry.key;
              var row = entry.value;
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
                      )
                    ],
                  )),
                  ...row.values.map((value) => DataCell(
                    RText(
                      text: value.toString(),
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).secondaryHeaderColor
                      ),),
                  )),
                  DataCell(Row(
                    children: [
                      RSVGIcon(
                          imageName: "edit_icon",
                          imagePath: "svg",
                          width: 17,
                          height: 17,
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
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }


}


