import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_checkBox.dart';
import 'package:sql_manager/r_widget/r_container.dart';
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
                                    RSVGIcon(
                                        imageName: "copy",
                                        imagePath: "svg",
                                        width: 17,
                                        height: 17,
                                        color: Theme.of(context).colorScheme.onPrimary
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
                                        imageName: "deletes",
                                        imagePath: "svg",
                                        width: 17,
                                        height: 17,
                                        color: Theme.of(context).colorScheme.onPrimary
                                    ),
                                    SizedBox(width:14),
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
                                ))
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                      Expanded(child: tableWidget()),
                      Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).backgroundColor,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top:20.0,left: 115),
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
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top:10.0,bottom:20,left: 135),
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
                                      imageName: "copy",
                                      imagePath: "svg",
                                      width: 14,
                                      height: 14,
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
                            )
                          ]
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
                      RSVGIcon(
                          imageName: "copy",
                          imagePath: "svg",
                          width: 17,
                          height: 17,
                          color: Theme.of(context).colorScheme.onPrimary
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
                          imageName: "deletes",
                          imagePath: "svg",
                          width: 17,
                          height: 17,
                          color: Theme.of(context).colorScheme.onPrimary
                      ),
                      SizedBox(width:14),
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


