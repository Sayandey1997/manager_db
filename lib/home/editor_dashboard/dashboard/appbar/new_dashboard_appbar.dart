import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/Common/helper/navigation_helper.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/Common/common_all/theme_switch.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/editor_dashboard/common_view/change_save_popup.dart';
import 'package:quick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:quick_diagram/home/schema_screen/schema_screen.dart';
import 'package:quick_diagram/home/theme/bloc/bloc.dart';
import 'package:quick_diagram/home/theme/bloc/event.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';



class NewDashboardAppbar extends StatefulWidget implements PreferredSizeWidget {
  final Function(TextEditingController searchController, String searchValue)? onSearchController;
  final Function(bool isCreateTable)? onCreateTable;
  const NewDashboardAppbar({super.key, this.onCreateTable, this.onSearchController});

  @override
  State<NewDashboardAppbar> createState() => _NewDashboardAppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _NewDashboardAppbarState extends State<NewDashboardAppbar> {
  HomeBloc? homeBloc;
  ScrollController appBarController1= ScrollController();
  ScrollController appBarController2= ScrollController();
  TextEditingController searchController = TextEditingController();
  final GlobalKey _profileKeyDropDown = GlobalKey();
  List<String> items = ["Item 1"];
  OverlayEntry? _profileOverlayEntry;
  var headers, token, userId, prj, email, password, userName, keyImageUrl;

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context);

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
      //shadowColor: AppThemes.canvasBg,
      color: AppThemes.canvasBg,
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
                      focusColor: ColorConstants.transparent,
                      hoverColor: ColorConstants.transparent,
                      highlightColor: ColorConstants.transparent,
                      onTap: (){
                        var homeState = context.read<HomeBloc>().state;
                        Map<String, List<TablePositionModel>> currentPositions = Map.from(homeState.tablePositions);
                        Map<String, List<TablePositionModel>> initialPositions= initialTablePositions;
                        print("currentPositions::$currentPositions");
                        print("initialPositions::$initialPositions");

                        final isEqual = areTablePositionsEqual(currentPositions, initialPositions);

                        if (!isEqual) {
                          print('Changes detected!');

                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (BuildContext context) {
                              return ChangesSaveDialog(
                                onCancelTap: () {
                                  print("initialPositions::$initialPositions");
                                  context.read<HomeBloc>().add(TablePositionsEvent(tablePositions: initialPositions, dbId: Constants.schemaDbId));
                                  homeBloc!.add(DatabaseDetailsEvent(params: {
                                    "inputData": {
                                      "db_name": Constants.schemaDbName,
                                      "db_id": Constants.schemaDbId,
                                    }
                                  }));
                                  Navigator.pop(context);
                                  CustomNavigationHelper.router.go(
                                    CustomNavigationHelper.diagramDashboardPath,
                                  );
                                },
                                onOKTap: () {
                                  initialPositions = currentPositions;
                                  context.read<HomeBloc>().add(TablePositionsEvent(tablePositions: initialPositions, dbId: Constants.schemaDbId));
                                  homeBloc!.add(DatabaseDetailsEvent(params: {
                                    "inputData": {
                                      "db_name": Constants.schemaDbName,
                                      "db_id": Constants.schemaDbId,
                                    }
                                  }));
                                  CustomNavigationHelper.router.go(
                                    CustomNavigationHelper.diagramDashboardPath,
                                  );
                                },
                              );
                            },
                          );
                        } else {
                          print('No changes.');
                          CustomNavigationHelper.router.go(
                            CustomNavigationHelper.diagramDashboardPath,
                          );
                        }
                      },
                      child: RContainer(
                          marginLeft: 18,
                          marginRight: 21,
                          child: RSVGIcon(
                            imageName: "icon_home",
                            imagePath: "svg",
                            height: 24.0,
                            width: 24.0,
                            color: AppThemes.color9,
                          )),
                    ),
                    RText(text: "Database Manager", style: TextStyleTypography.typoBoldStyle16.copyWith(fontStyle: FontStyle.italic),  color: AppThemes.color9,),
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
                              print("isHovered::${isHovered}");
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
                                    color: AppThemes.color9,
                                  ),
                                ),
                                suffixBoxContraints: const BoxConstraints(
                                  minWidth: 24,
                                  minHeight: 24,
                                ),
                                isEndContainerShow: true,
                                height: 31,
                                width: 300,
                                textColor: AppThemes.color9,
                                contentPadding: const EdgeInsets.only(
                                    left: 14.0, top: 4.0, right: 14, bottom: 4),
                                enabled: true,
                                cursorColor: AppThemes.color9,
                                bgColor: AppThemes.color6,
                                hintTextColor: AppThemes.color8,
                                fontSize: 14,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "Search",
                                borderWidth: 1.0,
                                borderColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                borderType: BorderType.Default,
                                textFieldDecorationFilled: true,
                                isSetting: true,
                                fontWeight: FontWeight.w400,
                                inputType: InputType.Text,
                                isDropDownShow: false,
                                inputTextSuffixShow: false,
                                onChange: (val) {
                                  if(widget.onSearchController!=null){
                                    widget.onSearchController!(searchController,val);
                                  }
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
                        SizedBox(width: 10.0,),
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
                                    bgColor: isHovered? AppThemes.color7 : AppThemes.color6,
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
                                      color:AppThemes.color9,
                                    ),
                                  ),
                                  Positioned(
                                    right: 4,
                                    top: -1,
                                    child: RContainer(
                                      padding: 4,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Theme.of(context).colorScheme.primaryFixed,
                                      ),
                                      child: RText(
                                        text: '2',
                                        style: Theme.of(context).textTheme.bodySmall,
                                        color: AppThemes.notificationCountColor,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          }
                        ),
                        SizedBox(
                          width: 10,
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
                                      color:AppThemes.color9,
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
          child: HoverBuilder(
              builder: (isHovered) {
              return Container(
                color: isHovered? AppThemes.profileShade : AppThemes.profileShade, // Apply color here instead of RContainer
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
              );
            }
          ),
        ),
        if (index != listSize)
          const SizedBox(
            width: 6.0,
          ),
      ],
    );
  }
  bool areTablePositionsEqual(
      Map<String, List<TablePositionModel>> a,
      Map<String, List<TablePositionModel>> b,
      ) {
    if (a.length != b.length) return false;

    for (final key in a.keys) {
      if (!b.containsKey(key)) return false;

      final listA = a[key]!;
      final listB = b[key]!;

      if (listA.length != listB.length) return false;

      for (int i = 0; i < listA.length; i++) {
        if (listA[i] != listB[i]) return false;
      }
    }

    return true;
  }
}


