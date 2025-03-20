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
  var userName;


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

         /* Expanded(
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
                        *//*Padding(
                          padding: const EdgeInsets.only(left:10.0, right:10.0, top: 10.0, bottom: 10.0),
                          child: Container(
                            width: 1, // Thickness of the divider
                            height: double.infinity, // Full height
                              color:Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),*//*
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
                        *//*Padding(
                          padding: const EdgeInsets.only(left:10.0, right:10.0, top: 10.0, bottom: 10.0),
                          child: Container(
                            width: 1, // Thickness of the divider
                            height: double.infinity, // Full height
                            color:Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),*//*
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
          )*/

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
                        Padding(
                          padding: const EdgeInsets.only(left: 11.0, right: 11.0,),
                          child: RInputText(
                            labelText: '',
                            controller: searchController,
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(left: 12.0, right: 8.0),
                              child: RSVGIcon(
                                imageName: "icon_search",
                                imagePath: "svg",
                                height: 16.0,
                                width: 16.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            suffixBoxContraints: const BoxConstraints(
                              minWidth: 24,
                              minHeight: 24,
                            ),
                            isEndContainerShow: true,
                            height: 31,
                            width: 300,
                            textColor: Theme.of(context).colorScheme.onPrimary,
                            contentPadding: const EdgeInsets.only(
                                left: 14.0, top: 4.0, right: 14, bottom: 4),
                            enabled: true,
                            cursorColor: Theme.of(context).colorScheme.onPrimary,
                            bgColor: AppThemes.getCardColor(),
                            hintTextColor: Theme.of(context).unselectedWidgetColor,
                            fontSize: 14,
                            verticalGap: 14,
                            cornerRadius: 4,
                            hintTextString: "Search",
                            borderWidth: 0,
                            borderColor: AppThemes.getCardColor(),
                            focusColor: AppThemes.getCardColor(),
                            fontWeight: FontWeight.w400,
                            inputType: InputType.Text,
                            isDropDownShow: false,
                            inputTextSuffixShow: false,
                            onChange: (val) {

                            },
                          ),
                        ),
                        ThemeSwitch(
                          onToggle: (isOn) {
                            context.read<ThemeBloc>().add( ToggleThemeEvent());
                          },
                          isOn: context.read<ThemeBloc>().state.themeData==AppThemes.darkTheme,

                        ),
                        SizedBox(width: 10.0,),
                        Stack(
                          children: [
                            RContainer(
                              width: 36,
                              height: 31,
                              bgColor: Theme.of(context).cardColor,
                              borderRadius: 4.0,
                              paddingLeft: 10,
                              paddingRight: 10,
                              paddingBottom: 7,
                              paddingTop: 7,
                              child: RSVGIcon(
                                imageName: "icon_notification",
                                imagePath: "svg",
                                height: 17.0,
                                width: 17.0,
                                color:Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            Positioned(
                              right: 4,
                              top: -2,
                              child: RContainer(
                                padding: 4,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: ColorConstants.information0,
                                ),
                                child: RText(
                                  text: '2',
                                  style: Theme.of(context).textTheme.bodySmall,
                                  color: ColorConstants.white,
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        InkWell(
                          splashColor: ColorConstants.transparent,
                          focusColor: ColorConstants.transparent,
                          hoverColor: ColorConstants.transparent,
                          highlightColor: ColorConstants.transparent,
                          onTap: () {},
                          child: Row(
                            key: _profileKeyDropDown,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // const SizedBox(
                              //   width: 12.0,
                              // ),
                              RContainer(
                                width: dynamicWidth,
                                height: 31,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: items.length,
                                  physics:const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return RContainer(
                                      child: contributionWidget(context, index, items.length),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(
                                width: 2.0,
                              ),
                              RSVGIcon(
                                imageName: "icon_arrow_down",
                                imagePath: "svg",
                                height: 8.0,
                                width: 10.0,
                                color:Theme.of(context).colorScheme.onPrimary,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 28.0,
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

  Widget contributionWidget(BuildContext context, int index, int listSize) {
    Color? batchBgColor;
    Color? batchTextColor;
    if(!checkEmpty(userName)){
      BatchColor getColor=batchColor(userName[0].toString());
      batchBgColor=getColor.bgColor;
      batchTextColor=getColor.textColor;
    }
    return Row(
      children: [
        ClipOval(
          child: Container(
            color: ColorConstants.indigo, // Apply color here instead of RContainer
            child: RContainer(
              height: 30.0,
              width: 30.0,
              child: Align(
                alignment: Alignment.center,
                child: RSVGIcon(
                  imageName: "n_image",
                  imagePath: "svg",
                  height: 15.0,
                  width: 10,
                ),
              ),
            ),
          ),
        ),
        if (index != listSize)
          const SizedBox(
            width: 6.0,
          ),
      ],
    );
  }
}
