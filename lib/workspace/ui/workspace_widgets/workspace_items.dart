import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';


class WorkspaceItems extends StatefulWidget {
  final String name;
  final int index;

  const WorkspaceItems({super.key, this.name = '', this.index = 1,});

  @override
  State<WorkspaceItems> createState() => _WorkspaceItemsState();
}

class _WorkspaceItemsState extends State<WorkspaceItems> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 41,
          width: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: ColorConstants.information0,
          ),
          child: Align(
            alignment: Alignment.center,
            child: Text(
              nameHeading(widget.name),
              style: TextStyle(
                color: ColorConstants.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
        SizedBox(
          width: 12,
        ),
        Text(
          widget.name,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppThemes.getIconColor(),
          ),
        ),
        SizedBox(
          width: 5,
        ),
        widget.index == 0 ? CircleAvatar(
          backgroundColor: ColorConstants.success10,
          radius: 8.5,
          child: CircleAvatar(
            backgroundColor: ColorConstants.success10,
            radius: 5,
            child: RSVGIcon(
              imageName: 'checkmark_2',
              imagePath: 'SVG',
              height: 12,
              width: 12,
              color: ColorConstants.white,
            ),
          ),
        ):SizedBox.shrink(),
        Spacer(),
        // GestureDetector(
        //   onTap: () {},
        //   child: RSVGIcon(
        //     imageName: 'settings',
        //     imagePath: 'SVG',
        //     height: 18,
        //     width: 18,
        //   ),
        // ),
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
