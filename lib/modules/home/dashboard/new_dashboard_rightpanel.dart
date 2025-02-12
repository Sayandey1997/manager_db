import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_rightPanel_tabbody.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';


class NewDashboardRightPanel extends StatefulWidget {
  final void Function(bool?)? onMaxTapped;

  const NewDashboardRightPanel({super.key,this.onMaxTapped});

  @override
  State<NewDashboardRightPanel> createState() => _NewDashboardRightPanelState();
}

class _NewDashboardRightPanelState extends State<NewDashboardRightPanel> {
  ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);

  TextEditingController searchController = TextEditingController();
  ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);
  ValueNotifier<int> selectedIndex1 = ValueNotifier<int>(0);

  final List<String> tabs = ['All', 'Success', 'Failed'];
  final List<Color> tabColors = [ColorConstants.white, ColorConstants.success10, ColorConstants.alert5];

  final List<String> tabs1 = ['All', 'Prod', 'Test'];
  final List<Color> tabColors1 = [ColorConstants.white, ColorConstants.success10, ColorConstants.alert5];

  @override
  void initState() {
    super.initState();
    searchController.addListener((){
    });
  }
  @override
  Widget build(BuildContext context) {
    return RContainer(
      height: MediaQuery.of(context).size.height,
      bgColor: ColorConstants.black20,
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: ColorConstants.black19,  // Border color
            width: 1.0,           // Border width
          ),
        ),
      ),

      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 11.0,),
            Padding(
              padding: const EdgeInsets.only(left:11.0, right:11.0),
              child: Row(
                children: [
                  RText(text: "Logs", style:
                  TextStyleTypography.typoNormalStyle14.copyWith(color: ColorConstants.white,
                      fontWeight: FontWeight.w500,fontSize: 14),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: (){
                      _selectionMax.value = !_selectionMax.value;
                      widget.onMaxTapped!(_selectionMax.value);
                    },
                    child: RSVGIcon(
                      imageName: "icon_maximize",
                      imagePath: "svg",
                      height: 24.0,
                      width: 24.0,
                    ),
                  ),
                  SizedBox(width: 10),
                  RSVGIcon(
                    imageName: "arrow_down",
                    imagePath: "svg",
                    height: 24.0,
                    width: 24.0,
                  ),

                ],
              ),
            ),
            const SizedBox(
              height: 17,
            ),
            const Divider(
              color: ColorConstants.black19,
              height: 1,
            ),
            const SizedBox(
              height: 17,
            ),
            Padding(
              padding: const EdgeInsets.only(left:11.0, right:11.0),
              child: Wrap(
                alignment: WrapAlignment.start,
                spacing: 10.0,
                runSpacing: 17.0,
                children: [
                  ScrollConfiguration(
                    behavior: MyCustomScrollBehavior(),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RContainer(
                            height: 34,
                            decoration: BoxDecoration(
                              color: ColorConstants.black23,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  RText(text: "Last 7", style: TextStyleTypography.typoNormalStyle14.copyWith(color: ColorConstants.white12,
                                      fontWeight: FontWeight.w500,fontSize: 14),
                                  ),
                                  SizedBox(width: 14,),
                                  RText(text: "days", style: TextStyleTypography.typoNormalStyle14.copyWith(color: ColorConstants.white12,
                                      fontWeight: FontWeight.w500,fontSize: 14),
                                  ),
                                  SizedBox(width: 4,),
                                  RSVGIcon(
                                    imageName: "arrow_down",
                                    imagePath: "svg",
                                    height: 16.0,
                                    width: 16.0,
                                    color: ColorConstants.white12,
                                  ),
                                ],),
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          RContainer(
                            height: 34,
                            decoration: BoxDecoration(
                                color: ColorConstants.black23,
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: ColorConstants.black25, width: 1)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  RSVGIcon(
                                    imageName: "icon_reload",
                                    imagePath: "svg",
                                    height: 24.0,
                                    width: 24.0,
                                    color: ColorConstants.white12,
                                  ),
                                ],),
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          RContainer(
                            height: 34,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                RText(text: "Refreshes in 56s", style: TextStyleTypography.typoNormalStyle14.copyWith(color: ColorConstants.white12,
                                    fontWeight: FontWeight.w500,fontSize: 14),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  RContainer(
                    height: 34,
                    decoration: BoxDecoration(
                      color: ColorConstants.black23,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                      child: ScrollConfiguration(
                        behavior: MyCustomScrollBehavior(),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ...List.generate(tabs.length, (index) {
                                return GestureDetector(
                                  onTap: () {
                                    selectedIndex.value = index;
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                    child: ValueListenableBuilder<int>(
                                      valueListenable: selectedIndex,
                                      builder: (context, _selectedIndex, child) {
                                        return _buildTabItem(
                                          tabs[index],
                                          '0',
                                          tabColors[index],
                                          _selectedIndex == index,
                                        );
                                      },
                                    )


                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  RContainer(
                    height: 34,
                    decoration: BoxDecoration(
                      color: ColorConstants.black23,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4.0, right: 4.0),
                      child: ScrollConfiguration(
                        behavior: MyCustomScrollBehavior(),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ...List.generate(tabs1.length, (index) {
                                return GestureDetector(
                                  onTap: () {
                                    selectedIndex1.value = index;
                                  },
                                  child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: ValueListenableBuilder<int>(
                                        valueListenable: selectedIndex1,
                                        builder: (context, _selectedIndex1, child) {
                                          return _buildTabItem(
                                            tabs1[index],
                                            null,
                                            null,
                                            _selectedIndex1 == index,
                                          );
                                        },
                                      )


                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 17,
            ),

            Padding(
              padding: const EdgeInsets.only(left:11.0, right:11.0),
              child: NewDashboardRightPanelTabBody(),
            )



          ],
        ),
      ),
    );
  }
  Widget _buildTabItem(String label,
      [String? counter, Color? color, bool isSelected = false]) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? ColorConstants.black24 : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          RText(
            text:label,
            style: TextStyleTypography.typoNormalStyle14.copyWith(color: isSelected ?ColorConstants.white12:ColorConstants.white14,
                fontWeight: FontWeight.w500,fontSize: 14),
          ),
          if (counter != null) ...[
            const SizedBox(width: 8),
            Container(
              decoration: BoxDecoration(
                color: color ?? Colors.white10,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left:4.0, right:4.0, bottom: 4.0),
                child: Center(
                  child: RText(
                    text: counter,
                    style: TextStyleTypography.typoNormalStyle12.copyWith(color: ColorConstants.black26,
                        fontWeight: FontWeight.w500,fontSize: 12),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

}


