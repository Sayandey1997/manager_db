import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/nameBatch.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';


class WorkspaceHoverRow extends StatefulWidget {
  final String currentWorkspaceName;
  final bool? isBoxShapeCircle;

  const WorkspaceHoverRow({Key? key, required this.currentWorkspaceName,  this.isBoxShapeCircle}) : super(key: key);

  @override
  State<WorkspaceHoverRow> createState() => _WorkspaceHoverRowState();
}

class _WorkspaceHoverRowState extends State<WorkspaceHoverRow> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(builder: (isHovering){
      return Container(
        padding: EdgeInsets.all(3) ,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
            color:isHovering ?  AppThemes.color7 : Colors.transparent,
        ),
        child: Row(
          children: [
            NameBatch(
              fullName: widget.currentWorkspaceName,
              bgColor: isHovering
                  ? AppThemes.blueHoverColor // Lighter on hover
                  : AppThemes.appBlueColor,
              isBoxShapeCircle: widget.isBoxShapeCircle ?? false,
            ),
            // const SizedBox(width: 60),
            RSVGIcon(
              imageName: 'down_arrow',
              imagePath: 'svg',
              height: 24,
              width: 24,
              color: isHovering
                  ? AppThemes.color9
                  : AppThemes.getShadowColor(),
            ),
          ],
        ),
      );
    });
  }
}
