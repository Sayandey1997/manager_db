import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/nameBatch.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/r_widget/r_container.dart' show RContainer;
import 'package:kuick_diagram/r_widget/r_dropdown.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';


class UserItemCard extends StatefulWidget {
  final String fullName;
  final String email;
  final String nameInitials;
  final String selectedValue;
  final List<String> dropdownItems;
  final ValueChanged<String?> onDropdownChanged;
  final VoidCallback onDelete;

  const UserItemCard({
    Key? key,
    required this.fullName,
    required this.email,
    required this.nameInitials,
    required this.selectedValue,
    required this.dropdownItems,
    required this.onDropdownChanged,
    required this.onDelete,
  }) : super(key: key);

  @override
  State<UserItemCard> createState() => _UserItemCardState();
}

class _UserItemCardState extends State<UserItemCard> {
  bool _isHovered = false;
  bool _isDeleteHovered = false;

  @override
  Widget build(BuildContext context) {
    final Color baseColor = AppThemes.color5;
    final Color hoverColor = AppThemes.color7;

    return HoverBuilder(builder: (isHovered){
      return RContainer(
        height: 55,
        width: double.infinity,
        bgColor: isHovered ? hoverColor : baseColor,
        borderRadius: 5,
        child: RRow(
          paddingRight: 30,
          paddingLeft: 20,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 2,
              child: RRow(
                children: [
                  NameBatch(
                    fullName: widget.nameInitials,
                    height: 32,
                    width: 32,
                    isBoxShapeCircle: true,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonTemplateText(
                          text: widget.fullName,textType: TextType.title, style: AppThemes.frontStyle14().copyWith(fontWeight: FontWeight.w400, color: AppThemes.getColor9(context),),
                      ),
                      CommonTemplateText(
                          text: widget.email,textType: TextType.subtitle
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  RDropdown<String>(
                    itemHoverColor: AppThemes.color7,
                    menuItemColor: AppThemes.color5,
                    itemBorderColor: AppThemes.color4,
                    dropdownPadding: EdgeInsets.all(0.8),
                    itemBorderWidth: 2,
                    dropdownBorderRadius: 4,
                    activeColor: AppThemes.color4,
                    padding: EdgeInsets.all(0),
                    hintPadding: EdgeInsets.symmetric(vertical: 8),
                    marginRight: 10,
                    hasBorder: true,
                    //borderType: DropDownBroder.Outline,
                    borderColor: Colors.white,
                    themeColor: Colors.green,
                    isDashboard: true,
                    height: 32,
                    width: 95,
                    alignment: Alignment.topCenter,
                    selectedValue: widget.selectedValue,
                    items: widget.dropdownItems,
                    hint: widget.dropdownItems.first,
                    defaultTextColor: AppThemes.getIconColor(),
                    showCheckIcon: false,
                    cornerRadius: 4,
                    bgColor: AppThemes.color6,
                    itemTextStyle:TextStyleTypography.typoMediumStyle12.copyWith(
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: AppThemes.color9,
                    ),
                    style: TextStyleTypography.typoMediumStyle12.copyWith(
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: AppThemes.color9,
                    ),
                    expandIcon: RSVGIcon(
                    imageName: "direction_up",
                    imagePath: "svg",
                    width: 18,
                    height: 18,
                    color: AppThemes.getIconColor(),
                    ),
                    icon: RSVGIcon(
                    imageName: "down_arrow",
                    imagePath: "svg",
                    width: 18,
                    height: 18,
                    color: AppThemes.getIconColor(),
                    ),
                    itemAsString: (item) => item,
                    onChanged: widget.onDropdownChanged,
                  )
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: RRow(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  HoverBuilder(builder: (isDeleteHovered){
                    return InkWell(
                      onTap: widget.onDelete,
                      child: RSVGIcon(
                        color: isDeleteHovered ? AppThemes.redHoverColor : AppThemes.color9,
                        imageName: "remove_icon",
                        imagePath: "svg",
                        height: 24,
                        width: 24,
                      ),
                    );
                  })
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.grey[800]!;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}