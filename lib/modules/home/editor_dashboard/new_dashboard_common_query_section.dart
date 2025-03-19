import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class NewdashboardCommonQuerySection extends StatefulWidget implements PreferredSizeWidget {

  const NewdashboardCommonQuerySection({super.key});

  @override
  State<NewdashboardCommonQuerySection> createState() => _NewdashboardCommonQuerySectionState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewdashboardCommonQuerySectionState extends State<NewdashboardCommonQuerySection> {
  ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);
  ValueNotifier<int> lineCountNotifier = ValueNotifier<int>(1);
  final List<String> tabs = ['tabler_icon_search', 'folder2', 'rounded_tick','rounded_cross','clear','battery'];
  double _textFieldWidth = 300;  // Default width
  ScrollController appBarController1= ScrollController();
  TextEditingController _controller = TextEditingController(
              text: '''
          SELECT 'actor'.'actor_id',
                 'actor'.'first_name_id',
                 'actor'.'last_name_id',
                 'actor'.'last_update_id'
          FROM 'sakila'.'actor';
              ''',
            );

  // Calculate the number of lines in the code
  int _calculateLines() {
    final text = _controller.text;
    if (text.isEmpty) return 1;  // Always show at least one line

    final span = TextSpan(
      text: text,
      style: TextStyle(fontSize: 14, height: 2),  // Match TextField style
    );

    final tp = TextPainter(
      text: span,
      maxLines: null,  // Allow unlimited lines
      textDirection: TextDirection.ltr,
    );

    tp.layout(maxWidth: _textFieldWidth);  // Use dynamic width

    // Calculate the total number of visual lines
    return tp.computeLineMetrics().length;
  }
  @override
  void initState() {
    // Update the line count on initial load
    lineCountNotifier.value = _calculateLines();
    _controller.addListener(() {
      // Update the line count whenever the text changes
      lineCountNotifier.value = _calculateLines();
    });

    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: MyCustomScrollBehavior(),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 7,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  _textFieldWidth = constraints.maxWidth;  // Dynamic width adjustment

                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Line Numbers
                      Container(
                        padding: const EdgeInsets.only(left: 16.0, top: 12, bottom: 12),
                        child: ValueListenableBuilder<int>(
                          valueListenable: lineCountNotifier,
                          builder: (context, lineCount, child) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: List.generate(
                                lineCount,
                                    (index) => Text(
                                  '${index + 1}',
                                  style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 14, height: 2),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      // Code Editor (TextField)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 18.0, top: 0, bottom: 0),
                          child: TextField(
                            controller: _controller,
                            maxLines: null,  // Allow unlimited lines
                            style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(context).colorScheme.onPrimary,
                              height: 2,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.only(left: 33.0, right: 8.0, top:11, bottom: 11),
                            ),
                            cursorColor: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Expanded(
              flex:3,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left:18.0, right:18, top: 12),
                      child: RContainer(
                        height: 40,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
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
                                                null,
                                                null,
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
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(String label,
      [String? counter, Color? color, bool isSelected = false]) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? Theme.of(context).dividerColor : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          RSVGIcon(
            imageName: label,
            imagePath: "svg",
            height: 24.0,
            width: 24.0,
            color: AppThemes.commonExpansionTileTextColor, // Custom icon color
          ),
        ],
      ),
    );
  }

}


