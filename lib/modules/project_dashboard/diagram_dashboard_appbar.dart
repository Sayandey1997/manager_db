import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/common_screen/theme_switch.dart';
import 'package:sql_manager/modules/home/theme/bloc/bloc.dart';
import 'package:sql_manager/modules/home/theme/bloc/event.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';


class DiagramDashboardAppbarPanel extends StatefulWidget implements PreferredSizeWidget {
  final Function(TextEditingController searchController, String searchValue)? onSearchController;
  final Function(bool isCreateTable)? onCreateTable;
  const DiagramDashboardAppbarPanel({super.key, this.onCreateTable, this.onSearchController});

  @override
  State<DiagramDashboardAppbarPanel> createState() => _DiagramDashboardAppbarPanelState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _DiagramDashboardAppbarPanelState extends State<DiagramDashboardAppbarPanel> {

  ScrollController appBarController1= ScrollController();
  ScrollController appBarController2= ScrollController();
  TextEditingController searchController = TextEditingController();
  final GlobalKey _profileKeyDropDown = GlobalKey();
  List<String> items = ["Item 1"];


  @override
  void initState() {
    super.initState();

  }

  @override
  void dispose(){
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Set item width and max items for calculation
    const double itemWidth = 34; // Example width per item
    const int maxItemsToShow = 3;
    // Calculate dynamic width
    double dynamicWidth = (items.length > maxItemsToShow ? maxItemsToShow : items.length) * itemWidth;
    return Material(
      elevation: 8,
      shadowColor: Theme.of(context).colorScheme.shadow,
      color: Theme.of(context).colorScheme.primary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: ScrollConfiguration(
              behavior: MyCustomScrollBehavior(),
              child: SingleChildScrollView(
                controller: appBarController1,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    RContainer(
                        marginLeft: 18,
                        marginRight: 21,
                        child: RSVGIcon(
                          imageName: "icon_home",
                          imagePath: "svg",
                          height: 24.0,
                          width: 24.0,
                          color: Theme.of(context).colorScheme.onPrimary,
                        )),
                    RText(text: "Database Manager", style: TextStyleTypography.typoBoldStyle16.copyWith(fontStyle: FontStyle.italic), color: Theme.of(context).colorScheme.onPrimary),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            flex: 6,
            child: SizedBox(
              height: 60.0,
              child: Align(
                alignment: Alignment.centerRight,
                child: ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: SingleChildScrollView(
                    controller: appBarController2,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ThemeSwitch(
                          onToggle: (isOn) {
                            context.read<ThemeBloc>().add( ToggleThemeEvent());
                          },
                          isOn: context.read<ThemeBloc>().state.themeData==AppThemes.darkTheme,

                        ),
                        SizedBox(width: 10,),
                        /*Padding(
                          padding: const EdgeInsets.only(left:10.0, right:10.0, top: 10.0, bottom: 10.0),
                          child: Container(
                            width: 1, // Thickness of the divider
                            height: double.infinity, // Full height
                              color:Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),*/
                        RContainer(
                          //width: 36,
                          height: 31,
                          bgColor: Theme.of(context).cardColor,
                          borderRadius: 4.0,
                          paddingLeft: 10,
                          paddingRight: 10,
                          paddingBottom: 7,
                          paddingTop: 7,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              RSVGIcon(
                                imageName: "even_contact",
                                imagePath: "svg",
                                height: 17.0,
                                width: 17.0,
                                color:Theme.of(context).colorScheme.onPrimary,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left:12.0, right:12.0),
                                child: Container(
                                  width: .5, // Thickness of the divider
                                  height: double.infinity, // Full height
                                  color:Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                              RSVGIcon(
                                imageName: "print_frame",
                                imagePath: "svg",
                                height: 17.0,
                                width: 17.0,
                                color:Theme.of(context).colorScheme.onPrimary,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left:12.0, right:12.0),
                                child: Container(
                                  width: .5, // Thickness of the divider
                                  height: double.infinity, // Full height
                                  color:Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                              RSVGIcon(
                                imageName: "setting",
                                imagePath: "svg",
                                height: 17.0,
                                width: 17.0,
                                color:Theme.of(context).colorScheme.onPrimary,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10,),
                        /*Padding(
                          padding: const EdgeInsets.only(left:10.0, right:10.0, top: 10.0, bottom: 10.0),
                          child: Container(
                            width: 1, // Thickness of the divider
                            height: double.infinity, // Full height
                            color:Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),*/
                        RContainerButton(
                          text: "Create New Team",
                          height: 31, // Adjust as needed
                          bgColor: Theme.of(context).cardColor,
                          borderRadius: 4.0,
                          isIconSvg: true,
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
                            color:Theme.of(context).colorScheme.onPrimary,
                          ),
                          onPressed: () {

                          },
                        ),
                        const SizedBox(
                          width: 18.0,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )

        ],
      ),
    );
  }


}
