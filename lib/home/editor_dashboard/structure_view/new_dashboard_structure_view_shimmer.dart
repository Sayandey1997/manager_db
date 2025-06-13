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
import 'package:quick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/dynamic_structure_data_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/dynamic_structure_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';
import 'package:shimmer_animation/shimmer_animation.dart';



class NewDashboardStructureViewShimmer extends StatefulWidget implements PreferredSizeWidget {

  const NewDashboardStructureViewShimmer({super.key});

  @override
  State<NewDashboardStructureViewShimmer> createState() => _NewDashboardStructureViewShimmerState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardStructureViewShimmerState extends State<NewDashboardStructureViewShimmer> {
  final ValueNotifier<int> _columnValue = ValueNotifier<int>(1);
  List<String> typeMenuArray = [
    "1","2"
  ];
  late HomeBloc homeBloc;
  List<Map<String, dynamic>> data = [];
  late DynamicStructureDataShimmer dataSource;
  List<GridColumn> columns = [];

  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
  }

  @override
  Widget build(BuildContext context) {
    for (int i = 0; i < 15; i++) {
      Map<String, dynamic> newRow = {};

      for (int j = 0; j < 15; j++) {
        newRow['Column $j'] = 'Value $j';
      }

      data.add(newRow);
    }
    dataSource = DynamicStructureDataShimmer(data, context);
    final columnNames = data.first.keys;

    if (data.isNotEmpty) {
      columns =[
        GridColumn(
          columnWidthMode: ColumnWidthMode.fitByColumnName,
          columnName: 'Checkbox',
          label: Container(
            decoration: BoxDecoration(
              color: AppThemes.color2,
              border: Border(
                right: BorderSide(color:AppThemes.color8, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left:12.0, right:8),
              child: Container(
                width: 40,
                height: 10,
                decoration: BoxDecoration(
                  color: AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
        GridColumn(
          columnWidthMode: ColumnWidthMode.fitByColumnName,
          columnName: 'Hash',
          label: Container(
            width: 50,
            decoration: BoxDecoration(
              color: AppThemes.color2,
              border: Border(
                right: BorderSide(color: AppThemes.color8, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left:8.0, right:8),
              child: Container(
                width: 70,
                height: 10,
                decoration: BoxDecoration(
                  color: AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              )
            ),
          ),
        ),
        ...columnNames.map((name) =>  GridColumn(
          columnName: name,
          label: Container(
            decoration: BoxDecoration(
              color: AppThemes.color2,
              border: Border(
                right: BorderSide(color: AppThemes.color8, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left:8.0, right:8.0),
              child: Container(
                width: 70,
                height: 10,
                decoration: BoxDecoration(
                  color: AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              )
            ),
          ),
        )),
        GridColumn(
          columnWidthMode: ColumnWidthMode.fitByColumnName,
          columnName: 'Action',
          label: Container(
            width: 150,
            decoration: BoxDecoration(
              color: AppThemes.color2,
              border: Border(
                right: BorderSide(color: AppThemes.color8, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left:8.0, right:8),
              child: Container(
                width: 70,
                height: 10,
                decoration: BoxDecoration(
                  color: AppThemes.color4,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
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
            child: Column(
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
                                    padding: const EdgeInsets.only(left: 12.0,top: 15,bottom: 15),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            color: AppThemes.color4,
                                            borderRadius: BorderRadius.circular(4),
                                          )
                                        ),
                                        SizedBox(width: 40,),
                                        Container(
                                            width: 85,
                                            height: 10,
                                            decoration: BoxDecoration(
                                              color: AppThemes.color4,
                                              borderRadius: BorderRadius.circular(4),
                                            )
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
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            maxHeight: 520,
                                          ),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Expanded( // <--- Here is the new Expanded widget
                                                child: Container(
                                                  width: MediaQuery.sizeOf(context).width - leftPanelWidth.value,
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
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ),
                                    ),
                                  ),
                                )

                              ],
                            ),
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
                                                      color: AppThemes.color4,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 10),
                                                Container(
                                                  width: 61,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 28),
                                                Container(
                                                  width: 78,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 14.0,),
                                                Container(
                                                  width: 9,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 5),
                                                Container(
                                                  width: 26,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 14),
                                                Container(
                                                  width: 9,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 5),
                                                Container(
                                                  width: 35,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 14),
                                                Container(
                                                  width: 9,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color4,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                SizedBox(width: 5),
                                                Container(
                                                  width: 44,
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
                                        ],
                                      ),
                                    )
                                ),
                              ),
                            ),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Container(
                                  decoration: BoxDecoration(
                                    color: AppThemes.color2,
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
                                              padding: const EdgeInsets.only(top:5.0,bottom:5,left: 12),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Padding(
                                                    padding: const EdgeInsets.only(top:4.0),
                                                    child: Container(
                                                        width: 11,
                                                        height: 10,
                                                        decoration: BoxDecoration(
                                                          color: AppThemes.color4,
                                                          borderRadius: BorderRadius.circular(4),
                                                        )
                                                    ),
                                                  ),
                                                  SizedBox(width:10),
                                                  Padding(
                                                    padding: const EdgeInsets.only(top:2.0),
                                                    child: Container(
                                                        width: 45,
                                                        height: 10,
                                                        decoration: BoxDecoration(
                                                          color: AppThemes.color4,
                                                          borderRadius: BorderRadius.circular(4),
                                                        )
                                                    ),
                                                  ),
                                                  SizedBox(width:14),
                                                  Padding(
                                                    padding: const EdgeInsets.only(top:5.0),
                                                    child: Container(
                                                        width: 11,
                                                        height: 10,
                                                        decoration: BoxDecoration(
                                                          color: AppThemes.color4,
                                                          borderRadius: BorderRadius.circular(4),
                                                        )
                                                    ),
                                                  ),
                                                  SizedBox(width:10),
                                                  Padding(
                                                    padding: const EdgeInsets.only(top:2.0),
                                                    child: Container(
                                                        width: 45,
                                                        height: 10,
                                                        decoration: BoxDecoration(
                                                          color: AppThemes.color4,
                                                          borderRadius: BorderRadius.circular(4),
                                                        )
                                                    ),
                                                  ),
                                                  SizedBox(width:14),
                                                  Padding(
                                                    padding: const EdgeInsets.only(top:2.0),
                                                    child: Container(
                                                        width: 35,
                                                        height: 10,
                                                        decoration: BoxDecoration(
                                                          color: AppThemes.color4,
                                                          borderRadius: BorderRadius.circular(4),
                                                        )
                                                    ),
                                                  ),
                                                  SizedBox(width:10),
                                                  Container(
                                                    height: 25,
                                                    width: 172,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color2,
                                                      border: Border.all(color: AppThemes.color8,),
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
                                                                      height: 10,
                                                                      decoration: BoxDecoration(
                                                                        color: AppThemes.color4,
                                                                        borderRadius: BorderRadius.circular(4),
                                                                      )
                                                                  );
                                                                }
                                                            ),
                                                          ),
                                                        ),
                                                        Container(
                                                            width: 25,
                                                            height: 10,
                                                            decoration: BoxDecoration(
                                                              color: AppThemes.color4,
                                                              borderRadius: BorderRadius.circular(4),
                                                            )
                                                        ),
                                                        SizedBox(width: 5,)
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width:14),
                                                  Padding(
                                                    padding: const EdgeInsets.only(top:2.0),
                                                    child: Container(
                                                        width: 85,
                                                        height: 10,
                                                        decoration: BoxDecoration(
                                                          color: AppThemes.color4,
                                                          borderRadius: BorderRadius.circular(4),
                                                        )
                                                    ),
                                                  ),
                                                  SizedBox(width:10),
                                                  Container(
                                                    width: 172.0,
                                                    height: 25.0,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color2,
                                                      border: Border.all(
                                                        color: AppThemes.color8,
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
                                                              color: AppThemes.color4,
                                                              borderRadius: BorderRadius.circular(4),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                  SizedBox(width:14),
                                                  Container(
                                                      width: 45,
                                                      height: 10,
                                                      decoration: BoxDecoration(
                                                        color: AppThemes.color4,
                                                        borderRadius: BorderRadius.circular(4),
                                                      )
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
                        ),
                      )
                    ],
                  ),
                ),
              ],
            )
        ),
      ),
    );

  }



}


