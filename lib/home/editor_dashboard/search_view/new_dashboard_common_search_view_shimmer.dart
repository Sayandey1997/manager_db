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
import 'package:quick_diagram/home/editor_dashboard/insert_view/dynamic_Iinsert_data_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/search_view/dynamic_search_data_source_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/dynamic_structure_data_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/dynamic_structure_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/model/new_column_model.dart';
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



class NewDashboardCommonSearchViewShimmer extends StatefulWidget implements PreferredSizeWidget {

  const NewDashboardCommonSearchViewShimmer({super.key});

  @override
  State<NewDashboardCommonSearchViewShimmer> createState() => _NewDashboardInsertViewShimmerState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardInsertViewShimmerState extends State<NewDashboardCommonSearchViewShimmer> {
  final ValueNotifier<int> _columnValue = ValueNotifier<int>(1);
  List<String> typeMenuArray = [
    "1","2"
  ];
  late HomeBloc homeBloc;
  List<Map<String, dynamic>> data = [];
  late DynamicSearchDataSourceShimmer dataSource;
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
    dataSource = DynamicSearchDataSourceShimmer(data, context);
    final columnNames = data.first.keys;

    if (data.isNotEmpty) {
      columns =[
        GridColumn(
          columnWidthMode: ColumnWidthMode.fitByColumnName,
          columnName: 'Checkbox',
          label: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(
                right: BorderSide(color: Theme.of(context).secondaryHeaderColor, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left:25.0, right:8),
              child: Container(
                width: 40,
                height: 10,
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor,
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
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(
                right: BorderSide(color: Theme.of(context).secondaryHeaderColor, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
                padding: const EdgeInsets.only(left:8.0, right:8),
                child: Container(
                  width: 70,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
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
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(
                right: BorderSide(color: Theme.of(context).secondaryHeaderColor, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
                padding: const EdgeInsets.only(left:8.0, right:8.0),
                child: Container(
                  width: 70,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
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
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(
                right: BorderSide(color: Theme.of(context).secondaryHeaderColor, width: .2), // Vertical divider color

              ),
            ),
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left:8.0, right:8),
              child: Container(
                width: 70,
                height: 10,
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor,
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
              color: Theme.of(context).scaffoldBackgroundColor,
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
                                Expanded(
                                  child: Container(
                                    width: MediaQuery.sizeOf(context).width,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: SingleChildScrollView(
                                          scrollDirection: Axis.vertical,
                                          child: ConstrainedBox(
                                            constraints: BoxConstraints(
                                              maxHeight: MediaQuery.sizeOf(context).height,
                                            ),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded( // <--- Here is the new Expanded widget
                                                  child: Container(
                                                    width: MediaQuery.sizeOf(context).width - leftPanelWidth.value,
                                                    decoration: BoxDecoration(
                                                      color: Theme.of(context).scaffoldBackgroundColor,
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


