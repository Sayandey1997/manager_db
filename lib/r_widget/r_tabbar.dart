import 'package:flutter/material.dart';
import 'package:kuick_diagram/constants/constants.dart';



class RTab extends StatelessWidget {
  final TextStyle? textStyle;
  final List<Tab> listTabs;
  final List<Widget>? customTabBody;
  final TabController? tabController;

  final bool scrollable;
  final double dividerHeight;
  final double indicatorWeight;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry indicatorPadding;
  final EdgeInsetsGeometry labelPadding;
  final TabAlignment? tabAlignment;
  final Color? unselectedLabelColor;
  final Color? indicatorColor;
  final Color? labelColor;
  final Decoration? indicator;
  final bool needScroll;
  final void Function(int index)? onTabTap;

  const RTab(
      {super.key,
      required this.listTabs,
      this.customTabBody,
      this.tabController,
      this.scrollable = false,
      this.textStyle,
        this.dividerHeight = 0,
        this.indicatorWeight = 0.1,
        this.padding = EdgeInsets.zero,
        this.indicatorPadding= EdgeInsets.zero,
        this.labelPadding= EdgeInsets.zero,
        this.tabAlignment,
        this.indicatorColor,
        this.labelColor,
        this.unselectedLabelColor,
        this.indicator,
        this.needScroll = true,
        this.onTabTap,
      });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabController==null?0:tabController!.length,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          TabBar(
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: textStyle,
            isScrollable: scrollable,
            controller: tabController,
            dividerHeight: dividerHeight,
            indicatorWeight: indicatorWeight,
            //unselectedLabelStyle:AppThemes.frontStyle12(color: Theme.of(context).colorScheme.onSurfaceVariant),
            indicatorColor: indicatorColor ?? ColorConstants.transparent,
            unselectedLabelColor: unselectedLabelColor,
            labelColor: labelColor ?? Theme.of(context).colorScheme.onPrimary,
            padding:padding,
            indicatorPadding:indicatorPadding,
            labelPadding:labelPadding,
            tabAlignment:tabAlignment ?? TabAlignment.fill,
            indicator: indicator,
            tabs: listTabs,
            onTap: (index) {
              print("TapIndex::${index}");
              onTabTap?.call(index);
            },
          ),

          if(customTabBody != null && customTabBody?.isNotEmpty == true)...[
          Expanded(
            child: Container(
              child: getTabBarPages(
                needScroll: needScroll,
                  customTabBody!,
                  context,
                  tabController
              ),
            ),
          ),
              ]
        ],
      ),
    );
  }
}

Widget getTabBarPages(List<Widget> customTabBody, BuildContext context, TabController? tabController, {bool needScroll = true}) {
  return TabBarView(
    physics:needScroll?null: const NeverScrollableScrollPhysics(),
    controller: tabController,
    children: customTabBody,
  );
}
