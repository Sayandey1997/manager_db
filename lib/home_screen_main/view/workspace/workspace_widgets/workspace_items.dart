import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/common_all/nameBatch.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

class WorkspaceItems extends StatefulWidget {
  final String name;
  final int index;
  final int projectCount;
  final String? workspaceLogo;

  const WorkspaceItems({
    super.key,
    this.name = '',
    this.index = 1,
    required this.projectCount,
    this.workspaceLogo,
  });

  @override
  State<WorkspaceItems> createState() => _WorkspaceItemsState();
}

class _WorkspaceItemsState extends State<WorkspaceItems> {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NameBatch(
          fullName: checkEmpty(widget.workspaceLogo)
              ? widget.name
              : widget.workspaceLogo!,
          height: 41,
          width: 42,
          isBoxShapeCircle: false,
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: RText(
                      marginRight: 5,
                      text: widget.name,
                      style: AppThemes.frontStyle14(),
                      fontWeight: FontWeight.w400,
                      color: AppThemes.getIconColor(),
                    ),
                  ),
                  if (widget.index == 0)
                    CircleAvatar(
                      backgroundColor: ColorConstants.success10,
                      radius: 8.5,
                      child: CircleAvatar(
                        backgroundColor: ColorConstants.success10,
                        radius: 5,
                        child: RSVGIcon(
                          imageName: 'checkmark_2',
                          imagePath: 'svg',
                          height: 12,
                          width: 12,
                          color: ColorConstants.white,
                        ),
                      ),
                    ),
                ],
              ),
              RText(
                marginRight: 5,
                text: 'Number Of Project: ${widget.projectCount}',
                style: AppThemes.frontStyle12(),
                fontWeight: FontWeight.w500,
                color: AppThemes.getTabTextColor(),
              ),
            ],
          ),
        ),
      ],
    );

  }
}
