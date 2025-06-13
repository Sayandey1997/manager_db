import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/widgets.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



ValueNotifier<bool> editQueryStatus = ValueNotifier<bool>(false);
class NewDashboardCommonBrowseShimmer extends StatefulWidget implements PreferredSizeWidget {

  const NewDashboardCommonBrowseShimmer({super.key,});

  @override
  State<NewDashboardCommonBrowseShimmer> createState() => _NewDashboardCommonBrowseShimmerState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonBrowseShimmerState extends State<NewDashboardCommonBrowseShimmer> {


  ValueNotifier<List<int>> pageMenuArray = ValueNotifier([]);
  List<Map<String, dynamic>> data = [];
  late DynamicDataShimmer dataSource;
  List<GridColumn> columns = [];


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    for (int i = 0; i < 15; i++) {
      Map<String, dynamic> newRow = {};

      for (int j = 0; j < 20; j++) {
        newRow['Column $j'] = 'Value $j';
      }

      data.add(newRow);
    }
    dataSource = DynamicDataShimmer(data, context);
    final columnNames = data.first.keys;
    if (data.isNotEmpty) {
      columns = [
        GridColumn(
          columnWidthMode: ColumnWidthMode.fitByColumnName,
          columnName: 'actionactionactionaction',
          label: Container(
            width: 150,
            decoration: BoxDecoration(
              color: AppThemes.color2,
              border: Border(
                right: BorderSide(color:AppThemes.color8, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 12.0, right: 8),
              child:  Container(
                width: 50,
                height: 10,
                decoration: BoxDecoration(
                  color: AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
        ...columnNames.map((name) =>
            GridColumn(
              columnName: name,
              label: Container(
                decoration: BoxDecoration(
                  color: AppThemes.color2,
                  border: Border(
                    right: BorderSide( color: AppThemes.color8, width: .2), // Vertical divider color
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                  child:  Container(
                    width: 70,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppThemes.color4,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            )),

      ];
    }

    return Scaffold(
        body: Shimmer(
          duration: Duration(seconds: 2),
          color: Theme.of(context).shadowColor,
          colorOpacity: 0.3,
          enabled: true,
          child: Container(
              decoration: BoxDecoration(
                color: AppThemes.color2,
              ),
              height: double.infinity,
              width: double.infinity,
              child: Stack(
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
                              builder: (context, querySectionHeights, child) {
                                return Container(
                                  height: MediaQuery.sizeOf(context).height + querySectionHeights,
                                  padding: EdgeInsets.only(bottom: 60),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 12, right: 12.0, top: 10),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: 9,
                                                height: 10,
                                                decoration: BoxDecoration(
                                                  color: AppThemes.color4,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              ),
                                              SizedBox(width: 5.0),
                                              Container(
                                                width: 390,
                                                height: 10,
                                                decoration: BoxDecoration(
                                                  color: AppThemes.color4,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 10.0),
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: AppThemes.color5,
                                            borderRadius: BorderRadius.circular(0),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 12, right: 12.0, top: 10.0, bottom: 10.0),
                                            child:  SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    height: 10,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  ),
                                                  SizedBox(width: 5.0),
                                                  Container(
                                                    width: 9,
                                                    height: 10,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  ),
                                                  SizedBox(width: 5.0),
                                                  Container(
                                                    width: 38,
                                                    height: 10,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  ),
                                                  SizedBox(width: 5.0),
                                                  Container(
                                                    width: 68,
                                                    height: 10,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          )
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: AppThemes.color7,
                                        ),
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 12.0, right: 12.0, top: 8.0, bottom: 8.0),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  width: 9,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 8.0,),
                                                Container(
                                                  width: 110,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 14),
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
                                                      height: 450,
                                                      width: MediaQuery.of(context).size.width - leftPanelWidth.value,
                                                      decoration: BoxDecoration(
                                                        color: AppThemes.color2,
                                                      ),
                                                      child: SfDataGrid(
                                                        source: dataSource,
                                                        columns: columns,
                                                        columnWidthMode: ColumnWidthMode.auto,
                                                        gridLinesVisibility: GridLinesVisibility.none,
                                                        headerGridLinesVisibility: GridLinesVisibility.none,
                                                        rowHeight: 30,
                                                        headerRowHeight: 30,

                                                      )

                                                  ),
                                                ],
                                              )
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width - leftPanelWidth.value,
                          decoration: BoxDecoration(
                            color:AppThemes.color2,
                          ),
                          child: ScrollConfiguration(
                            behavior: MyCustomScrollBehavior(),
                            child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 7.0, bottom: 7),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 20.0, left: 12),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(top: 3.0),
                                              child: Container(
                                                width: 9,
                                                height: 10,
                                                decoration: BoxDecoration(
                                                  color:AppThemes.color4,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 10),
                                            Container(
                                              width: 61,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 28),
                                            Container(
                                              width: 78,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 14.0,),
                                            Container(
                                              width: 9,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Container(
                                              width: 26,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 14.0,),
                                            Container(
                                              width: 9,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Container(
                                              width: 26,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 14),
                                            Container(
                                              width: 9,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Container(
                                              width: 35,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 14),
                                            Container(
                                              width: 9,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Container(
                                              width: 44,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color:AppThemes.color4,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            SizedBox(width: 14),

                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                            ),
                          ),
                        ),
                        Container(
                          width: MediaQuery.of(context).size.width - leftPanelWidth.value,
                          decoration: BoxDecoration(
                            color:AppThemes.color5,
                          ),
                          child: ScrollConfiguration(
                            behavior: MyCustomScrollBehavior(),
                            child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 7.0, bottom: 7, left: 12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      ValueListenableBuilder<List<int>>(
                                          valueListenable: pageMenuArray,
                                          builder: (context, pages, child) {
                                            return Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.only(left: 0, top: 2.0),
                                                  child: Container(
                                                    width: 9,
                                                    height: 10,
                                                    decoration: BoxDecoration(
                                                      color:AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(left: 10, top: 2.0, right: 10),
                                                  child: Container(
                                                    width: 9,
                                                    height: 10,
                                                    decoration: BoxDecoration(
                                                      color:AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(left: 10,right: 10),
                                                  child: Container(
                                                    width: 56.0,
                                                    height: 12.0,
                                                    decoration: BoxDecoration(
                                                      color:AppThemes.color2,
                                                      border: Border.all(
                                                        color:AppThemes.color4,
                                                        width: 0.5,
                                                      ),
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    child:Center(
                                                      child: Row(
                                                        children: [
                                                          SizedBox(width: 6.0,),
                                                          Container(
                                                            width: 9.0,
                                                            height: 8.0,
                                                            decoration: BoxDecoration(
                                                              color:AppThemes.color4,
                                                              borderRadius: BorderRadius.circular(4),
                                                            ),
                                                          ),
                                                          Spacer(),
                                                          Container(
                                                            width: 9.0,
                                                            height: 8.0,
                                                            decoration: BoxDecoration(
                                                              color:AppThemes.color4,
                                                              borderRadius: BorderRadius.circular(4),
                                                            ),
                                                          ),
                                                          SizedBox(width: 6.0,),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(
                                                      left: 10, top: 2.0),
                                                  child: Container(
                                                    width: 9,
                                                    height: 10,
                                                    decoration: BoxDecoration(
                                                      color:AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(left: 10, top: 2.0),
                                                  child: Container(
                                                    width: 9,
                                                    height: 10,
                                                    decoration: BoxDecoration(
                                                      color:AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          }
                                      ),
                                      SizedBox(width: 27),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2.0),
                                        child: Container(
                                          width: 92,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            color:AppThemes.color4,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 10,right: 10),
                                        child: Container(
                                          width: 56.0,
                                          height: 12.0,
                                          decoration: BoxDecoration(
                                            color:AppThemes.color2,
                                            border: Border.all(
                                              color:AppThemes.color4,
                                              width: 0.5,
                                            ),
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child:Center(
                                            child: Row(
                                              children: [
                                                SizedBox(width: 6.0,),
                                                Container(
                                                  width: 11.0,
                                                  height: 8.0,
                                                  decoration: BoxDecoration(
                                                    color:AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                Spacer(),
                                                Container(
                                                  width: 9.0,
                                                  height: 8.0,
                                                  decoration: BoxDecoration(
                                                    color:AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 6.0,),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 14),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2.0),
                                        child: Container(
                                          width: 60,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            color:AppThemes.color4,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Container(
                                        width: 150.0,
                                        height: 12.0,
                                        decoration: BoxDecoration(
                                          color:AppThemes.color2,
                                          border: Border.all(
                                            color:AppThemes.color4,
                                            width: 0.5,
                                          ),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child:Center(
                                          child: Row(
                                            children: [
                                              SizedBox(width: 6.0,),
                                              Container(
                                                width: 85.0,
                                                height: 8.0,
                                                decoration: BoxDecoration(
                                                  color:AppThemes.color4,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 14),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2.0),
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 2.0),
                                          child: Container(
                                            width: 65,
                                            height: 10,
                                            decoration: BoxDecoration(
                                              color:AppThemes.color4,
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Container(
                                        width: 130.0,
                                        height: 12.0,
                                        decoration: BoxDecoration(
                                          color:AppThemes.color2,
                                          border: Border.all(
                                            color:AppThemes.color4,
                                            width: 0.5,
                                          ),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child:Center(
                                          child: Row(
                                            children: [
                                              SizedBox(width: 6.0,),
                                              Container(
                                                width: 26.0,
                                                height: 8.0,
                                                decoration: BoxDecoration(
                                                  color:AppThemes.color4,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              ),
                                              Spacer(),
                                              Container(
                                                width: 9.0,
                                                height: 8.0,
                                                decoration: BoxDecoration(
                                                  color:AppThemes.color4,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              ),
                                              SizedBox(width: 6.0,),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 14),

                                    ],
                                  ),
                                )
                            ),
                          ),
                        ),
                      ],
                    ),
                  )

                ],
              )
          ),
        )
    );
  }
}
