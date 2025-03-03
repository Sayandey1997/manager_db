import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_appbar.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_common_appbar.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_common_query_section.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_rightpanel.dart';
import 'package:sql_manager/modules/home/common_screen/schema_screen.dart';
import 'package:sql_manager/modules/home/common_screen/table_details_screen.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_left_panel.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

import '../common_screen/create_common_table.dart';

class NewDashboard extends StatefulWidget {

  const NewDashboard({super.key});

  @override
  State<NewDashboard> createState() => _NewDashboardState();
}

class _NewDashboardState extends State<NewDashboard> with TickerProviderStateMixin {
  ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);
  ValueNotifier<double> bottomPanelHeight = ValueNotifier<double>(200);
  ValueNotifier<bool> isCreateTable = ValueNotifier<bool>(false);
  double leftPanelWidth = 300;
  double rightPanelWidth = 300;
  double appbarSize = 74;
  ValueNotifier<String> selectionLeftTileType = ValueNotifier<String>("");
  ValueNotifier<String> selectionLeftTileName = ValueNotifier<String>("");
  ValueNotifier<DatabaseModel?> selectionSchema = ValueNotifier<DatabaseModel?>(null);
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: NewDashboardAppbar(
          onCreateTable: (isCreatedTable){
            isCreateTable.value = isCreatedTable;
          },
        ),
        body: Container(
          color: ColorConstants.blackOlive,
          child: ScrollConfiguration(
            behavior: MyCustomScrollBehavior(),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    color: ColorConstants.black20,
                    width: leftPanelWidth,
                    child: NewDashboardLeftPanel(
                        onCreateTable: (isCreatedTable){
                          isCreateTable.value = isCreatedTable;
                        },
                        onTileTapped:(type,name,node,isCreatedTable){
                          selectionLeftTileType.value=type!;
                          selectionLeftTileName.value=name!;
                          selectionSchema.value=node;
                          isCreateTable.value = isCreatedTable;
                        }
                    ),
                  ),
                  ValueListenableBuilder<bool>(
                    valueListenable: _selectionMax,
                    builder: (context, selectionMax, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(  // Use SizedBox instead of Expanded
                              width: selectionMax
                                  ? 0
                                  : (MediaQuery.sizeOf(context).width).clamp(0, double.infinity),
                              child: ValueListenableBuilder<String>(
                                valueListenable: selectionLeftTileName,
                                builder: (context, _selectionLeftTileName, child) {
                                  print("_selectionLeftTileName:$_selectionLeftTileName");

                                  return _bodyWidget(selectionMax);
                                },
                              )
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        )


      ),
    );
  }

  Widget _bodyWidget(bool selectionMax) {
    return Stack(
      children: [
        Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset("assets/icons/db_background.png",fit: BoxFit.cover),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      switchInCurve: Curves.easeInOut,
                      switchOutCurve: Curves.easeInOut,
                      child: Builder(
                        builder: (context) {
                          return SchemaScreen(
                            onCreateTable: (isCreatedTable){
                              isCreateTable.value = isCreatedTable;
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        ValueListenableBuilder<bool>(
          valueListenable: isCreateTable,
          builder: (context, _isCreateTable, child) {
            return Visibility(
              visible: _isCreateTable,
              child: Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: CreateCommonTable(isCreateTable: _isCreateTable,)
              ),
            );
          },
        ),

        ValueListenableBuilder<double>(
          valueListenable: bottomPanelHeight,
          builder: (context, height, child) {
            return Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3.0),
                    child: Container(
                      width: double.infinity,
                      height: height,
                      decoration: BoxDecoration(
                        color: ColorConstants.black0,
                      ),
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: ColorConstants.black20,
                              border: Border(
                                top: BorderSide(
                                  color: ColorConstants.black33,
                                  width: 1.0,
                                ),
                              ),
                            ),
                          ),
                          /// Query Section Content
                          Expanded(child: NewdashboardCommonQuerySection()),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onVerticalDragUpdate: (details) {
                      // Update height while dragging
                      double newHeight = bottomPanelHeight.value - details.primaryDelta!;
                      newHeight = newHeight.clamp(64, MediaQuery.sizeOf(context).height-100); // Min 100px, Max 500px
                      bottomPanelHeight.value = newHeight;
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right:335.0),
                      child: Container(
                        width: 44,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.white54,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }



  @override
  void dispose() {
    super.dispose();
  }
}



