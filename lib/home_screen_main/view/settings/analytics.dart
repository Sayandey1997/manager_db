/* import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/analyticsii.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/seo.dart';
import 'package:website_builder/features/theme/data.dart';

import '../../../models/get_project_response.dart';
import '../../../utils/title_utils.dart';
import 'analytics_bloc/analytics_bloc.dart';
import 'analytics_bloc/analytics_model.dart';

/* class Analytics extends StatefulWidget {
  final int? projectId;
  final Project project;
  final String appName;
  const Analytics({super.key, this.projectId, required this.project, required this.appName});
  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  double appbarSize = 75.0;
  bool _editorButtonLoading = true;
  bool isSmallScreen = false;

  @override
  void initState() {
    super.initState();
    context.read<AnalyticsBloc>().add(FetchAnalyticsData(widget.projectId ?? 0));
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1200) {
          isSmallScreen = false;

        } else if (constraints.maxWidth >= 600) {
        isSmallScreen = true;
        } else {
        isSmallScreen = true;
        }
        return Scaffold(
          body: RContainer(
            height: double.infinity,
            width: double.infinity,
            child: RColumn(
              children: [
                Expanded(
                  child: RContainer(
                      bgColor: AppThemes.color2,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                          child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [
                            CommonHeader(appName: widget.appName, project: widget.project, isLoading: _editorButtonLoading,),

                            SizedBox(height: 30),
                            Divider(color: AppThemes.color7, height: 1),
                            SizedBox(height: 30.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CommonTemplateText(
                                        text: "Analytics",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(height: 5.0),
                                      CommonTemplateText(
                                        text: "Control and analyze your data in the easiest way.",
                                        textType: TextType.headingSubTitle,
                                      ),
                                    ],
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Row(
                                      children: [
                                        RSVGIcon(imageName: 'calender', imagePath: 'svg', height: 16, width: 16, color: AppThemes.getColor9(context)),
                                        SizedBox(width: 7),
                                        CommonTemplateText(text: '21 Apr 2025 - 28 Apr 2025', textType: TextType.title),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CommonTemplateText(
                                        text: "Google Analytics Acquisition Overview",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(height: 10.0),
                                      CommonTemplateText(
                                        text: "Google Data Processing latency is 24-48 hours. This can delay updates to reports and metrics for up to two days.",
                                        textType: TextType.headingSubTitle,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30.0),

                            ///Content

                            /* ----------------------- Shimmer Loading Starts here ---------------------- */

                            BlocConsumer<AnalyticsBloc, AnalyticsState>(
                              listener: (context, state) {
                                if (state is AnalyticsErrorState) {
                                  setState(() {
                                    _editorButtonLoading = false;
                                  });
                                  showToastMessage(context, false, state.errorMessage);
                                }
                                if(state is AnalyticsLoadedState){
                                  setState(() {
                                    _editorButtonLoading = false;
                                  });
                                }
                                if(state is AnalyticsLoadingState)
                                {
                                  setState(() {
                                    _editorButtonLoading = true;
                                  });
                                }
                              },
                              builder: (context, state) {
                                if (state is AnalyticsLoadingState) {
                                  return Center(
                                    child: Text('Loading...'),
                                  );
                                } else if (state is AnalyticsLoadedState) {
                                  return Column(
                                    children: [
                                      GridViewWidget(dataRows: state.analyticsModel.dataRows),
                                      const SizedBox(height: 20),

                                      ///Adding four Boxes
                                      // Need responsive here
                                       Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              decoration: BoxDecoration(color: AppThemes.color3, borderRadius: BorderRadius.circular(4)),
                                              height: 420,
                                              child: BarChartSample2(state.analyticsModel.dataRows?.newVsReturningOverview),
                                            ),
                                          ),
                                          SizedBox(width: 20),
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                                decoration: BoxDecoration(color: AppThemes.color3, borderRadius: BorderRadius.circular(4)),
                                                height: 420,
                                                child: ReturningNewUsersTable(state.analyticsModel.dataRows?.newVsReturningOverview)),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 20),

                                      // Need responsive here
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              height: 421,
                                              decoration: BoxDecoration(color: AppThemes.color3, borderRadius: BorderRadius.circular(4)),
                                              child: DonutChartExample(state.analyticsModel.dataRows?.acquisition),
                                            ),
                                          ),
                                          const SizedBox(width: 20),
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              decoration: BoxDecoration(color: AppThemes.color3, borderRadius: BorderRadius.circular(4)),
                                              height: 420,
                                              child: DeviceUsageChart(state.analyticsModel.dataRows?.platformOverview),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                } else {
                                  return Center(
                                    child: Text('Error Page...'),
                                  );
                                }
                              },
                            ),
                          ]),
                        ),
                      )),
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
 */

class Analytics extends StatefulWidget {
  final int? projectId;
  final Project project;
  final String appName;
  const Analytics({super.key, this.projectId, required this.project, required this.appName});
  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  double appbarSize = 75.0;
  bool _editorButtonLoading = true;
  bool isSmallScreen = false;

  @override
  void initState() {
    super.initState();
    context.read<AnalyticsBloc>().add(FetchAnalyticsData(widget.projectId ?? 0));
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Set isSmallScreen based on screen width
        if (constraints.maxWidth >= 1200) {
          isSmallScreen = false;
        } else {
          isSmallScreen = true;
        }
        return Scaffold(
          body: RContainer(
            height: double.infinity,
            width: double.infinity,
            child: RColumn(
              children: [
                ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=> Analyticsii(project: widget.project, appName: widget.appName, projectId: widget.projectId,)));}, child: Text('data')),
                Expanded(
                  child: RContainer(
                    bgColor: AppThemes.color2,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonHeader(
                              appName: widget.appName,
                              project: widget.project,
                              isLoading: _editorButtonLoading,
                            ),
                            SizedBox(height: 30),
                            Divider(color: AppThemes.color7, height: 1),
                            SizedBox(height: 30.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CommonTemplateText(
                                        text: "Analytics",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(height: 5.0),
                                      CommonTemplateText(
                                        text: "Control and analyze your data in the easiest way.",
                                        textType: TextType.headingSubTitle,
                                      ),
                                    ],
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Row(
                                      children: [
                                        RSVGIcon(
                                          imageName: 'calender',
                                          imagePath: 'svg',
                                          height: 16,
                                          width: 16,
                                          color: AppThemes.getColor9(context),
                                        ),
                                        SizedBox(width: 7),
                                        CommonTemplateText(
                                          text: '21 Apr 2025 - 28 Apr 2025',
                                          textType: TextType.title,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CommonTemplateText(
                                        text: "Google Analytics Acquisition Overview",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(height: 10.0),
                                      CommonTemplateText(
                                        text: "Google Data Processing latency is 24-48 hours. This can delay updates to reports and metrics for up to two days.",
                                        textType: TextType.headingSubTitle,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30.0),

                            /// Content

                            /* ----------------------- Shimmer Loading Starts here ---------------------- */

                            BlocConsumer<AnalyticsBloc, AnalyticsState>(
                              listener: (context, state) {
                                if (state is AnalyticsErrorState) {
                                  setState(() {
                                    _editorButtonLoading = false;
                                  });
                                  showToastMessage(context, false, state.errorMessage);
                                }
                                if (state is AnalyticsLoadedState) {
                                  setState(() {
                                    _editorButtonLoading = false;
                                  });
                                }
                                if (state is AnalyticsLoadingState) {
                                  setState(() {
                                    _editorButtonLoading = true;
                                  });
                                }
                              },
                              builder: (context, state) {
                                if (state is AnalyticsLoadingState) {
                                  return Center(
                                    child: Text('Loading...'),
                                  );
                                } else if (state is AnalyticsLoadedState) {
                                  return Column(
                                    children: [
                                      GridViewWidget(dataRows: state.analyticsModel.dataRows),
                                      const SizedBox(height: 20),

                                      /// Responsive Section 1: Bar Chart and Table
                                      isSmallScreen
                                          ? Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.stretch,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color3,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  height: 420,
                                                  child: BarChartSample2(
                                                    state.analyticsModel.dataRows?.newVsReturningOverview,
                                                  ),
                                                ),
                                                SizedBox(height: 20),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color3,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  height: 420,
                                                  child: ReturningNewUsersTable(
                                                    state.analyticsModel.dataRows?.newVsReturningOverview,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color3,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    height: 420,
                                                    child: BarChartSample2(
                                                      state.analyticsModel.dataRows?.newVsReturningOverview,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 20),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color3,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    height: 420,
                                                    child: ReturningNewUsersTable(
                                                      state.analyticsModel.dataRows?.newVsReturningOverview,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                      const SizedBox(height: 20),

                                      /// Responsive Section 2: Donut Chart and Device Usage Chart
                                      isSmallScreen
                                          ? Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.stretch,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color3,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  height: 460,
                                                  child: DonutChartExample(
                                                    state.analyticsModel.dataRows?.acquisition,
                                                  ),
                                                ),
                                                SizedBox(height: 20),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: AppThemes.color3,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  height: 460,
                                                  child: DeviceUsageChart(
                                                    state.analyticsModel.dataRows?.platformOverview,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color3,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    height: 460,
                                                    child: DonutChartExample(
                                                      state.analyticsModel.dataRows?.acquisition,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 20),
                                                SizedBox(height: 20),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color3,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    height: 460,
                                                    child: DeviceUsageChart(
                                                      state.analyticsModel.dataRows?.platformOverview,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ],
                                  );
                                } else {
                                  return Center(
                                    child: Text('Error Page...'),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

///GridView
/* class GridViewWidget extends StatefulWidget {
  final DataRows? dataRows;

  const GridViewWidget({
    super.key,
    required this.dataRows,
  });

  @override
  State<GridViewWidget> createState() => _GridViewWidgetState();
}

class _GridViewWidgetState extends State<GridViewWidget> {
  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final pageData = widget.dataRows?.pageOverview ?? [];

    // Helper to find value by key
    String getValue(String key) {
      return pageData
              .firstWhere(
                (item) => item.key?.toLowerCase() == key.toLowerCase(),
                orElse: () => PageOverview(value: '0'),
              )
              .value ??
          '0';
    }

    final List<Map<String, dynamic>> listOfItems = [
      {
        'label': 'Sessions',
        'value': getValue('Sessions'),
        'icon': const RSVGIcon(imageName: 'grid1', imagePath: 'svg'),
      },
      {
        'label': 'Active Users',
        'value': getValue('Active users'),
        'icon': const RSVGIcon(imageName: 'grid2', imagePath: 'svg'),
      },
      {
        'label': 'Bounce Rate',
        'value': getValue('Bounce rate'),
        'icon': const RSVGIcon(imageName: 'grid3', imagePath: 'svg'),
      },
      {
        'label': 'Sessions Per User',
        'value': getValue('Sessions per user'),
        'icon': const RSVGIcon(imageName: 'grid4', imagePath: 'svg'),
      },
      {
        'label': 'Average Session',
        'value': getValue('Average session duration'),
        'icon': const RSVGIcon(imageName: 'grid5', imagePath: 'svg'),
      },
      {
        'label': 'Views Per Session',
        'value': getValue('Screen page views per session'),
        'icon': const RSVGIcon(imageName: 'grid6', imagePath: 'svg'),
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.builder(
          itemCount: listOfItems.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            childAspectRatio: 1 / 1,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          itemBuilder: (context, index) {
            final metric = listOfItems[index];
            final isHovered = hoveredIndex == index;

            return MouseRegion(
              onEnter: (_) => setState(() => hoveredIndex = index),
              onExit: (_) => setState(() => hoveredIndex = null),
              child: Container(
                decoration: BoxDecoration(
                  color: isHovered ? AppThemes.color1 : AppThemes.color3,
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 56, width: 56, child: metric['icon']),
                    const SizedBox(height: 10),
                    Text(
                      metric['value'],
                      style: TextStyleTypography.typoNormalStyle20.copyWith(
                        fontFamily: 'Inter',
                        color: AppThemes.color9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      metric['label'],
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                        fontFamily: 'Inter',
                        color: AppThemes.color8,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
 */
class GridViewWidget extends StatefulWidget {
  final DataRows? dataRows;

  const GridViewWidget({
    super.key,
    required this.dataRows,
  });

  @override
  State<GridViewWidget> createState() => _GridViewWidgetState();
}

class _GridViewWidgetState extends State<GridViewWidget> {
  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final pageData = widget.dataRows?.pageOverview ?? [];

    // Helper to find value by key
    String getValue(String key) {
      return pageData
              .firstWhere(
                (item) => item.key?.toLowerCase() == key.toLowerCase(),
                orElse: () => PageOverview(value: '0'),
              )
              .value ??
          '0';
    }

    final List<Map<String, dynamic>> listOfItems = [
      {
        'label': 'Sessions',
        'value': getValue('Sessions'),
        'icon': const RSVGIcon(imageName: 'grid1', imagePath: 'svg'),
      },
      {
        'label': 'Active Users',
        'value': getValue('Active users'),
        'icon': const RSVGIcon(imageName: 'grid2', imagePath: 'svg'),
      },
      {
        'label': 'Bounce Rate',
        'value': getValue('Bounce rate'),
        'icon': const RSVGIcon(imageName: 'grid3', imagePath: 'svg'),
      },
      {
        'label': 'Sessions Per User',
        'value': getValue('Sessions per user'),
        'icon': const RSVGIcon(imageName: 'grid4', imagePath: 'svg'),
      },
      {
        'label': 'Average Session',
        'value': getValue('Average session duration'),
        'icon': const RSVGIcon(imageName: 'grid5', imagePath: 'svg'),
      },
      {
        'label': 'Views Per Session',
        'value': getValue('Screen page views per session'),
        'icon': const RSVGIcon(imageName: 'grid6', imagePath: 'svg'),
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine the number of columns based on available width
        int crossAxisCount;
        if (constraints.maxWidth >= 1200) {
          crossAxisCount = 6; // 6 columns for large screens
        } else if (constraints.maxWidth >= 600) {
          crossAxisCount = 3; // 3 columns for medium screens
        } else {
          crossAxisCount = 1; // 1 column for mobile
        }

        return GridView.builder(
          itemCount: listOfItems.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 172 / 165, // Fixed width:height ratio (172px width, 165px height)
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            mainAxisExtent: 165, // Fixed height of each grid item
          ),
          itemBuilder: (context, index) {
            final metric = listOfItems[index];
            final isHovered = hoveredIndex == index;

            return MouseRegion(
              onEnter: (_) => setState(() => hoveredIndex = index),
              onExit: (_) => setState(() => hoveredIndex = null),
              child: Container(
                width: 172, // Fixed width
                height: 165, // Fixed height
                decoration: BoxDecoration(
                  color: isHovered ? AppThemes.color1 : AppThemes.color3,
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 56, width: 56, child: metric['icon']),
                    const SizedBox(height: 10),
                    Text(
                      metric['value'],
                      style: TextStyleTypography.typoNormalStyle20.copyWith(
                        fontFamily: 'Inter',
                        color: AppThemes.color9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      metric['label'],
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                        fontFamily: 'Inter',
                        color: AppThemes.color8,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

///barChart  (left side)

class BarChartSample2 extends StatefulWidget {
  final List<NewVsReturningOverview>? data;

  const BarChartSample2(this.data, {super.key});

  @override
  State<BarChartSample2> createState() => _BarChartSample2State();
}

class _BarChartSample2State extends State<BarChartSample2> {
  final double width = 7;
  bool _isHovering = false;
  late List<BarChartGroupData> rawBarGroups;
  late List<String> dateLabels;

  @override
  void initState() {
    super.initState();
    _generateBarGroups();
  }

  void _generateBarGroups() {
    final dataList = widget.data ?? [];
    rawBarGroups = [];
    dateLabels = [];

    for (int i = 0; i < dataList.length; i++) {
      final item = dataList[i];
      final newUsers = double.tryParse(item.newUsers ?? '0') ?? 0;
      final returningUsers = double.tryParse(item.returning ?? '0') ?? 0;
      final label = item.date ?? '';

      rawBarGroups.add(makeGroupData(i, newUsers, returningUsers));
      dateLabels.add(label);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.1,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovering = true),
        onExit: (_) => setState(() => _isHovering = false),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _isHovering ? AppThemes.color1 : AppThemes.color3,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              CommonTemplateText(
                text: 'Returning and New Users',
                textType: TextType.headingTitle,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: BarChart(
                  BarChartData(
                    backgroundColor: Colors.transparent,
                    maxY: _calculateMaxY(),
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          return BarTooltipItem(
                            rod.toY.toInt().toString(),
                            const TextStyle(color: Colors.white),
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: leftTitles,
                          reservedSize: 40,
                        ),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: bottomTitles,
                          reservedSize: 32,
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: rawBarGroups,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: _calculateInterval(),
                      getDrawingHorizontalLine: (value) => FlLine(
                        color: const Color(0xFF3A3A3A),
                        strokeWidth: 1,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LegendDot(color: AppThemes.appColor),
                  const SizedBox(width: 4),
                  CommonTemplateText(
                    text: 'New',
                    textType: TextType.subtitle,
                    style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontFamily: 'Public Sans',
                      color: AppThemes.lightColor5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const LegendDot(color: Color(0xff95C4F9)),
                  const SizedBox(width: 4),
                  CommonTemplateText(
                    text: 'Returning User',
                    textType: TextType.subtitle,
                    style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontFamily: 'Public Sans',
                      color: AppThemes.lightColor5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _calculateInterval() {
    final allValues = rawBarGroups.expand((g) => g.barRods.map((r) => r.toY)).toList();
    final maxVal = allValues.isEmpty ? 0 : allValues.reduce((a, b) => a > b ? a : b);

    if (maxVal <= 10) return 2;
    if (maxVal <= 100) return 10;
    if (maxVal <= 1000) return 100;
    if (maxVal <= 10000) return 1000;
    if (maxVal <= 50000) return 5000;
    return 10000;
  }

  double _calculateMaxY() {
    final allValues = rawBarGroups.expand((g) => g.barRods.map((r) => r.toY)).toList();
    final maxVal = allValues.isEmpty ? 0 : allValues.reduce((a, b) => a > b ? a : b);
    final interval = _calculateInterval();
    return (maxVal / interval).ceil() * interval;
  }

  Widget leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff949494),
      fontWeight: FontWeight.w500,
      fontSize: 14,
    );

    final interval = _calculateInterval();
    if (value % interval == 0) {
      String text;
      if (value >= 1000000) {
        text = '${(value / 1000000).toStringAsFixed(1)}M';
      } else if (value >= 1000) {
        text = '${(value / 1000).toStringAsFixed(0)}K';
      } else {
        text = value.toInt().toString();
      }
      return SideTitleWidget(meta: meta, space: 6, child: Text(text, style: style));
    }

    return const SizedBox.shrink();
  }

  Widget bottomTitles(double value, TitleMeta meta) {
    final index = value.toInt();
    if (index >= dateLabels.length) return const SizedBox.shrink();
    return SideTitleWidget(
      meta: meta,
      space: 8,
      child: Text(
        _formatDate(dateLabels[index]),
        style: TextStyleTypography.typoMediumStyle14.copyWith(
          fontFamily: 'Inter',
          color: AppThemes.color8,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _formatDate(String? dateStr) {
    try {
      final date = DateTime.tryParse(dateStr ?? '');
      if (date != null) {
        return '${date.day} ${_monthAbbreviation(date.month)}';
      }
    } catch (_) {}
    return '';
  }

  String _monthAbbreviation(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  BarChartGroupData makeGroupData(int x, double newUser, double returningUser) {
    return BarChartGroupData(
      x: x,
      barsSpace: 4,
      barRods: [
        BarChartRodData(
          toY: newUser,
          color: const Color(0xff1976d2),
          width: width,
          borderRadius: BorderRadius.zero,
        ),
        BarChartRodData(
          toY: returningUser,
          color: const Color(0xff64b5f6),
          width: width,
          borderRadius: BorderRadius.zero,
        ),
      ],
    );
  }
}

class LegendDot extends StatelessWidget {
  final Color color;
  const LegendDot({required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

///UserTable
class ReturningNewUsersTable extends StatefulWidget {
  final List<NewVsReturningOverview>? data;

  const ReturningNewUsersTable(this.data, {super.key});

  @override
  State<ReturningNewUsersTable> createState() => _ReturningNewUsersTableState();
}

class _ReturningNewUsersTableState extends State<ReturningNewUsersTable> {
  bool _isHovering = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<NewVsReturningOverview> userData = widget.data ?? [];

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovering ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),
        ),
        height: 400, // Fixed height to match parent layout
        child: ClipRect(
          child: Listener(
            // Capture all mouse scroll events when hovering
            onPointerSignal: _isHovering
                ? (signal) {
                    if (signal is PointerScrollEvent) {
                      // Manually handle scroll to prevent propagation
                      final newOffset = _scrollController.offset + signal.scrollDelta.dy;
                      final maxExtent = _scrollController.position.maxScrollExtent;
                      final minExtent = _scrollController.position.minScrollExtent;
                      // Clamp the offset to prevent overscroll
                      _scrollController.jumpTo(
                        newOffset.clamp(minExtent, maxExtent),
                      );
                    }
                  }
                : null,
            child: GestureDetector(
              // Consume drag-based scroll events when hovering
              onVerticalDragUpdate: _isHovering
                  ? (details) {
                      // Manually update scroll position for drag
                      final newOffset = _scrollController.offset - details.delta.dy;
                      final maxExtent = _scrollController.position.maxScrollExtent;
                      final minExtent = _scrollController.position.minScrollExtent;
                      _scrollController.jumpTo(
                        newOffset.clamp(minExtent, maxExtent),
                      );
                    }
                  : null,
              onPanUpdate: _isHovering
                  ? (details) {
                      // Handle pan gestures similarly
                      final newOffset = _scrollController.offset - details.delta.dy;
                      final maxExtent = _scrollController.position.maxScrollExtent;
                      final minExtent = _scrollController.position.minScrollExtent;
                      _scrollController.jumpTo(
                        newOffset.clamp(minExtent, maxExtent),
                      );
                    }
                  : null,
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const ClampingScrollPhysics(), // Use ClampingScrollPhysics for no overscroll
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTemplateText(
                      text: "Returning and New Users",
                      textType: TextType.headingTitle,
                    ),
                    const SizedBox(height: 35),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(2),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(2),
                      },
                      border: TableBorder(
                        horizontalInside: BorderSide(
                          color: AppThemes.color7,
                          width: 1,
                        ),
                      ),
                      children: [
                        // Table Header
                        TableRow(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 43),
                              child: CommonTemplateText(
                                text: "Date",
                                style: TextStyleTypography.typoMediumStyle14.copyWith(
                                  fontFamily: 'Inter',
                                  color: AppThemes.getColor9(context),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 43),
                              child: CommonTemplateText(
                                text: "New User",
                                style: TextStyleTypography.typoMediumStyle14.copyWith(
                                  fontFamily: 'Inter',
                                  color: AppThemes.getColor9(context),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 43),
                              child: CommonTemplateText(
                                text: "Returning User",
                                style: TextStyleTypography.typoMediumStyle14.copyWith(
                                  fontFamily: 'Inter',
                                  color: AppThemes.getColor9(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Data Rows
                        ...userData.map((row) {
                          return TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: CommonTemplateText(
                                  text: _formatDate(row.date),
                                  style: TextStyleTypography.typoMediumStyle12.copyWith(
                                    color: AppThemes.color8,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: CommonTemplateText(
                                  text: row.newUsers ?? '0',
                                  style: TextStyleTypography.typoMediumStyle12.copyWith(
                                    color: AppThemes.color8,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: CommonTemplateText(
                                  text: row.returning ?? '0',
                                  style: TextStyleTypography.typoMediumStyle12.copyWith(
                                    color: AppThemes.color8,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(String? rawDate) {
    if (rawDate == null) return '';
    try {
      final date = DateTime.parse(rawDate);
      return '${date.day.toString().padLeft(2, '0')} ${_monthAbbr(date.month)}';
    } catch (e) {
      return rawDate;
    }
  }

  String _monthAbbr(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}

/* ReturningNewUsersTable
class ReturningNewUsersTable extends StatefulWidget {
  final List<NewVsReturningOverview>? data;

  const ReturningNewUsersTable(this.data, {super.key});

  @override
  State<ReturningNewUsersTable> createState() => _ReturningNewUsersTableState();
}

class _ReturningNewUsersTableState extends State<ReturningNewUsersTable> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final List<NewVsReturningOverview> userData = widget.data ?? [];

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovering ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: SingleChildScrollView(
          // physics: NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTemplateText(
                text: "Returning and New Users",
                textType: TextType.headingTitle,
              ),
              const SizedBox(height: 35),
              Table(
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(2),
                },
                border: TableBorder(
                  horizontalInside: BorderSide(
                    color: AppThemes.color7,
                    width: 1,
                  ),
                ),
                children: [
                  // Table Header
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 43),
                        child: CommonTemplateText(
                          text: "Date",
                          style: TextStyleTypography.typoMediumStyle14.copyWith(
                            fontFamily: 'Inter',
                            color: AppThemes.getColor9(context),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 43),
                        child: CommonTemplateText(
                          text: "New User",
                          style: TextStyleTypography.typoMediumStyle14.copyWith(
                            fontFamily: 'Inter',
                            color: AppThemes.getColor9(context),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 43),
                        child: CommonTemplateText(
                          text: "Returning User",
                          style: TextStyleTypography.typoMediumStyle14.copyWith(
                            fontFamily: 'Inter',
                            color: AppThemes.getColor9(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Data Rows
                  ...userData.map((row) {
                    return TableRow(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: CommonTemplateText(
                            text: _formatDate(row.date),
                            style: TextStyleTypography.typoMediumStyle12.copyWith(
                              color: AppThemes.color8,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: CommonTemplateText(
                            text: row.newUsers ?? '0',
                            style: TextStyleTypography.typoMediumStyle12.copyWith(
                              color: AppThemes.color8,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: CommonTemplateText(
                            text: row.returning ?? '0',
                            style: TextStyleTypography.typoMediumStyle12.copyWith(
                              color: AppThemes.color8,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(String? rawDate) {
    if (rawDate == null) return '';
    try {
      final date = DateTime.parse(rawDate);
      return '${date.day.toString().padLeft(2, '0')} ${_monthAbbr(date.month)}';
    } catch (e) {
      return rawDate;
    }
  }

  String _monthAbbr(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}
*/

///Top unique Chart

class DonutChartExample extends StatefulWidget {
  final List<Acquisition>? acquisitionData;

  const DonutChartExample(this.acquisitionData, {super.key});

  @override
  State<DonutChartExample> createState() => _DonutChartExampleState();
}

class _DonutChartExampleState extends State<DonutChartExample> with TickerProviderStateMixin {
  bool _isHovering = false;
  int _hoveredSectionIndex = -1;
  late AnimationController _animationController;
  late Animation<double> _radiusAnimation;

  final List<Color> chartColors = [
    Color(0xFF2E5A87),
    Color(0xFFF5B642),
    Color(0xFF4A90E2),
    Color(0xFF23C9C9),
    Color(0xFF7B61FF),
    Color(0xFFE74C3C),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _radiusAnimation = Tween<double>(
      begin: 20.0,
      end: 35.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onSectionHover(int index) {
    if (_hoveredSectionIndex != index) {
      setState(() {
        _hoveredSectionIndex = index;
      });
      _animationController.forward();
    }
  }

  void _onSectionExit() {
    setState(() {
      _hoveredSectionIndex = -1;
    });
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final List<Acquisition> data = widget.acquisitionData ?? [];

    // Calculate total for percentage
    final total = data.fold<int>(
      0,
      (sum, item) => sum + int.tryParse(item.metric ?? '0')!,
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovering ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTemplateText(
              text: 'Top Unique Users By Channel',
              textType: TextType.headingTitle,
            ),
            Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: AnimatedBuilder(
                      animation: _radiusAnimation,
                      builder: (context, child) {
                        final pieSections = data.asMap().entries.map((entry) {
                          final index = entry.key;
                          final item = entry.value;
                          final value = double.tryParse(item.metric ?? '0') ?? 0;
                          final isHovered = _hoveredSectionIndex == index;

                          return PieChartSectionData(
                            color: chartColors[index % chartColors.length],
                            value: value,
                            title: '',
                            radius: isHovered ? _radiusAnimation.value : 20,
                            showTitle: false,
                            borderSide: BorderSide.none,
                          );
                        }).toList();

                        return PieChart(
                          PieChartData(
                            sectionsSpace: 3,
                            // centerSpaceRadius: 85,
                            startDegreeOffset: 15,
                            sections: pieSections,
                            pieTouchData: PieTouchData(
                              touchCallback: (FlTouchEvent event, pieTouchResponse) {
                                if (event is FlPointerHoverEvent) {
                                  if (pieTouchResponse?.touchedSection != null) {
                                    final sectionIndex = pieTouchResponse!.touchedSection!.touchedSectionIndex;
                                    _onSectionHover(sectionIndex);
                                  } else {
                                    _onSectionExit();
                                  }
                                } else if (event is FlPointerExitEvent) {
                                  _onSectionExit();
                                }
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Spacer(),
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: data.asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      final value = int.tryParse(item.metric ?? '0') ?? 0;
                      final percent = total > 0 ? (value / total * 100).toStringAsFixed(2) : '0.00';
                      final isHovered = _hoveredSectionIndex == index;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: MouseRegion(
                          onEnter: (_) => _onSectionHover(index),
                          onExit: (_) => _onSectionExit(),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeOutBack,
                            transform: Matrix4.identity()..scale(isHovered ? 1.05 : 1.0),
                            child: LegendItem(
                              color: chartColors[index % chartColors.length],
                              label: item.label ?? item.dimension ?? 'Unknown',
                              value: '$value ($percent%)',
                              // isHovered: isHovered,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const LegendItem({
    super.key,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dot
          Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          // Text info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonTemplateText(
                  text: label,
                  textType: TextType.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Public Sans',
                    color: AppThemes.color9,
                  ),
                ),
                CommonTemplateText(
                  text: value,
                  style: TextStyleTypography.typoNormalStyle20.copyWith(
                    fontSize: 16,
                    fontFamily: 'Public Sans',
                    color: AppThemes.color8,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/*
class LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;
  // final bool isHovered;

  const LegendItem({
    super.key,
    required this.color,
    required this.label,
    required this.value,
    // this.isHovered = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutBack,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTemplateText(
                text: label,
                textType: TextType.title,
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'Public Sans',
                  color: AppThemes.color9,
                  fontWeight: FontWeight.normal,
                ),
              ),
              CommonTemplateText(
                text: value,
                style: TextStyleTypography.typoNormalStyle20.copyWith(
                  fontSize: 16,
                  fontFamily: 'Public Sans',
                  color: AppThemes.color8,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
 */

/*
class DonutChartExample extends StatefulWidget {
  final List<Acquisition>? acquisitionData;

  const DonutChartExample(this.acquisitionData, {super.key});

  @override
  State<DonutChartExample> createState() => _DonutChartExampleState();
}

class _DonutChartExampleState extends State<DonutChartExample> {
  bool _isHovering = false;

  final List<Color> chartColors = [
    Color(0xFF2E5A87),
    Color(0xFFF5B642),
    Color(0xFF4A90E2),
    Color(0xFF23C9C9),
    Color(0xFF7B61FF),
    Color(0xFFE74C3C),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Acquisition> data = widget.acquisitionData ?? [];

    // Calculate total for percentage
    final total = data.fold<int>(
      0,
      (sum, item) => sum + int.tryParse(item.metric ?? '0')!,
    );

    final pieSections = data.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final value = double.tryParse(item.metric ?? '0') ?? 0;

      return PieChartSectionData(
        color: chartColors[index % chartColors.length],
        value: value,
        title: '',
        radius: 20,
        showTitle: false,
        borderSide: BorderSide.none,
      );
    }).toList();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovering ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTemplateText(
              text: 'Top Unique Users By Channel',
              textType: TextType.headingTitle,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 3,
                        centerSpaceRadius: 85,
                        startDegreeOffset: 15,
                        sections: pieSections,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 40),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: data.asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      final value = int.tryParse(item.metric ?? '0') ?? 0;
                      final percent = total > 0 ? (value / total * 100).toStringAsFixed(2) : '0.00';

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: LegendItem(
                          color: chartColors[index % chartColors.length],
                          label: item.label ?? item.dimension ?? 'Unknown',
                          value: '$value ($percent%)',
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const LegendItem({
    super.key,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTemplateText(
              text: label,
              textType: TextType.title,
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'Public Sans',
                color: AppThemes.color9,
              ),
            ),
            CommonTemplateText(
              text: value,
              style: TextStyleTypography.typoNormalStyle20.copyWith(
                fontSize: 19,
                fontFamily: 'Public Sans',
                color: AppThemes.color8,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
*/

///People using Chart
/*
class DeviceUsageChart extends StatefulWidget {
  final List<PlatformOverview>? platformOverview;

  const DeviceUsageChart(this.platformOverview, {super.key});

  @override
  State<DeviceUsageChart> createState() => _DeviceUsageChartState();
}

class _DeviceUsageChartState extends State<DeviceUsageChart> {
  bool _isHovered = false;

  final List<Color> chartColors = [
    Color(0xFF3A5A75),
    Color(0xFFFFB94E),
    Color(0xFF4C91F0),
    Color(0xFF21D0C3),
    Color(0xFFE74C3C),
  ];

  @override
  Widget build(BuildContext context) {
    final data = widget.platformOverview ?? [];

    final parsedData = data.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final value = double.tryParse(item.metric ?? '0') ?? 0;
      return {
        'title': item.label ?? item.dimension ?? 'Unknown',
        'value': value,
        'color': chartColors[index % chartColors.length],
      };
    }).toList();

    final total = parsedData.fold<double>(0.0, (sum, item) => sum + (item['value'] as double));

    return MouseRegion(
      onHover: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovered ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTemplateText(
              text: 'What devices are people using?',
              textType: TextType.headingTitle,
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Pie chart
                Expanded(
                  flex: 3,
                  child: AspectRatio(
                    aspectRatio: 2,
                    child: SizedBox(
                      height: 500,
                      width: 500,
                      child: PieChart(
                        PieChartData(
                          sectionsSpace: 0,
                          centerSpaceRadius: 0,
                          startDegreeOffset: 10,
                          sections: parsedData.asMap().entries.map((entry) {
                            final index = entry.key;
                            final item = entry.value;
                            final isFirst = index == 0;

                            return PieChartSectionData(
                              color: item['color'] as Color,
                              value: item['value'] as double,
                              title: '',
                              radius: isFirst ? 100 : 90,
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                ),
                Spacer(),
                // Legend
                Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: parsedData.map((item) {
                      final value = item['value'] as double;
                      final percent = total > 0 ? (value / total * 100) : 0;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              margin: const EdgeInsets.only(top: 4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: item['color'] as Color,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonTemplateText(
                                    text: item['title'] as String?,
                                    textType: TextType.title,
                                    style: TextStyleTypography.typoMediumStyle14.copyWith(
                                      fontFamily: 'Public Sans',
                                      color: AppThemes.color9,
                                      fontSize: 14,
                                    ),
                                  ),
                                  CommonTemplateText(
                                    text: '${value.round()} (${percent.toStringAsFixed(2)}%)',
                                    style: TextStyleTypography.typoNormalStyle20.copyWith(
                                      fontSize: 19,
                                      fontFamily: 'Public Sans',
                                      color: AppThemes.color8,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
*/

class DeviceUsageChart extends StatefulWidget {
  final List<PlatformOverview>? platformOverview;

  const DeviceUsageChart(this.platformOverview, {super.key});

  @override
  State<DeviceUsageChart> createState() => _DeviceUsageChartState();
}

class _DeviceUsageChartState extends State<DeviceUsageChart> with TickerProviderStateMixin {
  bool _isHovered = false;
  int _hoveredSectionIndex = -1;
  late AnimationController _animationController;
  late Animation<double> _radiusAnimation;

  final List<Color> chartColors = [
    Color(0xFF3A5A75),
    Color(0xFFFFB94E),
    Color(0xFF4C91F0),
    Color(0xFF21D0C3),
    Color(0xFFE74C3C),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _radiusAnimation = Tween<double>(
      begin: 20.0,
      end: 35.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onSectionHover(int index) {
    if (_hoveredSectionIndex != index) {
      setState(() {
        _hoveredSectionIndex = index;
      });
      _animationController.forward();
    }
  }

  void _onSectionExit() {
    setState(() {
      _hoveredSectionIndex = -1;
    });
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final List<PlatformOverview> data = widget.platformOverview ?? [];

    // Calculate total for percentage
    final total = data.fold<int>(
      0,
      (sum, item) => sum + int.tryParse(item.metric ?? '0')!,
    );

    /* final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isMediumScreen = screenWidth < 900;

    final data = widget.platformOverview ?? [];

    final parsedData = data.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final value = double.tryParse(item.metric ?? '0') ?? 0;
      return {
        'title': item.label ?? item.dimension ?? 'Unknown',
        'value': value,
        'color': chartColors[index % chartColors.length],
      };
    }).toList();

    final total = parsedData.fold<double>(0.0, (sum, item) => sum + (item['value'] as double));

    // Responsive sizing
    double chartSize = isSmallScreen ? 200 : isMediumScreen ? 300 : 400;
    double padding = isSmallScreen ? 12 : isMediumScreen ? 16 : 20;
    double legendSpacing = isSmallScreen ? 6 : 10;
    double titleFontSize = isSmallScreen ? 16 : isMediumScreen ? 18 : 20;
    double labelFontSize = isSmallScreen ? 12 : 14;
    double valueFontSize = isSmallScreen ? 16 : 19; */

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovered ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTemplateText(
              text: 'What devices are people using?',
              textType: TextType.headingTitle,
            ),
            Spacer(),
            /* isSmallScreen
                ? Column(
                    children: [
                      _buildPieChart(chartSize, parsedData),
                      SizedBox(height: 20),
                      _buildLegend(parsedData, total, legendSpacing, labelFontSize, valueFontSize),
                    ],
                  )
                : IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: isMediumScreen ? 4 : 3,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: _buildPieChart(chartSize, parsedData),
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          flex: isMediumScreen ? 5 : 6,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: _buildLegend(parsedData, total, legendSpacing, labelFontSize, valueFontSize),
                          ),
                        ),
                      ],
                    ),
                  ), */
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPieChart(double size, List<Map<String, dynamic>> parsedData) {
    return SizedBox(
      height: size,
      width: size,
      child: PieChart(
        PieChartData(
          sectionsSpace: 3,
          centerSpaceRadius: 0, // Full pie
          startDegreeOffset: 15,
          pieTouchData: PieTouchData(
            touchCallback: (FlTouchEvent event, pieTouchResponse) {
              setState(() {
                if (!event.isInterestedForInteractions || pieTouchResponse == null || pieTouchResponse.touchedSection == null) {
                  _hoveredSectionIndex = -1;
                  return;
                }
                _hoveredSectionIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
              });
            },
          ),
          sections: parsedData.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isHovered = index == _hoveredSectionIndex;

            final baseRadius = size / 4.0;

            return PieChartSectionData(
              color: item['color'] as Color,
              value: item['value'] as double,
              title: '',
              radius: isHovered ? baseRadius + 12 : baseRadius,
              titlePositionPercentageOffset: 0.6,
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildLegend(
    List<Map<String, dynamic>> parsedData,
    double total,
    double spacing,
    double labelFontSize,
    double valueFontSize,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: parsedData.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        final value = item['value'] as double;
        final percent = total > 0 ? (value / total * 100) : 0;
        final isHovered = index == _hoveredSectionIndex;

        return MouseRegion(
          onEnter: (_) => setState(() => _hoveredSectionIndex = index),
          onExit: (_) => setState(() => _hoveredSectionIndex = -1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutBack,
            transform: Matrix4.identity()..scale(isHovered ? 1.05 : 1.0),
            padding: EdgeInsets.only(bottom: spacing),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: item['color'] as Color,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonTemplateText(
                        text: item['title'] as String? ?? 'Unknown',
                        textType: TextType.title,
                        style: TextStyleTypography.typoMediumStyle14.copyWith(
                          fontSize: labelFontSize,
                          fontFamily: 'Public Sans',
                          color: AppThemes.color9,
                        ),
                      ),
                      CommonTemplateText(
                        text: '${value.round()} (${percent.toStringAsFixed(2)}%)',
                        style: TextStyleTypography.typoNormalStyle20.copyWith(
                          fontSize: valueFontSize,
                          fontFamily: 'Public Sans',
                          color: AppThemes.color8,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}





/* -------------------------------------------------------------------------- */
/*                          Previous Commented Codes                          */
/* -------------------------------------------------------------------------- */

 /* scaffold code
 Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GetProjectBloc, ProjectState>(
        builder: (context,state) {
          final projectName = state.items.where((e) => e.cmsProjectId == widget.projectId).firstOrNull?.cmsProjectName ?? "Untitled Project";
          return RContainer(
            height: double.infinity,
            width: double.infinity,
            child: RColumn(
              children: [
                Expanded(
                  child: RContainer(
                      bgColor: AppThemes.color2,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 30),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                //CommonHeader(text:state.items.firstWhere((e) => e.cmsProjectId == widget.projectId).cmsProjectName??"",onSave:(){}),
                                CommonHeader(text: projectName, onSave: () {},),
                                SizedBox(height: 30,),
                                Divider(
                                  color: AppThemes.color7,
                                  height: 1,
                                ),
                                SizedBox(height: 30.0,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "Analytics",
                                            textType: TextType.headingTitle,
                                          ),
                                          SizedBox(
                                            height: 5.0,
                                          ),
                                          CommonTemplateText(
                                            text:
                                            "Control and analyze your data in the easiest way.",
                                              textType: TextType.headingSubTitle,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.topRight,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Row(
                                          children: [
                                            RSVGIcon(imageName: 'calender', imagePath: 'svg', height: 16, width: 16,color: AppThemes.getColor9(context)),
                                            SizedBox(width: 7),
                                            CommonTemplateText(text: '21 Apr 2025 - 28 Apr 2025',textType: TextType.title),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 30.0,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "Google Analytics Acquisition Overview",
                                            textType: TextType.headingTitle,),
                                          SizedBox(
                                            height: 10.0,
                                          ),
                                          CommonTemplateText(
                                            text:
                                            "Google Data Processing latency is 24-48 hours. This can delay updates to reports and metrics for up to two days.",
                                              textType: TextType.headingSubTitle,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 30.0,
                                ),
                                ///Content
                                 GridViewWidget(),
                                const SizedBox(height: 20),
                               ///Adding four Boxes
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        decoration: BoxDecoration(color: AppThemes.color3,borderRadius: BorderRadius.circular(4)),
                                        height:420,
                                        child: BarChartSample2(),
                                      ),
                                    ),
                                    SizedBox(width: 20,),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        decoration: BoxDecoration(color: AppThemes.color3,borderRadius: BorderRadius.circular(4)),
                                        height:420,
                                        child: ReturningNewUsersTable()  ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        height: 421,
                                        decoration: BoxDecoration(color: AppThemes.color3,borderRadius: BorderRadius.circular(4)),
                                        child: DonutChartExample(),
                                      ),
                                    ),
                                    const SizedBox(width: 20),
                                    Expanded(
                                        flex: 1,
                                      child: Container(
                                        decoration: BoxDecoration(color: AppThemes.color3,borderRadius: BorderRadius.circular(4)),
                                       height:420,
                                        child: DeviceUsageChart(),
                                      ),
                                    ),
                                  ],
                                ),


                              ]
                          ),
                        ),
                      )
                  ),
                ),
              ],
            ),
          );
        }
      ),
    );
  }
*/

/* Bar chart
class BarChartSample2 extends StatefulWidget {
  const BarChartSample2({super.key});

  @override
  State<BarChartSample2> createState() => _BarChartSample2State();
}
class _BarChartSample2State extends State<BarChartSample2> {
  final double width = 7;
  bool _isHovering = false;
  late List<BarChartGroupData> rawBarGroups;
  late List<BarChartGroupData> showingBarGroups;

  @override
  void initState() {
    super.initState();
    final barGroup1 = makeGroupData(0, 900, 600);     // 14 Aug
    final barGroup2 = makeGroupData(1, 20000, 8000);  // 15 Aug
    final barGroup3 = makeGroupData(2, 300, 900);     // 16 Aug
    final barGroup4 = makeGroupData(3, 700, 2000);    // 17 Aug
    final barGroup5 = makeGroupData(4, 55000, 4000);  // 18 Aug

    rawBarGroups = [barGroup1, barGroup2, barGroup3, barGroup4, barGroup5];
    showingBarGroups = rawBarGroups;
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.1,
        child: MouseRegion(
        onEnter: (_) => setState(() => _isHovering = true),
    onExit: (_) => setState(() => _isHovering = false),
      child: Container(  padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color:_isHovering ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            CommonTemplateText(text:
              'Returning and New Users',textType: TextType.headingTitle
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BarChart(
                  BarChartData(
                    backgroundColor: Colors.transparent,
                    maxY: 60000,
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          return BarTooltipItem(
                            rod.toY.toInt().toString(),
                            const TextStyle(color: Colors.white),
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: leftTitles,
                          reservedSize: 40,
                        ),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: bottomTitles,
                          reservedSize: 32,
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: showingBarGroups,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 10000,
                      getDrawingHorizontalLine: (value) => FlLine(
                        color: const Color(0xFF3A3A3A),
                        strokeWidth: 1,
                        dashArray: null,
                      ),
                    ),
                  ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:  [
                LegendDot(color: AppThemes.appColor),
                SizedBox(width: 4),
                CommonTemplateText(text: 'New',textType: TextType.subtitle, style: TextStyleTypography.typoSemiBoldStyle14.copyWith(fontFamily: 'Public Sans',color:AppThemes.lightColor5,fontWeight: FontWeight.w500)),
                SizedBox(width: 16),
                LegendDot(color: Color(0xff95C4F9)),
                SizedBox(width: 4),
                CommonTemplateText(text: 'Returning User', textType: TextType.subtitle,style: TextStyleTypography.typoSemiBoldStyle14.copyWith(fontFamily: 'Public Sans',color:AppThemes.lightColor5,fontWeight: FontWeight.w500)),
              ],
            ),
          ],
        ),
        ),
      ),
    );
  }

  Widget leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff949494),
      fontWeight: FontWeight.w500,
      fontSize: 14,
    );

    if (value > 50000 || (value != 0 && value % 10000 != 0)) return Container();

    String text = value == 0 ? '0' : '${(value ~/ 1000)}K';

    return SideTitleWidget(
      meta: meta,
      space: 6,
      child: Text(text, style: style),
    );
  }
  Widget bottomTitles(double value, TitleMeta meta) {
    const titles = ['14 Aug', '15 Aug', '16 Aug', '17 Aug', '18 Aug'];
    if (value.toInt() >= titles.length) return Container();

    return SideTitleWidget(
      meta: meta,
      space: 8,
      child: Text(
        titles[value.toInt()],
        style:TextStyleTypography.typoMediumStyle14.copyWith(fontFamily: 'Inter',color:AppThemes.color8,fontWeight: FontWeight.w500),
      ),
    );
  }

  BarChartGroupData makeGroupData(int x, double newUser, double returningUser) {
    return BarChartGroupData(
      x: x,
      barsSpace: 4,
      barRods: [
        BarChartRodData(
          toY: newUser,
          color: const Color(0xff1976d2), // New user - darker blue
          width: width,
          borderRadius: BorderRadius.zero,
        ),
        BarChartRodData(
          toY: returningUser,
          color: const Color(0xff64b5f6), // Returning user - lighter blue
          width: width,
          borderRadius: BorderRadius.zero,
        ),
      ],
    );
  }
}
*/

/* Returning New users Table
class ReturningNewUsersTable extends StatefulWidget {

   ReturningNewUsersTable({super.key});

  @override
  State<ReturningNewUsersTable> createState() => _ReturningNewUsersTableState();
}
class _ReturningNewUsersTableState extends State<ReturningNewUsersTable> {
  bool _isHovering = false;
  final List<Map<String, String>> userData = [
    {'date': '2025-04-21', 'new': '10', 'returning': '05'},
    {'date': '2025-04-23', 'new': '01', 'returning': '07'},
    {'date': '2025-04-24', 'new': '05', 'returning': '09'},
    {'date': '2025-04-25', 'new': '04', 'returning': '06'},
    {'date': '2025-04-27', 'new': '13', 'returning': '11'},
    {'date': '2025-04-28', 'new': '08', 'returning': '17'},
  ];

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
        onEnter:  (_) => setState(() => _isHovering = true),
    onExit:  (_) => setState(() => _isHovering = false),
    child:Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:_isHovering ? AppThemes.color1 : AppThemes.color3,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTemplateText(text:
            "Returning and New Users",textType: TextType.headingTitle,
          ),
          const SizedBox(height: 35),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(2),
            },
            children: [
              // Table Header
               TableRow(
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 43),
                    child: CommonTemplateText(text:
                      "Date",
                      style: TextStyleTypography.typoMediumStyle14.copyWith(fontFamily: 'Inter',color:AppThemes.getColor9(context)),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 43),
                    child: CommonTemplateText(text:
                      "New User",
                      style:TextStyleTypography.typoMediumStyle14.copyWith(fontFamily: 'Inter',color:AppThemes.getColor9(context)),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 43),
                    child: CommonTemplateText(text:
                      "Returning User",
                      style:TextStyleTypography.typoMediumStyle14.copyWith(fontFamily: 'Inter',color:AppThemes.getColor9(context)),
                    ),
                  ),
                ],
              ),
              // Data rows
              ...userData.map((row) {
                return TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: CommonTemplateText(text:
                        row['date']!,
                        style: TextStyleTypography.typoMediumStyle12.copyWith(color: AppThemes.color8,fontFamily: 'Inter',fontWeight: FontWeight.w400),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: CommonTemplateText(text:
                        row['new']!,
                        style: TextStyleTypography.typoMediumStyle12.copyWith(color: AppThemes.color8,fontFamily: 'Inter',fontWeight: FontWeight.w400),
                        // textAlign: TextAlign.center,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: CommonTemplateText(text:
                        row['returning']!,
                        style: TextStyle(color: AppThemes.color8,fontFamily: 'Inter',fontWeight: FontWeight.w400),
                        // textAlign: TextAlign.center,
                      ),
                    ),
                  ]
                );
              }).toList(),
            ],
            border: TableBorder(
            horizontalInside: BorderSide(
              color: AppThemes.color7,
              width: 1,
            ),
          ),
          ),
        ],
      ),
      ),
    );
  }
}
*/

/* previous code of donut chart
class DonutChartExample extends StatefulWidget {
  const DonutChartExample({super.key});

  @override
  State<DonutChartExample> createState() => _DonutChartExampleState();
}
class _DonutChartExampleState extends State<DonutChartExample> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovering ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTemplateText(
              text: 'Top Unique Users By Channel',
              textType: TextType.headingTitle,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 3,
                        centerSpaceRadius: 85,
                        startDegreeOffset: 15,
                        sections: [
                          PieChartSectionData(
                            color: const Color(0xFFF5B642),
                            value: 15,
                            title: '',
                            radius: 20,
                          ),
                          PieChartSectionData(
                            showTitle: false,
                            borderSide: BorderSide.none,
                            color: const Color(0xFF4A90E2),
                            value: 30,
                            title: '',
                            radius: 20,
                          ),
                          PieChartSectionData(
                            color: const Color(0xFF23C9C9),
                            value: 10,
                            title: '',
                            radius: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 40),

                /// Expanded Legend Column
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      LegendItem(
                        color: Color(0xFF2E5A87),
                        label: 'Organic Search',
                        value: '15 (26.32%)',
                      ),
                      SizedBox(height: 10),
                      LegendItem(
                        color: Color(0xFFF5B642),
                        label: 'Referral',
                        value: '15 (26.32%)',
                      ),
                      SizedBox(height: 10),
                      LegendItem(
                        color: Color(0xFF4A90E2),
                        label: 'Referral',
                        value: '30 (52.63%)',
                      ),
                      SizedBox(height: 10),
                      LegendItem(
                        color: Color(0xFF23C9C9),
                        label: 'Referral',
                        value: '0 (0.00%)',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
*/

/* Device Usage chart
class DeviceUsageChart extends StatefulWidget {
  const DeviceUsageChart({super.key});

  @override
  State<DeviceUsageChart> createState() => _DeviceUsageChartState();
}

class _DeviceUsageChartState extends State<DeviceUsageChart> {
  bool _isHovered = false;
  @override
  Widget build(BuildContext context) {
    final data = [
      {'title': 'Mobile', 'value': 112.0, 'color': const Color(0xFF3A5A75)},
      {'title': 'Desktop', 'value': 24.0, 'color': const Color(0xFFFFB94E)},
      {'title': 'Tablet', 'value': 9.0, 'color': const Color(0xFF4C91F0)},
      {'title': 'Smart TV', 'value': 10.145, 'color': const Color(0xFF21D0C3)},
    ];

    final total = data.fold<double>(0.0, (sum, item) => sum + (item['value'] as double));

    return MouseRegion(
        onHover: (_) => setState(() => _isHovered = true),
    onExit: (_) => setState(() => _isHovered = false),
    child:Container(
        padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
    color:_isHovered ? AppThemes.color1 : AppThemes.color3,
    borderRadius: BorderRadius.circular(5),
    ),    child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTemplateText(text:
              'What devices are people using?',textType: TextType.headingTitle,
            ),
            Row(
              children: [
                // Pie chart
                Expanded(
                  flex: 3,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 0,
                        centerSpaceRadius: 0,
                        startDegreeOffset: 10,
                        sections: data.asMap().entries.map((entry) {
                          final index = entry.key;
                          final item = entry.value;
                          final isMobile = index == 0;

                          return PieChartSectionData(
                            color: item['color'] as Color,
                            value: item['value'] as double,
                            title: '',
                            radius: isMobile ? 100 : 90,
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 40),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: data.map((item) {
                    final value = item['value'] as double;
                    final percent = (value / total) * 100;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Dot
                          Container(
                            width: 12,
                            height: 12,
                            margin: const EdgeInsets.only(top: 4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: item['color'] as Color,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonTemplateText(text:
                                  item['title'] as String,textType: TextType.title,
                                  style: TextStyleTypography.typoMediumStyle14.copyWith(fontFamily: 'Public Sans',color:AppThemes.color9,fontSize: 14),
                                ),
                                // const SizedBox(height: 4),
                                CommonTemplateText(text:
                                  '${value.round()} (${percent.toStringAsFixed(2)}%)',
                                  style: TextStyleTypography.typoNormalStyle20.copyWith(
                                    fontSize: 19,
                                    fontFamily: 'Public Sans',
                                    color: AppThemes.color8,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),

              ],
            ),
          ],
        ),
    )
      );
  }
}
*/ */

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';

import '../../../../../widgets/custom_daterange/custom_daterange_picker.dart';
import '../../shimmer/analytics_shimmer.dart';
import 'analytics_bloc/analytics_bloc.dart';
import 'analytics_bloc/analytics_model.dart';
import 'seo.dart';

class Analytics extends StatefulWidget {
  final int? projectId;
  final Project project;
  final String appName;
  const Analytics({super.key, this.projectId, required this.project, required this.appName});

  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  double appbarSize = 75.0;
  bool _editorButtonLoading = true;
  bool isSmallScreen = false;
  bool isTooSmall = false;
  int _hoveredSectionIndexPie = -1;
  int _hoveredSectionIndexDonut = -1;
  DateTime now = DateTime.now();
  String startDate = '';
  String endDate = '';

  final GlobalKey _widgetKey = GlobalKey();

  final List<Color> chartColors = [
    Color(0xFF3A5A75),
    Color(0xFFFFB94E),
    Color(0xFF4C91F0),
    Color(0xFF21D0C3),
    Color(0xFFE74C3C),
  ];

  double total = 0.0;
  double totalii = 0.0;

  @override
  void initState() {
    super.initState();
    setState(() {
      startDate = DateFormat('d MMM yyyy').format(now);
      endDate = DateFormat('d MMM yyyy').format(now);
    });
    context.read<AnalyticsBloc>().add(FetchAnalyticsData(widget.projectId ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Set isSmallScreen based on screen width
        if (constraints.maxWidth >= 1200) {
          isSmallScreen = false;
        } else {
          isSmallScreen = true;
        }
        return Scaffold(
          body: RContainer(
              height: double.infinity,
              width: double.infinity,
              child: SingleChildScrollView(
                child: RColumn(
                  children: [
                    RContainer(
                      bgColor: AppThemes.color2,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonHeader(
                                appName: widget.appName,
                                project: widget.project,
                                isLoading: _editorButtonLoading,
                              ),
                              SizedBox(height: 30),
                              Divider(color: AppThemes.color7, height: 1),
                              SizedBox(height: 30.0),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  bool isSmallScreen = constraints.maxWidth < 600; // Adjust breakpoint as needed

                                  if (isSmallScreen) {
                                    // Vertical layout for small screens
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  CommonTemplateText(
                                                    text: "Analytics",
                                                    textType: TextType.headingTitle,
                                                  ),
                                                  SizedBox(height: 5.0),
                                                  CommonTemplateText(
                                                    text: "Control and analyze your data in the easiest way.",
                                                    textType: TextType.headingSubTitle,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              RSVGIcon(
                                                imageName: 'calender',
                                                imagePath: 'svg',
                                                height: 16,
                                                width: 16,
                                                color: AppThemes.getColor9(context),
                                              ),
                                              SizedBox(width: 10),
                                              CommonTemplateText(
                                                text: '21 Apr 2025 - 28 Apr 2025',
                                                textType: TextType.title,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  } else {
                                    // Horizontal layout for larger screens
                                    return Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CommonTemplateText(
                                              text: "Analytics",
                                              textType: TextType.headingTitle,
                                            ),
                                            SizedBox(height: 5.0),
                                            CommonTemplateText(
                                              text: "Control and analyze your data in the easiest way.",
                                              textType: TextType.headingSubTitle,
                                            ),
                                          ],
                                        ),
                                        Spacer(),
                                        Align(
                                          alignment: Alignment.topRight,
                                          child: Padding(
                                            padding: const EdgeInsets.only(top: 8.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                RSVGIcon(
                                                  imageName: 'calender',
                                                  imagePath: 'svg',
                                                  height: 16,
                                                  width: 16,
                                                  color: AppThemes.getColor9(context),
                                                ),
                                                SizedBox(width: 10),
                                                GestureDetector(
                                                  onTap: () {
                                                    final context = _widgetKey.currentContext;
                                                    if (context != null) {
                                                      final renderBox = context.findRenderObject() as RenderBox;
                                                      final position = renderBox.localToGlobal(Offset.zero);
                                                      final size = renderBox.size;

                                                      debugPrint('X: ${position.dx}, Y: ${position.dy}');
                                                      debugPrint('Width: ${size.width}, Height: ${size.height}');

                                                      CustomDateRangePicker.showPopup(
                                                        context,
                                                        primaryColor: Colors.blue,
                                                        position: Offset(position.dx - 200, position.dy + 30),
                                                        onDateRangeChanged: (start, end) {
                                                          setState(() {
                                                            startDate = DateFormat('d MMM yyyy').format(start ?? now);
                                                            endDate = DateFormat('d MMM yyyy').format(end ?? now);
                                                            // your date logic
                                                          });
                                                        },
                                                      );
                                                    }
                                                  },
                                                  child: CommonTemplateText(
                                                    key: _widgetKey,
                                                    text: '$startDate - $endDate',
                                                    textType: TextType.title,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                },
                              ),
                              SizedBox(height: 30.0),

                              LayoutBuilder(
                                builder: (context, constraints) {
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        // Allow content to wrap within available space
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CommonTemplateText(
                                              text: "Google Analytics Acquisition Overview",
                                              textType: TextType.headingTitle,
                                            ),
                                            SizedBox(height: 10.0),
                                            CommonTemplateText(
                                              text: "Google Data Processing latency is 24-48 hours. This can delay updates to reports and metrics for up to two days.",
                                              textType: TextType.headingSubTitle,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),

                              SizedBox(height: 30.0),

                              BlocConsumer<AnalyticsBloc, AnalyticsState>(
                                listener: (context, state) {
                                  if (state is AnalyticsErrorState) {
                                    setState(() {
                                      _editorButtonLoading = false;
                                    });
                                    showToastMessage(context, false, state.errorMessage);
                                  }
                                  if (state is AnalyticsLoadedState) {
                                    setState(() {
                                      _editorButtonLoading = false;
                                    });
                                  }
                                  if (state is AnalyticsLoadingState) {
                                    setState(() {
                                      _editorButtonLoading = true;
                                    });
                                  }
                                },
                                builder: (context, state) {
                                  if (state is AnalyticsLoadingState) {
                                    return Center(
                                      child: AnalyticsShimmer(),
                                    );
                                  } else if (state is AnalyticsLoadedState) {
                                    return Column(
                                      children: [
                                        GridViewWidget(dataRows: state.analyticsModel.dataRows),
                                        const SizedBox(height: 20),

                                        /// Responsive Section 1: Bar Chart and Table

                                        isSmallScreen
                                            ? Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: AppThemes.color3,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              height: 420,
                                              width: MediaQuery.sizeOf(context).width * 0.4,
                                              child: SizedBox(
                                                  height: 100,
                                                  width: 100,
                                                  child: BarChartSample2(
                                                    state.analyticsModel.dataRows?.newVsReturningOverview,
                                                  )),
                                            ),
                                            SizedBox(height: 20),
                                            Container(
                                              decoration: BoxDecoration(
                                                color: AppThemes.color3,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              height: 420,
                                              width: MediaQuery.sizeOf(context).width * 0.4,
                                              child: SizedBox(
                                                height: 100,
                                                width: 100,
                                                child: ReturningNewUsersTable(state.analyticsModel.dataRows?.newVsReturningOverview),
                                              ),
                                            ),
                                          ],
                                        )
                                            : Row(
                                          children: [
                                            Expanded(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: AppThemes.color3,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                                height: 460,
                                                child: BarChartSample2(state.analyticsModel.dataRows?.newVsReturningOverview),
                                              ),
                                            ),
                                            const SizedBox(width: 20), // Adds fixed space between the containers
                                            Expanded(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: AppThemes.color3,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                                height: 460,
                                                child: ReturningNewUsersTable(state.analyticsModel.dataRows?.newVsReturningOverview),
                                              ),
                                            ),
                                                ],
                                        ),

                                        SizedBox(height: 20),

                                        /// Responsive Section 2: Donut Chart and Device Usage Chart

                                        isSmallScreen
                                            ? Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          // crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: AppThemes.color3,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              height: MediaQuery.sizeOf(context).width * 0.3,
                                              width: MediaQuery.sizeOf(context).width * 0.78,
                                              child: SizedBox(
                                                height: 100,
                                                width: 100,
                                                child: Column(
                                                  children: [
                                                    SizedBox(height: 20),
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 20.0),
                                                      child: Align(
                                                        alignment: Alignment.topLeft,
                                                        child: CommonTemplateText(
                                                          text: 'Top unique users by channel',
                                                          textType: TextType.headingTitle,
                                                        ),
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        _donutChart(MediaQuery.sizeOf(context).width * 0.3, state.analyticsModel.dataRows?.acquisition),
                                                        _buildDonutChartLegend(state.analyticsModel.dataRows?.acquisition, total, 6, 14, 12, MediaQuery.sizeOf(context).width * 0.3,
                                                            MediaQuery.sizeOf(context).width * 0.3, true),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 20),
                                            Container(
                                              decoration: BoxDecoration(
                                                color: AppThemes.color3,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              height: MediaQuery.sizeOf(context).width * 0.3,
                                              width: MediaQuery.sizeOf(context).width * 0.78,
                                              child: SizedBox(
                                                height: 100,
                                                width: 100,
                                                child: Column(
                                                  children: [
                                                    SizedBox(height: 20),
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 20.0),
                                                      child: Align(
                                                        alignment: Alignment.topLeft,
                                                        child: CommonTemplateText(
                                                          text: 'What devices are people using',
                                                          textType: TextType.headingTitle,
                                                        ),
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        _buildPieChart(MediaQuery.sizeOf(context).width * 0.3, state.analyticsModel.dataRows?.platformOverview),
                                                        _buildPieChartLegend(state.analyticsModel.dataRows?.platformOverview, total, 6, 14, 12, MediaQuery.sizeOf(context).width * 0.3,
                                                            MediaQuery.sizeOf(context).width * 0.3, true),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        )
                                            : Row(
                                          children: [
                                            Expanded(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: AppThemes.color3,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                                height: 400, // Set fixed height
                                                child: Column(
                                                  children: [
                                                    const SizedBox(height: 20),
                                                    const Padding(
                                                      padding: EdgeInsets.only(left: 20.0),
                                                      child: Align(
                                                        alignment: Alignment.topLeft,
                                                        child: CommonTemplateText(
                                                          text: 'Top unique users by channel',
                                                          textType: TextType.headingTitle,
                                                        ),
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        _donutChart(300, state.analyticsModel.dataRows?.acquisition),
                                                        SizedBox(width: MediaQuery.sizeOf(context).width * ((1 / 20))),
                                                        _buildDonutChartLegend(
                                                            state.analyticsModel.dataRows?.acquisition, total, 6, 14, 12, 300, MediaQuery.sizeOf(context).width * (1 / 10), false),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 20), // spacing between the containers
                                            Expanded(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: AppThemes.color3,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                                height: 400,
                                                child: Column(
                                                  children: [
                                                    const SizedBox(height: 20),
                                                    const Padding(
                                                      padding: EdgeInsets.only(left: 20.0),
                                                      child: Align(
                                                        alignment: Alignment.topLeft,
                                                        child: CommonTemplateText(
                                                          text: 'What devices are people using',
                                                          textType: TextType.headingTitle,
                                                        ),
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        _buildPieChart(300, state.analyticsModel.dataRows?.platformOverview),
                                                        SizedBox(width: MediaQuery.sizeOf(context).width * ((1 / 20))),
                                                        _buildPieChartLegend(
                                                            state.analyticsModel.dataRows?.platformOverview, total, 6, 14, 12, 300, MediaQuery.sizeOf(context).width * (1 / 10), false),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 20),
                                      ],
                                    );
                                  } else {
                                    return Center(child: NoDataFounds());
                                  }
                                },
                              ),

                              /// Content
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        );
      },
    );
  }

  Widget _buildPieChart(double size, List<PlatformOverview>? data) {
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        height: size - 50,
        width: size - 50,
        child: Transform.scale(
          scale: 1.3,
          child: PieChart(
            PieChartData(
              sectionsSpace: 0,
              centerSpaceRadius: 0,
              startDegreeOffset: 50,
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {
                  setState(() {
                    if (!event.isInterestedForInteractions || pieTouchResponse == null || pieTouchResponse.touchedSection == null) {
                      _hoveredSectionIndexPie = -1;
                      return;
                    }
                    _hoveredSectionIndexPie = pieTouchResponse.touchedSection!.touchedSectionIndex;
                  });
                },
              ),
              sections: data?.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isHovered = index == _hoveredSectionIndexPie;

                final baseRadius = size / 4.5;

                // Ensure 'metric' is treated as a double and cast to a valid number
                final value = item.metric != null ? double.tryParse(item.metric!) : 0.0;

                return PieChartSectionData(
                  color: chartColors[index],
                  value: value ?? 0.0,
                  title: '', // You can modify this to show a title if needed
                  radius: isHovered ? baseRadius + 12 : baseRadius,
                  titlePositionPercentageOffset: 0.6,
                );
              }).toList() ??
                  [],
            ),
          ),
        ),
      ),
    );
  }

  Widget _donutChart(double size, List<Acquisition>? data) {
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        height: size - 50,
        width: size - 50,
        child: PieChart(
          PieChartData(
            sectionsSpace: 5,
            centerSpaceRadius: size / 4, // Bigger hole
            startDegreeOffset: 50,
            pieTouchData: PieTouchData(
              touchCallback: (FlTouchEvent event, pieTouchResponse) {
                setState(() {
                  if (!event.isInterestedForInteractions || pieTouchResponse == null || pieTouchResponse.touchedSection == null) {
                    _hoveredSectionIndexDonut = -1;
                    return;
                  }
                  _hoveredSectionIndexDonut = pieTouchResponse.touchedSection!.touchedSectionIndex;
                });
              },
            ),
            sections: data?.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isHovered = index == _hoveredSectionIndexDonut;

              final baseRadius = size / 28; // Thinner section

              // Parse 'metric' as double to ensure it's a valid number
              final value = item.metric != null ? double.tryParse(item.metric!) : 0.0;

              return PieChartSectionData(
                color: chartColors[index],
                value: value ?? 0.0,
                title: '', // You can modify this to show a title if needed
                radius: isHovered ? baseRadius + 8 : baseRadius,
                titlePositionPercentageOffset: 0.6,
              );
            }).toList() ??
                [],
          ),
        ),
      ),
    );
  }

  Widget _buildPieChartLegend(
      List<PlatformOverview>? parsedData,
      double total,
      double spacing,
      double labelFontSize,
      double valueFontSize,
      double height,
      double width,
      bool isSmall,
      ) {
    return Padding(
      padding: isSmall ? EdgeInsets.only(top: 0.0) : EdgeInsets.only(top: 35.0),
      child: SizedBox(
        height: height - 50,
        width: width,
        child: Transform.scale(
          scale: 1.3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: parsedData?.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final value = item.metric != null ? double.tryParse(item.metric!) : 0.0;
              final percent = total > 0 ? (value ?? 0.0) / total * 100 : 0;

              return Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start, // Ensure everything aligns vertically in the middle
                      children: [
                        // Colored Dot
                        Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: chartColors[index % chartColors.length],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12), // Space between dot and text
                    isSmall
                        ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center, // Align text in the middle
                      children: [
                        CommonTemplateText(
                          text: item.dimension ?? 'No Title',
                          textType: TextType.title,
                          style: TextStyleTypography.typoMediumStyle14.copyWith(
                            fontFamily: 'Inter',
                            color: AppThemes.color9,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(width: 10),
                        CommonTemplateText(
                          text: '${value?.round()} (${percent.toStringAsFixed(2)}%)',
                          style: TextStyle(
                            fontSize: 19,
                            fontFamily: 'Inter',
                            color: AppThemes.color8,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    )
                        : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTemplateText(
                          text: item.dimension ?? 'No Title',
                          // textType: TextType.headingTitle,
                          style: TextStyle(fontSize: 12, fontFamily: 'Inter', color: AppThemes.color9, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(width: 10),
                        CommonTemplateText(
                          text: '${value?.round()} (${percent.toStringAsFixed(2)}%)',
                          style: TextStyle(fontSize: 14, fontFamily: 'Inter', color: AppThemes.color8, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }).toList() ??
                [],
          ),
        ),
      ),
    );
  }

  Widget _buildDonutChartLegend(
      List<Acquisition>? data,
      double total,
      double spacing,
      double labelFontSize,
      double valueFontSize,
      double height,
      double width,
      bool isSmall,
      ) {
    return Padding(
      padding: isSmall ? EdgeInsets.only(top: 0.0) : EdgeInsets.only(top: 35.0),
      child: SizedBox(
        height: height - 50,
        width: width,
        child: Transform.scale(
          scale: 1.3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: data?.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final value = item.metric != null ? double.tryParse(item.metric!) : 0.0;
              final percent = total > 0 ? (value ?? 0.0) / total * 100 : 0;

              return Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Dot with matching color
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: chartColors[index % chartColors.length],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    isSmall
                        ? Row(
                      children: [
                        CommonTemplateText(
                          text: item.dimension ?? 'No Title',
                          textType: TextType.title,
                          style: TextStyleTypography.typoMediumStyle14.copyWith(
                            fontFamily: 'Inter',
                            color: AppThemes.color9,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(width: 10),
                        CommonTemplateText(
                          text: '${value?.round()} (${percent.toStringAsFixed(2)}%)',
                          style: TextStyle(
                            fontSize: 19,
                            fontFamily: 'Inter',
                            color: AppThemes.color8,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    )
                        : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTemplateText(
                          text: item.dimension ?? 'No Title',
                          // textType: TextType.headingTitle,
                          style: TextStyle(fontSize: 12, fontFamily: 'Inter', color: AppThemes.color9, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(width: 10),
                        CommonTemplateText(
                          text: '${value?.round()} (${percent.toStringAsFixed(2)}%)',
                          style: TextStyle(fontSize: 14, fontFamily: 'Inter', color: AppThemes.color8, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }).toList() ??
                [],
          ),
        ),
      ),
    );
  }
}

final List<PlatformOverview> sampleData = [
  PlatformOverview(
    dimension: "deviceType",
    metric: "activeUsers",
    label: "Mobile",
  ),
  PlatformOverview(
    dimension: "browser",
    metric: "pageViews",
    label: "Chrome",
  ),
  PlatformOverview(
    dimension: "country",
    metric: "sessions",
    label: "USA",
  ),
];

class BarChartSample2 extends StatefulWidget {
  final List<NewVsReturningOverview>? data;

  const BarChartSample2(this.data, {super.key});

  @override
  State<BarChartSample2> createState() => _BarChartSample2State();
}

class _BarChartSample2State extends State<BarChartSample2> {
  final double width = 7;
  bool _isHovering = false;
  late List<BarChartGroupData> rawBarGroups;
  late List<String> dateLabels;

  @override
  void initState() {
    super.initState();
    _generateBarGroups();
  }

  void _generateBarGroups() {
    final dataList = widget.data ?? [];
    rawBarGroups = [];
    dateLabels = [];

    for (int i = 0; i < dataList.length; i++) {
      final item = dataList[i];
      final newUsers = double.tryParse(item.newUsers ?? '0') ?? 0;
      final returningUsers = double.tryParse(item.returning ?? '0') ?? 0;
      final label = item.date ?? '';

      rawBarGroups.add(makeGroupData(i, newUsers, returningUsers));
      dateLabels.add(label);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.1,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovering = true),
        onExit: (_) => setState(() => _isHovering = false),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _isHovering ? AppThemes.color1 : AppThemes.color3,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              CommonTemplateText(
                text: 'Returning and New Users',
                textType: TextType.headingTitle,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: BarChart(
                  BarChartData(
                    backgroundColor: Colors.transparent,
                    maxY: _calculateMaxY(),
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          return BarTooltipItem(
                            rod.toY.toInt().toString(),
                            const TextStyle(color: Colors.white),
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: leftTitles,
                          reservedSize: 40,
                        ),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: bottomTitles,
                          reservedSize: 32,
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: rawBarGroups,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: _calculateInterval(),
                      getDrawingHorizontalLine: (value) => FlLine(
                        color: const Color(0xFF3A3A3A),
                        strokeWidth: 1,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LegendDot(color: AppThemes.appColor),
                  const SizedBox(width: 4),
                  CommonTemplateText(
                    text: 'New',
                    textType: TextType.subtitle,
                    style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontFamily: 'Public Sans',
                      color: AppThemes.lightColor5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const LegendDot(color: Color(0xff95C4F9)),
                  const SizedBox(width: 4),
                  CommonTemplateText(
                    text: 'Returning User',
                    textType: TextType.subtitle,
                    style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontFamily: 'Public Sans',
                      color: AppThemes.lightColor5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _calculateInterval() {
    final allValues = rawBarGroups.expand((g) => g.barRods.map((r) => r.toY)).toList();
    final maxVal = allValues.isEmpty ? 0 : allValues.reduce((a, b) => a > b ? a : b);

    if (maxVal <= 10) return 2;
    if (maxVal <= 100) return 10;
    if (maxVal <= 1000) return 100;
    if (maxVal <= 10000) return 1000;
    if (maxVal <= 50000) return 5000;
    return 10000;
  }

  double _calculateMaxY() {
    final allValues = rawBarGroups.expand((g) => g.barRods.map((r) => r.toY)).toList();
    final maxVal = allValues.isEmpty ? 0 : allValues.reduce((a, b) => a > b ? a : b);
    final interval = _calculateInterval();
    return (maxVal / interval).ceil() * interval;
  }

  Widget leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff949494),
      fontWeight: FontWeight.w500,
      fontSize: 14,
    );

    final interval = _calculateInterval();
    if (value % interval == 0) {
      String text;
      if (value >= 1000000) {
        text = '${(value / 1000000).toStringAsFixed(1)}M';
      } else if (value >= 1000) {
        text = '${(value / 1000).toStringAsFixed(0)}K';
      } else {
        text = value.toInt().toString();
      }
      return SideTitleWidget(meta: meta, space: 6, child: Text(text, style: style));
    }

    return const SizedBox.shrink();
  }

  Widget bottomTitles(double value, TitleMeta meta) {
    final index = value.toInt();
    if (index >= dateLabels.length) return const SizedBox.shrink();
    return SideTitleWidget(
      meta: meta,
      space: 8,
      child: Text(
        _formatDate(dateLabels[index]),
        style: TextStyleTypography.typoMediumStyle14.copyWith(
          fontFamily: 'Inter',
          color: AppThemes.color8,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _formatDate(String? dateStr) {
    try {
      final date = DateTime.tryParse(dateStr ?? '');
      if (date != null) {
        return '${date.day} ${_monthAbbreviation(date.month)}';
      }
    } catch (_) {}
    return '';
  }

  String _monthAbbreviation(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  BarChartGroupData makeGroupData(int x, double newUser, double returningUser) {
    return BarChartGroupData(
      x: x,
      barsSpace: 4,
      barRods: [
        BarChartRodData(
          toY: newUser,
          color: const Color(0xff1976d2),
          width: width,
          borderRadius: BorderRadius.zero,
        ),
        BarChartRodData(
          toY: returningUser,
          color: const Color(0xff64b5f6),
          width: width,
          borderRadius: BorderRadius.zero,
        ),
      ],
    );
  }
}

class LegendDot extends StatelessWidget {
  final Color color;
  const LegendDot({required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

class ReturningNewUsersTable extends StatefulWidget {
  final List<NewVsReturningOverview>? data;

  const ReturningNewUsersTable(this.data, {super.key});

  @override
  State<ReturningNewUsersTable> createState() => _ReturningNewUsersTableState();
}

class _ReturningNewUsersTableState extends State<ReturningNewUsersTable> {
  bool _isHovering = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<NewVsReturningOverview> userData = widget.data ?? [];

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovering ? AppThemes.color1 : AppThemes.color3,
          borderRadius: BorderRadius.circular(5),
        ),
        height: 400, // Fixed height to match parent layout
        child: ClipRect(
          child: Listener(
            // Capture all mouse scroll events when hovering
            onPointerSignal: _isHovering
                ? (signal) {
              if (signal is PointerScrollEvent) {
                // Manually handle scroll to prevent propagation
                final newOffset = _scrollController.offset + signal.scrollDelta.dy;
                final maxExtent = _scrollController.position.maxScrollExtent;
                final minExtent = _scrollController.position.minScrollExtent;
                // Clamp the offset to prevent overscroll
                _scrollController.jumpTo(
                  newOffset.clamp(minExtent, maxExtent),
                );
              }
            }
                : null,
            child: GestureDetector(
              // Consume drag-based scroll events when hovering
              onVerticalDragUpdate: _isHovering
                  ? (details) {
                // Manually update scroll position for drag
                final newOffset = _scrollController.offset - details.delta.dy;
                final maxExtent = _scrollController.position.maxScrollExtent;
                final minExtent = _scrollController.position.minScrollExtent;
                _scrollController.jumpTo(
                  newOffset.clamp(minExtent, maxExtent),
                );
              }
                  : null,
              onPanUpdate: _isHovering
                  ? (details) {
                // Handle pan gestures similarly
                final newOffset = _scrollController.offset - details.delta.dy;
                final maxExtent = _scrollController.position.maxScrollExtent;
                final minExtent = _scrollController.position.minScrollExtent;
                _scrollController.jumpTo(
                  newOffset.clamp(minExtent, maxExtent),
                );
              }
                  : null,
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const ClampingScrollPhysics(), // Use ClampingScrollPhysics for no overscroll
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTemplateText(
                      text: "Returning and New Users",
                      textType: TextType.headingTitle,
                    ),
                    const SizedBox(height: 35),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(2),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(2),
                      },
                      border: TableBorder(
                        horizontalInside: BorderSide(
                          color: AppThemes.color7,
                          width: 1,
                        ),
                      ),
                      children: [
                        // Table Header
                        TableRow(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 43),
                              child: CommonTemplateText(
                                text: "Date",
                                style: TextStyleTypography.typoMediumStyle14.copyWith(
                                  fontFamily: 'Inter',
                                  color: AppThemes.getColor9(context),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 43),
                              child: CommonTemplateText(
                                text: "New User",
                                style: TextStyleTypography.typoMediumStyle14.copyWith(
                                  fontFamily: 'Inter',
                                  color: AppThemes.getColor9(context),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 43),
                              child: CommonTemplateText(
                                text: "Returning User",
                                style: TextStyleTypography.typoMediumStyle14.copyWith(
                                  fontFamily: 'Inter',
                                  color: AppThemes.getColor9(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Data Rows
                        ...userData.map((row) {
                          return TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: CommonTemplateText(
                                  text: _formatDate(row.date),
                                  style: TextStyleTypography.typoMediumStyle12.copyWith(
                                    color: AppThemes.color8,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: CommonTemplateText(
                                  text: row.newUsers ?? '0',
                                  style: TextStyleTypography.typoMediumStyle12.copyWith(
                                    color: AppThemes.color8,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: CommonTemplateText(
                                  text: row.returning ?? '0',
                                  style: TextStyleTypography.typoMediumStyle12.copyWith(
                                    color: AppThemes.color8,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(String? rawDate) {
    if (rawDate == null) return '';
    try {
      final date = DateTime.parse(rawDate);
      return '${date.day.toString().padLeft(2, '0')} ${_monthAbbr(date.month)}';
    } catch (e) {
      return rawDate;
    }
  }

  String _monthAbbr(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}

class GridViewWidget extends StatefulWidget {
  final DataRows? dataRows;

  const GridViewWidget({
    super.key,
    required this.dataRows,
  });

  @override
  State<GridViewWidget> createState() => _GridViewWidgetState();
}

class _GridViewWidgetState extends State<GridViewWidget> {
  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final pageData = widget.dataRows?.pageOverview ?? [];

    // Helper to find value by key
    String getValue(String key) {
      return pageData
          .firstWhere(
            (item) => item.key?.toLowerCase() == key.toLowerCase(),
        orElse: () => PageOverview(value: '0'),
      )
          .value ??
          '0';
    }

    final List<Map<String, dynamic>> listOfItems = [
      {
        'label': 'Sessions',
        'value': getValue('Sessions'),
        'icon': const RSVGIcon(imageName: 'grid1', imagePath: 'svg'),
      },
      {
        'label': 'Active Users',
        'value': getValue('Active users'),
        'icon': const RSVGIcon(imageName: 'grid2', imagePath: 'svg'),
      },
      {
        'label': 'Bounce Rate',
        'value': getValue('Bounce rate'),
        'icon': const RSVGIcon(imageName: 'grid3', imagePath: 'svg'),
      },
      {
        'label': 'Sessions Per User',
        'value': getValue('Sessions per user'),
        'icon': const RSVGIcon(imageName: 'grid4', imagePath: 'svg'),
      },
      {
        'label': 'Average Session',
        'value': getValue('Average session duration'),
        'icon': const RSVGIcon(imageName: 'grid5', imagePath: 'svg'),
      },
      {
        'label': 'Views Per Session',
        'value': getValue('Screen page views per session'),
        'icon': const RSVGIcon(imageName: 'grid6', imagePath: 'svg'),
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine the number of columns based on available width
        int crossAxisCount;
        if (constraints.maxWidth >= 1200) {
          crossAxisCount = 6; // 6 columns for large screens
        } else if (constraints.maxWidth >= 600) {
          crossAxisCount = 3; // 3 columns for medium screens
        } else {
          crossAxisCount = 1; // 1 column for mobile
        }

        return GridView.builder(
          itemCount: listOfItems.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 172 / 165, // Fixed width:height ratio (172px width, 165px height)
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            mainAxisExtent: 165, // Fixed height of each grid item
          ),
          itemBuilder: (context, index) {
            final metric = listOfItems[index];
            final isHovered = hoveredIndex == index;

            return MouseRegion(
              onEnter: (_) => setState(() => hoveredIndex = index),
              onExit: (_) => setState(() => hoveredIndex = null),
              child: Container(
                width: 172, // Fixed width
                height: 165, // Fixed height
                decoration: BoxDecoration(
                  color: isHovered ? AppThemes.color1 : AppThemes.color3,
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 56, width: 56, child: metric['icon']),
                    const SizedBox(height: 10),
                    Text(
                      metric['value'],
                      style: TextStyleTypography.typoNormalStyle20.copyWith(
                        fontFamily: 'Inter',
                        color: AppThemes.color9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      metric['label'],
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                        fontFamily: 'Inter',
                        color: AppThemes.color8,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
