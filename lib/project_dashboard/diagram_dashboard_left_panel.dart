import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/common_screen/create_project_popup.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_bloc.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_event.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';



class DiagramDashboardLeftPanel extends StatefulWidget {
  //final void Function(int?)? onTapped;
  final void Function(int sectionIndex,String sectionName, String item)? onTapped;
  final VoidCallback? onLogoutTapped;
  final String? leftItemsName;

  const DiagramDashboardLeftPanel(
      {super.key, this.onTapped, required this.onLogoutTapped, this.leftItemsName});

  @override
  State<DiagramDashboardLeftPanel> createState() => _DiagramDashboardLeftPanelState();
}

class _DiagramDashboardLeftPanelState extends State<DiagramDashboardLeftPanel> {
  ValueNotifier<String> _profileName = ValueNotifier<String>("Profile name");
  ValueNotifier<String> _selectionTitle = ValueNotifier<String>("My Diagrams");
  late ProjectBloc projectBloc;
  List<Map<String, dynamic>> leftMenuList = [
    {
      "section": "Main Boards",
      "items": [
        {
          "id": 1,
          "title": "My Diagrams",
          "prefix_icon": "my_diagram",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 2,
          "title": "Shared with Me",
          "prefix_icon": "share",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 3,
          "title": "Kuick",
          "prefix_icon": "folder",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 4,
          "title": "Project Name",
          "prefix_icon": "folder",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 5,
          "title": "Create new Project",
          "prefix_icon": "file_plus",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
      ],
    },
  ];
  List<Map<String, dynamic>> leftSubMenuList = [
    {
      "section": "Others",
      "items": [
        {
          "id": 1,
          "title": "My Favorites",
          "prefix_icon": "star1",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
        {
          "id": 2,
          "title": "Browse Templates",
          "prefix_icon": "browser_display",
          "suffix_icon": "",
          "prefix_icon_color": "0xFF6E6B67",
          "suffix_icon_color": "0xFFFFFFFF",
          "title_color": "0xFF6E6B67",
        },
      ],
    },
  ];
  TextEditingController connectionController = TextEditingController(text:jsonEncode(Constants.workspaceConnection));

  @override
  void initState() {
    Future.microtask(() async {
      await getPreference();
    });
    super.initState();
  }
  getPreference() async {
    projectBloc= BlocProvider.of<ProjectBloc>(context,listen: false);

    //print("getPreferencesdfd::${await HiveDBService().hiveGetString('userName')}");
    String loggedInUserName = await HiveDBService().hiveGetString(HiveConstants.userName)??"Profile name";
    _profileName.value=loggedInUserName;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
        return Column(
          children: [
            // Scrollable content
            Expanded(
              flex: 90,
              child: RContainer(
                height: MediaQuery.sizeOf(context).height,
                bgColor: Theme.of(context).scaffoldBackgroundColor,
                child: ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Logo Section
                        const SizedBox(height: 27),
                        Padding(
                          padding:
                          const EdgeInsets.only(left: 19.0, right: 19.0),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: leftMenuList.length,
                            itemBuilder: (context, index) {
                              final section = leftMenuList[index]['section'];
                              final items = leftMenuList[index]['items']
                              as List<Map<String, dynamic>>;

                              return ToggleableSection(
                                  section: section,
                                  items: items,
                                  onTapped: (index1) {
                                    _selectionTitle.value =
                                    items[index1]['title'];
                                    // print("items[index1]['title']${items[index1]['title']}");
                                    widget.onTapped!(index, section,
                                        items[index1]['title']);
                                  },
                                  sectionIndex: index,
                                  selectionTitle: widget.leftItemsName==null?_selectionTitle.value:
                                  widget.leftItemsName=="New Connection" || widget.leftItemsName=="Edit Connection"?"My Diagrams":widget.leftItemsName!
                              );
                            },
                          ),
                        ),
                        /*widget.leftItemsName == 'Project Overview' ||
                            widget.leftItemsName == 'General Setup' ||
                            widget.leftItemsName == 'SEO' ||
                            widget.leftItemsName == 'Domain' ||
                            widget.leftItemsName == 'Analytics' ||
                            widget.leftItemsName == 'Members'
                            ? Padding(
                          padding: const EdgeInsets.only(
                              left: 19.0, right: 19.0),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: AlwaysScrollableScrollPhysics(),
                            itemCount: leftSubMenuList.length,
                            itemBuilder: (context, index) {
                              final section =
                              leftSubMenuList[index]['section'];
                              final items = leftSubMenuList[index]
                              ['items']
                              as List<Map<String, dynamic>>;

                              return ToggleableSection(
                                  section: section,
                                  items: items,
                                  onTapped: (index1) {
                                    _selectionTitle.value =
                                    items[index1]['title'];
                                    // print("items[index1]['title']${items[index1]['title']}");
                                    widget.onTapped!(index, section,
                                        items[index1]['title']);
                                  },
                                  sectionIndex: index,
                                  selectionTitle:
                                  widget.leftItemsName ??
                                      _selectionTitle.value);
                            },
                          ),
                        )
                            : Container()*/
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 19.0, right: 19.0),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: AlwaysScrollableScrollPhysics(),
                            itemCount: leftSubMenuList.length,
                            itemBuilder: (context, index) {
                              final section =
                              leftSubMenuList[index]['section'];
                              final items = leftSubMenuList[index]
                              ['items']
                              as List<Map<String, dynamic>>;

                              return ToggleableSection(
                                  section: section,
                                  items: items,
                                  onTapped: (index1) {
                                    _selectionTitle.value =
                                    items[index1]['title'];
                                    // print("items[index1]['title']${items[index1]['title']}");
                                    widget.onTapped!(index, section,
                                        items[index1]['title']);
                                  },
                                  sectionIndex: index,
                                  selectionTitle: widget.leftItemsName==null?_selectionTitle.value:
                                  widget.leftItemsName=="New Connection"?"My Diagrams":widget.leftItemsName!
                              );
                            },
                          ),
                        ),
                        /*Padding(
                          padding: const EdgeInsets.only(
                              left: 19.0, right: 19.0),
                          child: HoverBuilder(
                            builder: (isHovered) {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  RText(
                                    text: "Connection:",
                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AppThemes.color9
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  RInputText(
                                    labelText: '',
                                    controller: connectionController,
                                    isEndContainerShow: true,
                                    //height: 200,
                                    maxLines: 500,
                                    width: 271,
                                    enabled: true,
                                    cursorColor: AppThemes.color9,
                                    textColor: AppThemes.color9,
                                    bgColor: AppThemes.color5,
                                    isSetting: true,
                                    textFieldDecorationFilled: true,
                                    hintTextColor: AppThemes.color8,
                                    borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                    focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                    borderType: BorderType.Default,
                                    contentPadding: const EdgeInsets.only(left: 10.0, top: 6.0, right: 10, bottom: 6),
                                    errorMessage: "Enter Connection json",
                                    //isValidationRequired: true,
                                    fontSize: 12,
                                    verticalGap: 14,
                                    cornerRadius: 4,
                                    hintTextString: "Connection Json",
                                    borderWidth: 1,
                                    fontWeight: FontWeight.w400,
                                    inputType: InputType.Text,
                                    isDropDownShow: false,
                                    inputTextSuffixShow: false,
                                    onEditingComplete: () {},
                                    onValued: (val) {},
                                    onChange: (String value) async {

                                    },
                                  ),
                                ],
                              );
                            }
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 19.0, right: 19.0, top:10),
                          child: Align(
                            alignment: Alignment.topRight,
                            child: HoverBuilder(
                                builder: (isHovered) {
                                  return RContainerButton(
                                    innerPadding: EdgeInsets.only(left: 10,right: 10),
                                    text: "Connect",
                                    height: 25,
                                    width: 82,
                                    bgColor:  isHovered? AppThemes.blueHoverColor:AppThemes.appBlueColor,
                                    borderRadius: 4.0,
                                    isIconSvg: false,
                                    svgIconLeft: Padding(
                                      padding: const EdgeInsets.only(left:5.0),
                                      child: RSVGIcon(
                                        imageName: "contact_plus",
                                        imagePath: "svg",
                                        color:AppThemes.color9,
                                        height: 15,
                                        width: 15,
                                      ),
                                    ),
                                    textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppThemes.notificationCountColor
                                    ),
                                    onPressed: (){
                                      saveConnection();

                                    },
                                  );
                                }
                            ),
                          ),
                        ),*/
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 76,
              child: RContainer(
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  border: Border(top: BorderSide(color: Theme.of(context).dividerColor,  width: 1,)),
                ),

                // bgColor: AppThemes.getBackgroundColor(),
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    top: 10,
                    right: 16.0,
                    bottom: 16,
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: ClipOval(
                      child: RContainer(
                        bgColor: AppThemes.getCardColor(),
                        child: CachedNetworkImage(
                          imageUrl:
                          "https://images.pexels.com/photos/64221/flower-sunflower-karnataka-india-64221.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2",
                          width: 44.0,
                          height: 44.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ), // Widget displayed at the start
                    title: ValueListenableBuilder(
                      valueListenable: _profileName,
                      builder: (context,profileName,child) {
                        return RText(
                          text: profileName,
                          style: AppThemes.frontStyle14().copyWith(
                            fontWeight: FontWeight.w400,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        );
                      }
                    ), // Main title
                    subtitle: RText(
                      text: "Admin",
                      style: AppThemes.frontStyle12().copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.getTabTextColor(),
                      ),
                    ), // Subtitle (optional)
                    trailing: RPopupMenuButton(
                      offset: Offset(20, -60),
                      backgroundColor: AppThemes.color5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.0),
                        side: BorderSide(
                          color: AppThemes.color4, width: 0.8,
                        ),
                      ),
                      tooltip: "",
                      clipBehavior: Clip.none,
                      children: [
                        RContainer(
                          paddingLeft: 10.0,
                          paddingTop: 5.0,
                          paddingBottom: 5.0,
                          paddingRight: 10.0,
                          child: Row(
                            children: [
                              RText(
                                maxLines: 1,
                                text: "Profile",
                                style: AppThemes.frontStyle12().copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9
                                ),)
                            ],
                          ),
                        ),
                        RContainer(
                          paddingLeft: 10.0,
                          paddingRight: 10.0,
                          paddingTop: 5.0,
                          paddingBottom: 5.0,
                          child: Row(
                            children: [
                              RText(
                                maxLines: 1,
                                text: "Members",
                                style: AppThemes.frontStyle12().copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9
                                ),
                              ),
                            ],
                          ),
                        ),
                        RContainer(
                          paddingLeft: 10.0,
                          paddingRight: 10.0,
                          paddingTop: 5.0,
                          paddingBottom: 5.0,
                          child: Row(
                            children: [
                              RText(
                                maxLines: 1,
                                text: "Logout",
                                style: AppThemes.frontStyle12().copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      onTap: [
                            () {
                          //widget.onTapped!(0, 'Main Boards', 'Profile');
                        },
                            () {
                          //widget.onTapped!(0, 'Main Boards', 'Members');
                        },
                            () {
                          if (widget.onLogoutTapped != null) {
                            widget.onLogoutTapped!();
                          } else {
                            // Logout not tapped!
                          }
                        },
                      ],
                      child: RSVGIcon(
                        imageName: "icon_more",
                        imagePath: "svg",
                        height: 25,
                        width: 25,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                    onTap: () {
                      // Callback for tap events
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      }
    );
  }

  Future<void> saveConnection() async {
    try {
      final jsonString = connectionController.text;
      final jsonMap = jsonDecode(jsonString);

      // Validate top-level key 'inputData'
      if (jsonMap is! Map<String, dynamic> ||
          !jsonMap.containsKey('inputData') ||
          jsonMap['inputData'] is! Map<String, dynamic>) {
        throw FormatException("Missing or invalid 'inputData'");
      }

      final inputData = jsonMap['inputData'] as Map<String, dynamic>;

      // Validate required fields in inputData
      if (!inputData.containsKey('host') || inputData['host'] is! String ||
          !inputData.containsKey('port') || inputData['port'] is! int ||
          !inputData.containsKey('user') || inputData['user'] is! String ||
          !inputData.containsKey('password') || inputData['password'] is! String ||
          !inputData.containsKey('multipleStatements') || inputData['multipleStatements'] is! bool ||
          !inputData.containsKey('charset') || inputData['charset'] is! String ||
          !inputData.containsKey('timezone') || inputData['timezone'] is! String) {
        throw FormatException("Invalid 'inputData' fields");
      }

      // Fire the event with validated inputData
      projectBloc.add(ConnectionEvent(params: {
        "inputData": inputData,
      }));

      // Update constants and headers
      Constants.workspaceConnection = jsonMap;
      showToastMessage(context, true, "Connection changed");
      setHeadersData(xToken: {"inputData": inputData});

    } catch (e) {
      showToastMessage(context, false, "Invalid connection");
      print("Invalid JSON: $e");
    }
  }


}

class ToggleableSection extends StatefulWidget {
  final String section;
  final List<Map<String, dynamic>> items;
  final ValueChanged<int> onTapped;
  final int sectionIndex;
  final String selectionTitle;

  const ToggleableSection({
    Key? key,
    required this.section,
    required this.items,
    required this.onTapped,
    required this.sectionIndex,
    required this.selectionTitle,
  }) : super(key: key);

  @override
  _ToggleableSectionState createState() => _ToggleableSectionState();
}

class _ToggleableSectionState extends State<ToggleableSection> {
  ValueNotifier<bool> _isExpanded = ValueNotifier<bool>(true);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isExpanded,
      builder: (context, isExpanded, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Title with Toggle
            InkWell(
              onTap: () {
                _isExpanded.value = !_isExpanded.value;
              },
              child: Row(
                children: [
                  RText(
                    text: widget.section,
                    style: AppThemes.frontStyle12().copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_down
                        : Icons.keyboard_arrow_up,
                    size: 17.0,
                    color: Theme.of(context).colorScheme.onPrimary,
                  )
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Toggleable Items
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: isExpanded
                  ? Column(
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: widget.section== "Main Boards" ? widget.items.length-1 : widget.items.length,
                        itemBuilder: (context, index1) {
                      return Column(
                        children: [
                          RContainer(
                            height: 32,
                            paddingTop: 6,
                            paddingBottom: 6,
                            paddingLeft: 12,
                            paddingRight: 12,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: widget.items[index1]['title'] ==
                                    widget.selectionTitle
                                    ? ColorConstants.blue
                                    : AppThemes.getCardColor()),
                            child: commonPrefixSuffixTextWidget(
                              context,
                              widget.items[index1]
                              ['prefix_icon'], // Accessing the image
                              "svg",
                              16,
                              widget.items[index1]
                              ['title'], // Accessing the title
                                  () {
                                widget.onTapped(index1);
                              },
                              widget.items[index1]
                              ['suffix_icon'], // Accessing the image
                              "svg",
                              widget.items[index1]['prefix_icon_color'],
                              widget.items[index1]['suffix_icon_color'],
                              widget.items[index1]['title_color'],
                              widget.selectionTitle,
                              20,
                              20,
                              16,
                              16,
                            ),
                          ),
                          const SizedBox(height: 4),
                        ],
                      );
                                      },
                                    ),
                      widget.section== "Main Boards"?
                      RContainer(
                        height: 32,
                        paddingTop: 6,
                        paddingBottom: 6,
                        paddingLeft: 12,
                        paddingRight: 12,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: widget.items[widget.items.length-1]['title'] ==
                                widget.selectionTitle
                                ? ColorConstants.blue
                                : AppThemes.getCardColor()),
                        child: commonPrefixSuffixTextWidget(
                          context,
                          widget.items[widget.items.length-1]
                          ['prefix_icon'], // Accessing the image
                          "svg",
                          16,
                          widget.items[widget.items.length-1]
                          ['title'], // Accessing the title
                              () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return CreateProjectPopup(
                                      onTap: (value) {

                                      },
                                    );
                                  },
                                );
                          },
                          widget.items[widget.items.length-1]
                          ['suffix_icon'], // Accessing the image
                          "svg",
                          widget.items[widget.items.length-1]['prefix_icon_color'],
                          widget.items[widget.items.length-1]['suffix_icon_color'],
                          widget.items[widget.items.length-1]['title_color'],
                          widget.selectionTitle,
                          20,
                          20,
                          16,
                          16,
                        ),
                      ):
                      RContainer(),
                    ],
                  )
                  : Container(),
            ),



            const SizedBox(height: 30),
          ],
        );
      },
    );
  }
}
