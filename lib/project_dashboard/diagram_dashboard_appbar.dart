import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/Common/common_all/theme_switch.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/event.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';




class DiagramDashboardAppbarPanel extends StatefulWidget implements PreferredSizeWidget {
  final Function(TextEditingController searchController, String searchValue)? onSearchController;
  final Function(bool isCreateTable)? onCreateTable;
  const DiagramDashboardAppbarPanel({super.key, this.onCreateTable, this.onSearchController});

  @override
  State<DiagramDashboardAppbarPanel> createState() => _DiagramDashboardAppbarPanelState();

  @override
  Size get preferredSize => const Size.fromHeight(55);
}

class _DiagramDashboardAppbarPanelState extends State<DiagramDashboardAppbarPanel> {

  ScrollController appBarController1= ScrollController();
  ScrollController appBarController2= ScrollController();
  TextEditingController searchController = TextEditingController();
  final GlobalKey _profileKeyDropDown = GlobalKey();
  List<String> items = ["Item 1"];
  var userName;
  String currentWorkspaceName = "D D";
  ScrollController _scrollController= new ScrollController();


  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose(){
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Set item width and max items for calculation
    const double itemWidth = 34; // Example width per item
    const int maxItemsToShow = 3;
    // Calculate dynamic width
    double dynamicWidth = (items.length > maxItemsToShow ? maxItemsToShow : items.length) * itemWidth;
    return BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
        return BlocConsumer<ConnectivityBloc, ConnectivityState>(
          listener: (context, state) {
            if (state is ConnectivityLoadSuccess) {
              if (state.isConnected == false) {
                showToastMessage(context, false, "No Network Connection");
              }
            }
          },
          builder: (context, state) {
            if (state is ConnectivityLoadSuccess) {
              // isNetworkConnected = state.isConnected;
              if (state.isConnected == true) {
                return Container(
                  decoration: BoxDecoration(
                    color: AppThemes.color1,
                    border: Border(
                      bottom: BorderSide(
                        color: AppThemes.color4,
                        width: 1.0, // thickness of the border
                      ),
                    ),
                  ),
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
                                InkWell(
                                  splashColor: ColorConstants.transparent,
                                  highlightColor: ColorConstants.transparent,
                                  hoverColor: ColorConstants.transparent,
                                  onTap: () {
                                    CustomNavigationHelper.router.pushReplacement(
                                      CustomNavigationHelper.dashboardPath,
                                    );
                                  },
                                  child: RContainer(
                                      marginLeft: 18,
                                      marginRight: 21,
                                      child: RSVGIcon(
                                        imageName: "icon_home",
                                        imagePath: "svg",
                                        height: 24.0,
                                        width: 24.0,
                                        color: AppThemes.color9
                                      )),
                                ),
                                RText(text: "Database Manager", style: TextStyleTypography.typoBoldStyle16.copyWith(fontWeight: FontWeight.w700, fontSize: 16), color: AppThemes.color9),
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
                                    Padding(
                                      padding: const EdgeInsets.only(left: 11.0, right: 11.0,),
                                      child: HoverBuilder(
                                          builder: (isHovered) {
                                            return RInputText(
                                              labelText: '',
                                              controller: searchController,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 12.0, right: 8.0),
                                                child: RSVGIcon(
                                                  imageName: "icon_search",
                                                  imagePath: "svg",
                                                  height: 16.0,
                                                  width: 16.0,
                                                  color: AppThemes.color8,
                                                ),
                                              ),
                                              suffixBoxContraints: const BoxConstraints(
                                                minWidth: 36,
                                                minHeight: 31,
                                              ),
                                              isEndContainerShow: true,
                                              height: 31,
                                              width: 300,
                                              textColor: AppThemes.color9,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 14.0, top: 4.0, right: 14, bottom: 4),
                                              enabled: true,
                                              cursorColor: AppThemes.color9,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: AppThemes.color8,
                                              fontSize: 12,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "Search",
                                              borderWidth: 0.5,
                                              borderColor: isHovered? AppThemes.blueHoverColor : AppThemes.color8,
                                              focusColor: isHovered? AppThemes.blueHoverColor : AppThemes.color8,
                                              borderType: BorderType.Default,
                                              textFieldDecorationFilled: true,
                                              isSetting: true,
                                              fontWeight: FontWeight.w400,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              onChange: (val) {

                                              },
                                            );
                                          }
                                      ),
                                    ),
                                    ThemeSwitch(
                                      onToggle: (isOn) {
                                        context.read<ThemeBloc>().add(ToggleThemeEvent());
                                      },
                                      isOn: context.read<ThemeBloc>().state.themeData==AppThemes.darkTheme,

                                    ),
                                    HoverBuilder(
                                        builder: (isHovered) {
                                          return InkWell(
                                            splashColor: ColorConstants.transparent,
                                            focusColor: ColorConstants.transparent,
                                            hoverColor: ColorConstants.transparent,
                                            highlightColor: ColorConstants.transparent,
                                            onTap: (){},
                                            child: Stack(
                                              children: [
                                                RContainer(
                                                  width: 36,
                                                  height: 31,
                                                  bgColor: isHovered? AppThemes.color7 : ColorConstants.transparent,
                                                  borderRadius: 4.0,
                                                  paddingLeft: 10,
                                                  paddingRight: 10,
                                                  paddingBottom: 7,
                                                  paddingTop: 7,
                                                  child: RSVGIcon(
                                                    imageName: "icon_notification",
                                                    imagePath: "svg",
                                                    height: 22.0,
                                                    width: 22.0,
                                                    color:AppThemes.color8,
                                                  ),
                                                ),
                                                Positioned(
                                                  right: 2,
                                                  top: -2,
                                                  child: RContainer(
                                                    padding: 4,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color:  AppThemes.fixColor3,
                                                    ),
                                                    child: RText(
                                                      text: '2',
                                                      style: TextStyleTypography.typoBoldStyle16.copyWith(fontWeight: FontWeight.w500, fontSize: 12),
                                                      color: AppThemes.fixColor1,
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        }
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    HoverBuilder(
                                        builder: (isHovered) {
                                          return Container(
                                            width: 31,
                                            height: 31,
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4),
                                              color: isHovered ? AppThemes.color7 : ColorConstants.transparent,
                                            ),
                                            child: Center(
                                              child: RSVGIcon(
                                                imageName: '9_dot_menu',
                                                color: AppThemes.color8,
                                                imagePath: "svg",
                                                height: 16,
                                                width: 16,
                                              ),
                                            ),
                                          );
                                        }
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    HoverBuilder(
                                        builder: (isHovered) {
                                          return Container(
                                            height: 31,
                                            padding: EdgeInsets.only(left: 3, right: 6),
                                            decoration:  BoxDecoration(
                                              borderRadius: BorderRadius.circular(4),
                                              color: isHovered? AppThemes.color7:ColorConstants.transparent, // Switch handle color
                                            ),
                                            child: InkWell(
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
                                                    color:AppThemes.color8,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        }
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
              } else {
                return const SizedBox();
              }
            } else {
              return const SizedBox();
            }
          },
        );
      }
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

  String nameHeading(String name) {
    String ans = '';
    List<String> tmp = name.split(' ');
    if (name == '') return '';
    if (tmp.length == 1) return tmp[0][0].toUpperCase();
    for (int i = 0; i < 2; i++) {
      ans += tmp[i][0].toUpperCase();
    }
    return ans;
  }

}
