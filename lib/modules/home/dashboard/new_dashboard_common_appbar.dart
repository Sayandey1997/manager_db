import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class NewdashboardCommonAppbar extends StatefulWidget implements PreferredSizeWidget {
  final String path;
  final TextStyle style;
  final Color text_color;
  final double appbar_height;



  const NewdashboardCommonAppbar({super.key, required this.path, required this.style, required this.text_color, required this.appbar_height});

  @override
  State<NewdashboardCommonAppbar> createState() => _NewdashboardCommonAppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewdashboardCommonAppbarState extends State<NewdashboardCommonAppbar> {
  ScrollController appBarController1= ScrollController();

  @override
  void initState() {


    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.black20,
        border: Border(
          bottom: BorderSide(
            color: ColorConstants.black19,
            width: 1.0,
          ),
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: ScrollConfiguration(
              behavior: MyCustomScrollBehavior(),
              child: SingleChildScrollView(
                controller: appBarController1,
                scrollDirection: Axis.horizontal,
                child: RContainer(
                  height: widget.appbar_height,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left:15.0, right: 15.0),
                        child: RText(text: widget.path, style: widget.style, color: widget.text_color),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}


