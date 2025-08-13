import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/view/home_screen_main.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_event.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_settings_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_settings_event.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_settings_state.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_state.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/model/page_settings_data.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_dropdown.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../model/get_pages_data.dart';

class SettingsPopup extends StatefulWidget {
  final Color? backgroundColor;
  final Color? borderColor;
  final double? dialogWidth;
  final double? dialogHeight;
  final bool? isManageSettings;
  final int? projectId;
  final String? pageId;
  final List<TextEditingController>? controller;

  const SettingsPopup({super.key, this.backgroundColor, this.borderColor, this.dialogWidth, this.dialogHeight, this.isManageSettings, this.projectId, this.pageId, this.controller});

  @override
  State<SettingsPopup> createState() => _SettingsPopupState();
}

class _SettingsPopupState extends State<SettingsPopup> {
  String selectedPageString = '';

  // int deletedPageIndex = 0;
  int totalPageItemsLength = 0;
  int totalSettingsItemsLength = 0;
  var pageSettingsBloc;
  List<SettingsInputData>? settingsInputData;
  List<String> pageItems = [];
  PageSettingsData? pageSettingsData;
  final ScrollController _scrollController = new ScrollController();

  // 'default_page',
  // 'default_header',
  // 'default_footer',
  // 'site_name',
  // 'page_title',
  // 'page_description',
  // 'page_image',
  // 'page_favicon',
  // 'page_name',
  // ];

  // List<Map<String, dynamic>> settingsList = [
  //   {
  //     "id": 1,
  //     "s_no": "1",
  //     "isDropDownShow": false,
  //     "pageName": "Test 1",
  //   },
  //   {
  //     "id": 2,
  //     "s_no": "2",
  //     "isDropDownShow": true,
  //     "pageName": "Test 2",
  //   },
  // ];

  @override
  void initState() {
    super.initState();
    //  print("widget.controller ${widget.controller!.length}");
    //  print("widget.widget.projectId ${widget.projectId}");

    pageSettingsBloc = BlocProvider.of<PageSettingsBloc>(context);
    BlocProvider.of<PageBloc>(context).add(FetchPageDataEvent(getDeviceType(parent: currentPlatform), "0", projectID: widget.projectId.toString()));
  }

  late List<Pages> pages;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PageSettingsBloc, PageSettingsState>(
      builder: (context, state) {
        //  print("state builder $state");
        if (state is PageSettingsInitialState) {
          return Container();
        } else if (state is PageSettingsLoadedState) {
          return BlocBuilder<PageBloc, PageState>(builder: (context, pState) {
            if (!pState.isLoading) {
              pages = BlocProvider.of<PageBloc>(context).state.pages;
              pageSettingsData = pageSettingsBloc.pageDataModel;
              settingsInputData = [];
              settingsInputData = pageSettingsBloc.pageSettingsInputData;
              pageItems = pageSettingsData!.settingMaster!;
              totalSettingsItemsLength = pageSettingsData!.setting!.length;
              totalPageItemsLength = pageItems.length;
              if (pageItems.isNotEmpty) {
                selectedPageString = pageItems[0];
              }
              return settingsItem(settingsInputData, pages);
            } else {
              return Container();
            }
          });
        } else {
          return Container();
        }
      },
    );
  }

  Widget settingsItem(List<SettingsInputData>? settingItems, List<Pages> pages) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: containerDecoration(
              bgColor: widget.backgroundColor ??  AppThemes.color2,
              radius: 4,
              borderColor: widget.borderColor ?? AppThemes.color8,
            ),
            padding: const EdgeInsets.only(left: 31.0, right: 31.0, top: 31.0, bottom: 5.0),
            child: RColumn(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RText(
                      text: widget.isManageSettings! ? "Manage Settings" : "Page Settings",
                      color:  AppThemes.color9,
                      style: TextStyleTypography.typoSemiBoldStyle18,
                    ),
                    Row(
                      children: [
                        if (widget.isManageSettings!) ...[
                          InkWell(
                            onTap: () {},
                            child: RContainer(
                              height: 30,
                              paddingLeft: 10,
                              paddingRight: 10,
                              paddingTop: 7,
                              paddingBottom: 7,
                              // alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color:  AppThemes.appBlueColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: commonTextWidget(
                                context,
                                'cache',
                                "svg",
                                6,
                                'Create Cache',
                                () {
                                  pageSettingsBloc.add(CreatePageSettingsCacheEvent(widget.projectId.toString()));
                                  // widget.onLogoutTapped!();
                                },
                                textStyle: AppThemes.frontStyle12().copyWith(
                                  color: ColorConstants.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                        ],
                        InkWell(
                          highlightColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: RContainer(
                            width: 24,
                            height: 24,
                            alignment: Alignment.topRight,
                            child: InkWell(
                              onTap: () {
                                widget.controller!.clear();
                                settingsInputData!.clear();
                                settingItems!.clear();
                                widget.controller!.add(TextEditingController(text: ""));
                                Navigator.pop(context);
                              },
                              child: Padding(
                                padding: EdgeInsets.all(7),
                                child: RSVGIcon(
                                  imageName: "cross",
                                  imagePath: "svg",
                                  color:  AppThemes.color9,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                RText(
                  text: widget.isManageSettings! ? "Manage your project settings" : "Manage your page settings",
                  color: AppThemes.color8,
                  style: TextStyleTypography.typoSemiBoldStyle12,
                ),
                const SizedBox(
                  height: 30,
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.35,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: RColumn(
                      alignment: Alignment.topLeft,
                      children: [
                        ListView.builder(
                          itemCount: settingItems!.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            if (settingsInputData![index].cmsSettingValue != "") {
                              // print(settingsInputData![index].cmsSettingValue);
                              widget.controller!.add(TextEditingController(text: settingsInputData![index].cmsSettingValue));
                            } else {
                              widget.controller!.add(TextEditingController(text: ""));
                            }

                            return RColumn(
                              children: [
                                RContainer(
                                  marginBottom: 10,
                                  width: 768,
                                  height: 57,
                                  decoration: ShapeDecoration(
                                    color: AppThemes.color2,
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                        width: 1,
                                        color: AppThemes.color4,
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  child: RRow(
                                    paddingLeft: 20,
                                    paddingRight: 20,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      RText(
                                        width: 30,
                                        text: '${index + 1}',
                                        color: AppThemes.color9,
                                        style: TextStyleTypography.typoSemiBoldStyle12,
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      settingItems[index].cmsSettingId == "0"
                                          ? RContainer(
                                              borderColor: ColorConstants.secondaryColor4,
                                              child: RDropdown(
                                                menuItemColor:AppThemes.color4,
                                                bgColor: AppThemes.color2,
                                                padding: EdgeInsets.zero,
                                                borderColor: Colors.transparent,
                                                hintPadding: const EdgeInsets.only(left: 14, top: 0, right: 14, bottom: 0),
                                                // hasBorder: false,
                                                showCheckIcon: true,
                                                cornerRadius: 4,
                                                alignment: Alignment.centerLeft,
                                                activeColor:AppThemes.color8,
                                                style: AppThemes.frontStyle12(color:AppThemes.color9),
                                                expandIcon: RSVGIcon(
                                                  imageName: "direction_up",
                                                  imagePath: "svg",
                                                  width: 20,
                                                  height: 20,
                                                  color: AppThemes.color9,
                                                ),
                                                icon: RSVGIcon(
                                                  imageName: "down_arrow",
                                                  imagePath: "svg",
                                                  width: 20,
                                                  height: 20,
                                                  color: AppThemes.color9,
                                                ),
                                                height: Constants.widgetHeight,
                                                width: 145,
                                                selectedValue: selectedPageString,
                                                items: pageItems,
                                                itemAsString: (item) => item,
                                                onChanged: (value) {
                                                  print("value $value");
                                                  selectedPageString = value;
                                                  print("selectedPageString $selectedPageString");
                                                },
                                                hint: pageItems.isNotEmpty ? pageItems[0] : "",
                                              ),
                                            )
                                          : RText(
                                              width: 140,
                                              paddingLeft: 14,
                                              paddingRight: 14,
                                              alignment: Alignment.centerLeft,
                                              text: settingItems[index].cmsSettingKey ?? "",
                                              color: AppThemes.color9,
                                              style: TextStyleTypography.typoSemiBoldStyle12,
                                            ),
                                      const SizedBox(
                                        width: 80,
                                      ),
                                      RDropdown<Pages>(
                                        height: Constants.widgetHeight,
                                        width: 118.0,
                                        bgColor: AppThemes.color2,
                                        menuItemColor:AppThemes.color4,
                                        borderColor: Colors.transparent,
                                        isRightContent: false,
                                        rightText: "",
                                        showCheckIcon: true,
                                        selectedValue: findSelectedPage(settingItems[index].cmsSettingValue ?? "", pages),
                                        items: pages,
                                        cornerRadius: 4,
                                        iconWidth: 17.0,
                                        hintPadding: const EdgeInsets.only(left: 14),
                                        padding: const EdgeInsets.only(left: 14.0),
                                        itemAsString: (item) => item.cmsPageName ?? "NA",
                                        alignment: Alignment.centerLeft,
                                        activeColor:AppThemes.color8,
                                        style: AppThemes.frontStyle12(color:AppThemes.color9),
                                        hint: findSelectedPage(settingItems[index].cmsSettingValue ?? "", pages)?.cmsPageName ?? "Select Page",
                                        expandIcon: RSVGIcon(
                                          imageName: "direction_up",
                                          imagePath: "svg",
                                          width: 20,
                                          height: 20,
                                          color: AppThemes.color9
                                        ),
                                        icon: RSVGIcon(
                                          imageName: "down_arrow",
                                          imagePath: "svg",
                                          width: 20,
                                          height: 20,
                                            color: AppThemes.color9
                                        ),
                                        marginRight: 12,
                                        onChanged: (Pages? newValue) {
                                          setState(() {
                                            widget.controller![index].text = newValue?.cmsPageId ?? "";
                                            /*var onClick= selectedNode?.onClick??{};
                                            onClick['destination'] = newValue?.cmsPageSlug;
                                            var updatedNode = selectedNode?.copyWith(onClick: onClick);
                                            debugPrint("updatedNode:destination: ${jsonEncode(updatedNode)}");
                                            qNodeBloc.add(UpdateSelectedNodeEvent(selectedNode: updatedNode!));
                                            qNodeBloc.add(QNodeUpdateEvent(updateWidgetNode: updatedNode));*/
                                          });
                                        },
                                      ),
                                      const SizedBox(
                                        width: 39,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          if (widget.controller![index].text != "") {
                                            pageSettingsBloc.add(AddPageSettingsDataEvent(
                                                widget.pageId!,
                                                settingsInputData![index].cmsSettingId != null ? settingsInputData![index].cmsSettingId! : "0",
                                                settingItems[index].cmsSettingKey??"",
                                                widget.controller![index].text,
                                                widget.projectId.toString()));
                                          } else {
                                            showToastMessage(ctx!, false, "Please enter setting value");
                                          }
                                        },
                                        child: HoverBuilder(
                                            builder: (hover) {
                                              return Container(
                                                height: 32,
                                                alignment: Alignment.center,
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                                decoration: ShapeDecoration(
                                                  shape: RoundedRectangleBorder(
                                                    side: BorderSide(
                                                      width: 1,
                                                      color:hover? AppThemes.color9:AppThemes.color4,
                                                    ),
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                ),
                                                child: RText(
                                                  text: settingItems[index].cmsSettingId == "0" ? 'Add' : 'Update',
                                                  textAlign: TextAlign.center,
                                                  color: hover? AppThemes.color9:AppThemes.color8,
                                                  style: AppThemes.frontStyle12(),
                                                ),
                                              );
                                            }
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 12,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          pageSettingsBloc.add(AddPageSettingsDataEvent(
                                              widget.pageId!,
                                              settingsInputData![index].cmsSettingId != null ? settingsInputData![index].cmsSettingId! : "0",
                                              settingItems[index].cmsSettingKey != null ? settingItems[index].cmsSettingKey! : selectedPageString,
                                              "",
                                              widget.projectId.toString()));
                                          widget.controller![index].text = "";
                                          // setState(() {});
                                        },
                                        child: HoverBuilder(
                                          builder: (hover) {
                                            return Container(
                                              height: 32,
                                              alignment: Alignment.center,
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(
                                                    width: 1,
                                                    color:hover? AppThemes.color9:AppThemes.color4,
                                                  ),
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              ),
                                              child:  RSVGIcon(
                                                imageName: "delete",
                                                imagePath: "svg",
                                                height: 15,
                                                width: 15,
                                                color: hover?AppThemes.errorColor:AppThemes.color9,
                                              ),
                                            );
                                          }
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (settingItems.length != (totalPageItemsLength + totalSettingsItemsLength)) ...[
          Padding(
            padding: const EdgeInsets.only(left: 31.0, bottom: 31),
            child: Container(
              alignment: Alignment.centerLeft,
              child: InkWell(
                onTap: _addSetting,
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(5),
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1,
                        color: AppThemes.color8,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: RSVGIcon(
                    imageName: "add",
                    imagePath: "svg",
                    width: 24,
                    height: 24,
                    color:  AppThemes.color9,
                  ),
                ),
              ),
            ),
          ),
        ]
      ],
    );
  }

  void _addSetting() async {
                  widget.controller!.clear();
                  settingsInputData!.add(
                    SettingsInputData(
                      cmsSettingId: "0",
                      cmsPageId: widget.pageId,
                      cmsSettingKey: pageItems[0],
                      cmsSettingValue: "",
                    ),
                  );
                  setState(() {});
                  if (_scrollController.offset < _scrollController.position.maxScrollExtent) {
                    var scrollPosition = _scrollController.position;
                    await _scrollController.animateTo(
                      scrollPosition.maxScrollExtent + 70.0,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                    );
                  }
                }
}
