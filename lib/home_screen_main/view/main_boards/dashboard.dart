import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_locales/flutter_locales.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/bloc/editor_view_bloc/bloc.dart';
import 'package:kuick_diagram/home_screen_main/bloc/editor_view_bloc/event.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/utils/button_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/projectEvent.dart';
import 'package:kuick_diagram/home_screen_main/view/main_boards/widgets/hoverable_search_btn.dart';
import 'package:kuick_diagram/home_screen_main/view/template/my_design_file_view.dart';
import 'package:kuick_diagram/home_screen_main/view/template/trash_view.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_input_text_new.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import '../../../r_widget/r_input_text.dart';
import 'dashboard_bloc/dashboard_operations_bloc.dart';

class Dashboard extends StatefulWidget {
  final void Function()? onNewProjectTap;
  final void Function(String menuName,String menuId, Project project)? onMenuTapped;
  final String? leftItemClickIndex;
  final void Function(String)? onSearch;


  const Dashboard({super.key, this.onNewProjectTap, this.onMenuTapped, required this.leftItemClickIndex,this.onSearch,});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> with TickerProviderStateMixin, WidgetsBindingObserver {
  ValueNotifier<bool> isSearchVisible = ValueNotifier(false);
  final FocusNode _searchNode = FocusNode();
  TextEditingController searchController = TextEditingController();
  int activeIndex = 0;
  int? hoveredIndex;
  TabController? tabController;
  ScrollController tabBarController2 = ScrollController();
  GetProjectBloc? projectBloc;
  final List<bool> _isHovered = [false, false];
  bool _showScrollView = false;
  // String selectedType = '';
  ValueNotifier selectedType = ValueNotifier('All Projects');
  int _clearTrigger = 1;

  @override
  void dispose() {
    tabController?.dispose();
    tabBarController2.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _isHovered.addAll(List.generate(tabTitles.length - _isHovered.length, (index) => false));
    tabController = TabController(vsync: this, length: tabTitles.length);
    tabController?.addListener(() {
      _handleTabSelection(tabController);
    });
    callBloc();
    super.initState();
  }

   callBloc() async {
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    if (!mounted) return;
    // context.read<DashboardOperationsBloc>().add(GetForAllProjectEvent(workSpaceId.toInt ?? 0));
    // context.read<DashboardOperationsBloc>().add(GetForTrashProjectEvent(int.tryParse(workSpaceId) ?? 0));
  }

  @override
  Widget build(BuildContext context) {

    //widgetNodes = null;
    context.read<EditorViewBloc>().add(UpdateEditorViewEvent(selectedChildOption: '1920x1080', selectedParentOption: 'Desktop'));

    return BlocBuilder<ThemeBloc, ThemeState>(builder: (context, themeState) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: RColumn(
          height: double.infinity,
          width: double.infinity,
          bgColor: AppThemes.color2,
          paddingBottom: 20.0,
          paddingTop: 30,
          /*
          paddingLeft:30,
          paddingRight:30,*/
          // paddingLeft: (MediaQuery.sizeOf(context).width) / (30),
          //paddingRight: (MediaQuery.sizeOf(context).width) / (30),
          alignment: Alignment.centerLeft,
          children: [/*ElevatedButton(onPressed: (){print(MediaQuery.sizeOf(context).width);}, child: Text('Test')),*/
            getTabHead(),
            Expanded(child: getTabBody())],
        ),
      );
    });
  }
  List<String> tabTitles = ['All Projects','Website','App', 'Trash'];

  void _handleTabSelection(TabController? tabController) {
    setState(() {
      activeIndex = tabController!.index;
    });
  }

  Widget getTabHead() {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final double kBreakpoint = 694.0;
            final isCollapsed = constraints.maxWidth < kBreakpoint;
            if (!isCollapsed && _showScrollView) {
              _showScrollView = false;
            }
            return _buildTabRow(isCollapsed: isCollapsed);

          },
        );
      },
    );
  }

  Widget _buildTabRow({required bool isCollapsed}) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 1200;
    final List<String> projectTypes = ["All Projects", "Website", "App", "Trash"];

    return Container(
      margin: const EdgeInsets.only(bottom: 30),
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _customTabView(context),

          const Spacer(),

          if (!isMobile)
            SizedBox(
              height: 31,
              child: HoverableSearchButton(searchController: searchController, clearTrigger: _clearTrigger),
            ),

          const SizedBox(width: 8),

          if (isMobile)
            ValueListenableBuilder<bool>(
              valueListenable: isSearchVisible,
              builder: (context, visible, _) {
                return HoverBuilder(
                  builder: (isHover) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: visible ? 200 : 40,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppThemes.color3,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: isHover ? AppThemes.appColor : AppThemes.color5,
                          width: 1,
                        ),
                      ),
                      child: visible
                          ? TextField(
                        controller: searchController,
                        focusNode: _searchNode,
                        onChanged: (val) {
                            context.read<DashboardOperationsBloc>().add(SearchForAllProjectEvent(val));
                        },
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: AppThemes.frontStyle12(color: AppThemes.color8),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                          border: InputBorder.none,
                          suffixIcon: IconButton(
                            hoverColor: Colors.transparent,
                            icon: RSVGIcon(
                              imageName: "cross",
                              imagePath: "svg",
                              height: 12.0,
                              width: 12.0,
                              color: AppThemes.color9,
                            ),
                            onPressed: () {
                              searchController.clear();
                              context.read<GetProjectBloc>().add(SearchEvent(''));
                              isSearchVisible.value = false;
                            },

                          ),
                        ),
                        style: AppThemes.frontStyle12(color: AppThemes.color9),
                        cursorColor: AppThemes.color9,
                      )
                          : IconButton(
                        hoverColor: Colors.transparent,
                        icon: RSVGIcon(
                          imageName: "icon_search",
                          imagePath: "icon",
                          height: 16.0,
                          width: 16.0,
                          color: AppThemes.color9,
                        ),
                        onPressed: () {
                          isSearchVisible.value = true;
                          _searchNode.requestFocus();
                        },
                      ),
                    );
                  },
                );
              },
            ),

          const SizedBox(width: 8),

          // Conditional Add/New Project button
          if (isMobile)
            HoverBuilder(
              builder: (isHover) {
                return Container(
                  width: 33,
                  height: 33,
                  decoration: BoxDecoration(
                    color: isHover ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: IconButton(
                    icon: RSVGIcon(
                      imageName: "add",
                      imagePath: "svg",
                      height: 25.0,
                      width: 25.0,
                      color: AppThemes.color9,
                    ),
                    onPressed: widget.onNewProjectTap,
                    splashRadius: 20,
                    padding: EdgeInsets.zero,
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                  ),
                );
              },
            )
          else
            _newPrjBtn(context),
        ],
      ),
    );
  }


  Widget _customTabView(BuildContext context) {
    return DefaultTabController(
      length: tabController!.length,
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return Container(
            decoration: BoxDecoration(
              color: AppThemes.color3, // Dark outer container
              borderRadius: BorderRadius.circular(6),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(tabTitles.length * 2 - 1, (index) {
                if (index.isOdd) return const SizedBox(width:2);

                final realIndex = index ~/ 2;
                final isActive = activeIndex == realIndex;
                final isHovered = _isHovered[realIndex];

                return MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: (_) => setState(() => _isHovered[realIndex] = true),
                  onExit: (_) => setState(() => _isHovered[realIndex] = false),
                  child: InkWell(
                    onTap: () {
                      tabController?.animateTo(realIndex);
                      // setState(() => activeIndex = realIndex);
                      setState(() {
                        activeIndex = realIndex;
                        (realIndex == 0 || realIndex == 1 || realIndex == 2) ?
                         _clearTrigger = 1 : _clearTrigger = 2;
                      });
                    },
                    borderRadius: BorderRadius.circular(6),
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    child: Container(
                      height: 31,
                      width: 100,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isActive
                            ? (isHovered ? AppThemes.color5 : AppThemes.color7)
                            : (isHovered ? AppThemes.color6 : Colors.transparent),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: CommonTemplateText(
                        text: tabTitles[realIndex],
                        textType: TextType.title,
                        style: AppThemes.frontStyle14().copyWith(
                          fontWeight: FontWeight.w500,
                          color: isActive ? AppThemes.color9 : AppThemes.color8,
                        ),
                      ),
                    ),
                  ),
                );


              }),
            ),
          );
        },
      ),
    );
  }

  List<Tab> getTemplateTabsTitle() {
    return List.generate(tabTitles.length, (index) {
      return Tab(
        height: 31,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, themeState) {
              final activeColor = AppThemes.color9;
              final inactiveColor = AppThemes.color8;
              return CommonTemplateText(
                text: tabTitles[index],
                textType: TextType.title,
                style: AppThemes.frontStyle14().copyWith(
                  fontWeight: FontWeight.w500,
                  color: activeIndex == index ? activeColor : inactiveColor,
                ),
              );
            },
          ),
        ),
      );
    });
  }

  Widget getTabBody() {
    if (activeIndex == 0) {
      // return MyDesignFileView(tabIndex: 0 onMenuTapped: widget.onMenuTapped);
      return MyDesignFileView(tabIndex: 0, onMenuTapped: widget.onMenuTapped);    }
    else if (activeIndex == 1) {
      return MyDesignFileView(tabIndex: 1,);
    }
    else if (activeIndex == 2) {
      return MyDesignFileView(tabIndex: 2);
    }
    else if (activeIndex == 3) {
      return TrashView();
    }
    return SizedBox();
  }

  Widget _newPrjBtn(BuildContext context) {
    return CommonTemplateButton(
      onPressed: () {
        widget.onNewProjectTap!();
      },
      text: "New Project",
      buttonType: ButtonType.fillButton,
      backgroundColor: AppThemes.appBlueColor,
    );
  }

  Widget _searchBtn() {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        final cardColor = AppThemes.color3;
        final hintColor = AppThemes.color8;
        final iconColor = AppThemes.color9;

        return ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: RInputTextNew(
            maxLength: 100,
            focusNode: _searchNode,
            labelText: '',
            controller: searchController,
            suffixBoxContraints: const BoxConstraints(
              minWidth: 24,
              minHeight: 24,
            ),
            suffixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: RSVGIcon(
                imageName: "icon_search",
                imagePath: "icon",
                height: 16.0,
                width: 16.0,
                color: iconColor,
              ),
            ),
            isEndContainerShow: true,
            height: Constants.widgetHeight,
            width: 150,
            textColor: iconColor,
            color: iconColor,
            contentPadding: const EdgeInsets.only(
              left: 5.0,
              top: 4.0,
              right: 14,
              bottom: 4,
            ),
            enabled: true,
            cursorColor: iconColor,
            bgColor: cardColor,
            hintTextColor: hintColor,
            fontSize: 12,
            verticalGap: 14,
            cornerRadius: 4,
            hintTextString: Locales.string(context, "Search"),
            borderWidth: 0,
            focusColor: iconColor,
            fontWeight: FontWeight.w400,
            inputType: InputType.Text,
            isDropDownShow: false,
            inputTextSuffixShow: false,
            onChange: (val) {
              context.read<GetProjectBloc>().add(SearchEvent(val));
            },
          ),
        );
      },
    );
  }
}

