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

class NewDashboardCommonBrowse extends StatefulWidget implements PreferredSizeWidget {

  const NewDashboardCommonBrowse({super.key});

  @override
  State<NewDashboardCommonBrowse> createState() => _NewDashboardCommonBrowseState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonBrowseState extends State<NewDashboardCommonBrowse> {
  List<String> typeMenuArray = [
    "1","2"
  ];
  final List<Map<String, String>> data = [
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},
    {'redoq_csd_client_product_ld': '121323', 'redoq_csd_client_ld': '1004', 'redoq_csd_vendor_ld': '1', 'telecaller_id':"0",'redoq_csd_client_product_Agent_ld':"1",'redoq_csd_client': '0', 'redoq_csd_client_product_Number_of_License': ''},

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
                      Container(
                        width: MediaQuery.sizeOf(context).width,
                        color: Theme.of(context).colorScheme.onSurface,
                        child: Padding(
                          padding: const EdgeInsets.only(top:7.0,bottom:7,left: 25),
                          child: RInputText(
                            readOnly: true,
                            maxLines: 100,
                            //controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                            labelText: '',
                            isEndContainerShow: true,
                            height: 30,
                            width: MediaQuery.sizeOf(context).width,
                            contentPadding: const EdgeInsets.only(
                                left: 0.0, top: 4.0, right: 4, bottom: 4),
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
                            borderType: BorderType.none,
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
                          ),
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
                          ),
                          columns: [
                            DataColumn(label: RSVGIcon(
                                imageName: "t_icon",
                                imagePath: "svg",
                                width: 17,
                                height: 17,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),),
                            ...data.first.keys.map((key) => DataColumn(
                              label: RText(
                                text: key,
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: Theme.of(context).colorScheme.onPrimary
                                ),
                              ),
                            ))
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
                                ...row.values.map((value) => DataCell(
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
                        ),
                      ),
                      Expanded(child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 140.0),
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
                                        padding: const EdgeInsets.only(top:20.0,left: 25,bottom: 20.0),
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
                                            SizedBox(width:5),
                                            RText(text: "Check all",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 13,
                                                  color: Theme.of(context).colorScheme.onPrimary
                                              ),
                                            ),
                                            SizedBox(width:20),
                                            RText(
                                              text: "with selected",
                                              style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: Theme.of(context).secondaryHeaderColor
                                              ),),
                                            SizedBox(width: 14.0,),
                                            RSVGIcon(
                                                imageName: "copy",
                                                imagePath: "svg",
                                                width: 16,
                                                height: 16,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),SizedBox(width:5),
                                            RText(text: "Copy",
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
                                            RText(text: "Edit",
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
                                            RText(text: "Delete",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 13,
                                                  color: Theme.of(context).colorScheme.onPrimary
                                              ),
                                            ),
                                            SizedBox(width:14),
                                            RSVGIcon(
                                                imageName: "export",
                                                imagePath: "svg",
                                                width: 12,
                                                height: 14,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                            SizedBox(width:5),
                                            RText(text: "Export",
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
                                        padding: const EdgeInsets.only(top:20.0,bottom:20),
                                        child: Container(
                                          width: MediaQuery.sizeOf(context).width,
                                          color: Theme.of(context).colorScheme.onSurface,
                                          child: Padding(
                                            padding: const EdgeInsets.only(top:7.0,bottom:7,left: 25),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                PopupMenuButton<int>(
                                                  tooltip: "",
                                                  constraints: BoxConstraints.tightFor(width: 56),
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
                                                                 Container(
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
                                                        width: 56,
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
                                                        suffixBoxContraints: const BoxConstraints(
                                                          minWidth: 20,
                                                          minHeight: 30,
                                                        ),
                                                        suffixIcon: Padding(
                                                          padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                          child: InkWell(
                                                              onTap:(){

                                                              },
                                                              child: RSVGIcon(
                                                                imageName: "arrow_down",
                                                                imagePath: "svg",
                                                                height: 12.0,
                                                                width: 12.0,
                                                                color: Theme.of(context).secondaryHeaderColor,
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
                                                PopupMenuButton<int>(
                                                  tooltip: "",
                                                  constraints: BoxConstraints.tightFor(width: 56,),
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
                                                                  Container(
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
                                                        width: 56,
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
                                                        suffixBoxContraints: const BoxConstraints(
                                                          minWidth: 20,
                                                          minHeight: 30,
                                                        ),
                                                        suffixIcon: Padding(
                                                          padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                          child: InkWell(
                                                            onTap:(){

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
                                                PopupMenuButton<int>(
                                                  tooltip: "",
                                                  constraints: BoxConstraints.tightFor(width: 70,),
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
                                                                  Container(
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
                                                        width: 70,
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
                                                        suffixBoxContraints: const BoxConstraints(
                                                          minWidth: 20,
                                                          minHeight: 30,
                                                        ),
                                                        suffixIcon: Padding(
                                                          padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                          child: InkWell(
                                                            onTap:(){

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
                                                        onChange: (val) {

                                                        },
                                                        onTab: (){

                                                        },
                                                      )
                                                  ),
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
                        ],
                      )),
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
              DataColumn(label: RSVGIcon(
                  imageName: "t_icon",
                  imagePath: "svg",
                  width: 17,
                  height: 17,
                  color: Theme.of(context).colorScheme.onPrimary
              ),), // Empty for icons
              ...data.first.keys.map((key) => DataColumn(
                label: RText(
                  text: key,
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onPrimary
                  ),
                ),
              ))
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
                  ...row.values.map((value) => DataCell(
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
          ),
        ),
      ),
    );
  }


}


