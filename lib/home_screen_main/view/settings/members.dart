import 'package:flutter/material.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/members_widget.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';


class Members extends StatefulWidget {
final int? projectId;
final Project project;
final String appName;
const Members({super.key, this.projectId, required this.project, required this.appName});

  @override
  State<Members> createState() => _MembersState();
}

class _MembersState extends State<Members>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  int activeIndex = 0;
  double appbarSize = 75.0;
  // ValueNotifier<int> _selectedValue = ValueNotifier(1);

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MembersWidget(projectId: widget.projectId, appName: widget.appName, project: widget.project),
    );
  }
}

Widget commonButton(
    {context,
    void Function()? onTap,
    String? iconName,
    required String text,
    Color backgroundColor = ColorConstants.information0,
    Color? foregroundColor,
    required double height,
    required double width,
    Color borderColor = Colors.transparent,
    double borderWidth = 1,
    required bool hasBorder}) {
  return InkWell(
    onTap: onTap,
    child: RContainer(
      height: height,
      width: width,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
        border: hasBorder
            ? Border.all(
                color: borderColor,
                width: borderWidth,
              )
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (iconName != null) ...[
            RSVGIcon(
              imageName: iconName,
              imagePath: "svg",
              height: 15.0,
              width: 15.0,
              color: foregroundColor ?? Theme.of(context).colorScheme.onPrimary,
            ),
            const SizedBox(
              width: 5,
            ),
          ],
          CommonTemplateText(
            text: text,textType: TextType.subtitle,
            // style: AppThemes.frontStyle12().copyWith(
            //   fontWeight: FontWeight.w400,
            //   color: foregroundColor ?? Theme.of(context).colorScheme.onPrimary,
            // ),
          ),
        ],
      ),
    ),
  );
}
