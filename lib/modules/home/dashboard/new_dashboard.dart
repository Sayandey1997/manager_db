import 'package:flutter/cupertino.dart';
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

class NewDashboard extends StatefulWidget {

  const NewDashboard({super.key});

  @override
  State<NewDashboard> createState() => _NewDashboardState();
}

class _NewDashboardState extends State<NewDashboard> with TickerProviderStateMixin {
  ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);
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
        appBar: NewDashboardAppbar(),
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
                        onTileTapped:(type,name,node){
                          selectionLeftTileType.value=type!;
                          selectionLeftTileName.value=name!;
                          selectionSchema.value=node;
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
                                  : (MediaQuery.sizeOf(context).width - leftPanelWidth /*- rightPanelWidth*/).clamp(0, double.infinity),
                              child: ValueListenableBuilder<String>(
                                valueListenable: selectionLeftTileName,
                                builder: (context, _selectionLeftTileName, child) {
                                  print("_selectionLeftTileName:$_selectionLeftTileName");

                                  return _bodyWidget(selectionMax);
                                },
                              )
                          ),
                          /*Align(
                            alignment: Alignment.topRight,
                            child: Container(
                              color: ColorConstants.black20,
                              width: selectionMax
                                  ? MediaQuery.sizeOf(context).width - leftPanelWidth
                                  : rightPanelWidth,
                              child: NewDashboardRightPanel(
                                onMaxTapped: (onMaxTapped) {
                                  _selectionMax.value = onMaxTapped!;
                                },
                              ),
                            ),
                          ),*/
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

    return Column(
      children: [
        Expanded(
          child: Column(
            children: [
              Expanded(
                flex:7,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      RSVGIcon(
                        imageName: "dashboard",
                        imagePath: "svg",
                        boxFit: BoxFit.cover,// Custom icon color
                      ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        switchInCurve: Curves.easeInOut,
                        switchOutCurve: Curves.easeInOut,
                        child: Builder(
                          builder: (context) {
                            return SchemaScreen();
                            },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex:3,
                child: NewdashboardCommonQuerySection(),
              )
            ],
          ),
        ),

      ],
    );
  }


  @override
  void dispose() {
    super.dispose();
  }
}



