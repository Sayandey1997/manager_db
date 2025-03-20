import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/common_screen/share_project.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_row.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';
import 'svg_icon_container.dart';

class DashboardProjectCard extends StatelessWidget {
  final int index;
  final Widget popUpMenuButton;
  final Function()? onTap;
  final void Function(String menuName)? onMenuTapped;
  final bool canEdit;
  final double projectCardWidth;
  final double projectCardHeight;

  const DashboardProjectCard({
    super.key,
    required this.index,
    required this.popUpMenuButton,
    this.canEdit = true,
    this.onTap,
    this.onMenuTapped,
    required this.projectCardWidth,
    required this.projectCardHeight,
  });

  @override
  Widget build(BuildContext context) {
    final int rowItemCount = (MediaQuery.sizeOf(context).width - 260) < 550
        ? 1
        : (MediaQuery.sizeOf(context).width - 260) < 850
            ? 2
            : 3;

    final double cardWidth = rowItemCount == 3
        ? (MediaQuery.sizeOf(context).width - 260) / 3.58
        : rowItemCount == 2
            ? (MediaQuery.sizeOf(context).width - 260) / 2.3
            : (MediaQuery.sizeOf(context).width - 260) / 1.2;
    final double cardHeight = cardWidth / 1.1;
    return HoverBuilder(
      builder: (isHover) {
        return GestureDetector(
          onTap: onTap,
          child: RContainer(
            // height: cardHeight,
            // width: cardWidth,
            // height: MediaQuery.sizeOf(context).width / 4.8,
            // width: MediaQuery.sizeOf(context).width / 4.33,
            borderRadius: 4.0,
            borderWidth: 4.0,
            decoration: isHover
                ? ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(
                        color: ColorConstants.blue,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    // shadows: const [
                    //   BoxShadow(
                    //     color: Color(0x14101828),
                    //     blurRadius: 24,
                    //     offset: Offset(0, 20),
                    //     spreadRadius: -4,
                    //   )
                    // ],
                  )
                : ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                      side: BorderSide(
                        color: AppThemes.getCardColor(),
                        width: 2.0,
                      ),
                    ),
                  ),
            child: RContainer(
              decoration: isHover
                  ? ShapeDecoration(
                      color: AppThemes.getBackgroundColor(),
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                          color: ColorConstants.white,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      // shadows: const [
                      //   BoxShadow(
                      //     color: Color(0x14101828),
                      //     blurRadius: 24,
                      //     offset: Offset(0, 20),
                      //     spreadRadius: -4,
                      //   )
                      // ],
                    )
                  : ShapeDecoration(
                      color: AppThemes.getBackgroundColor(),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                        side: BorderSide(
                          color: AppThemes.getDividerColor(),
                          width: 1,
                        ),
                      ),
                    ),
              child: Stack(
                children: [
                  
                  RContainer(
                    // marginLeft: (cardWidth) / (20),
                    // marginRight: (cardWidth) / (20),
                    width: double.infinity,
                    height: double.infinity,
                    paddingLeft: 20,
                    paddingRight: 20,
                    paddingTop: 10,
                    paddingBottom: 5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // SizedBox(
                        //   height: (cardHeight) / (100),
                        // ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return ShareProjectPopup(
                                      onTap: (value) {

                                      },
                                    );
                                  },
                                );
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: 2.0),
                                    child: RSVGIcon(
                                      width: (cardWidth) / (30) < 7
                                          ? 7
                                          : (cardWidth) / (30),
                                      imageName: "share",
                                      imagePath: "svg",
                                      color: AppThemes.getShadowColor(),
                                    ),
                                  ),
                                  RText(
                                    color: AppThemes.getShadowColor(),
                                    alignment: Alignment.centerLeft,
                                    text: " Share",
                                    fontSize: (cardWidth) / (30) < 7
                                        ? 7
                                        : (cardWidth) / (30),
                                    style: TextStyleTypography.typoNormalStyle12,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: (cardWidth) / (55),
                        ),
                        Expanded(
                          flex: 11,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: GestureDetector(
                                 /* onTap: () => canEdit
                                      ? onMyDesignTemplateClick(
                                          project, context)
                                      : null,*/
                                  child: RContainer(
                                    bgColor: AppThemes.getCardColor(),
                                    borderRadius: 4,
                                    // height: (cardWidth) / 1.6,
                                    // width: (cardWidth) / 1.12,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: CachedNetworkImage(
                                        imageUrl: "",
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: double.infinity,
                                        alignment: Alignment.topCenter,
                                        placeholder: (context, url) =>
                                            const Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            Container(),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: (cardWidth) / (42),
                        ),
                        Expanded(
                          flex: 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 5,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: (cardWidth) / 2,
                                      child: RText(
                                        text: "Project Name" ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyleTypography
                                            .typoNormalStyle16
                                            .copyWith(
                                          color: AppThemes.getIconColor(),
                                          // fontSize: 15,
                                          fontSize: (cardWidth) / (27) < 7
                                              ? 7
                                              : (cardWidth) / (27),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    RText(
                                      alignment: Alignment.centerLeft,
                                      text: "Edited 2 days ago",
                                      style: TextStyleTypography
                                          .typoNormalStyle12
                                          .copyWith(
                                        color: AppThemes.getShadowColor(),
                                        // fontSize: 12,
                                        fontSize: (cardWidth) / (30) < 7
                                            ? 7
                                            : (cardWidth) / (30),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Spacer(),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SvgIconContainer(
                                        imageName: "lock",
                                        imagePath: "svg",
                                         height: 11,
                                         width: 11,
                                      ),
                                      SizedBox(width: 5,),
                                      SvgIconContainer(
                                        imageName: "star1",
                                        imagePath: "svg",
                                         height: 11,
                                         width: 11,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // SizedBox(
                        //   height: (cardHeight) / (100),
                        // ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 13,
                    top: 7,
                    child: popUpMenuButton,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }


}

///Template Hover
class HoverBuilder extends StatefulWidget {
  const HoverBuilder({
    required this.builder,
    super.key,
  });

  final Widget Function(bool isHovered) builder;

  @override
  _HoverBuilderState createState() => _HoverBuilderState();
}

class _HoverBuilderState extends State<HoverBuilder> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: Constants.isPreviewPageOpen ? SystemMouseCursors.basic : SystemMouseCursors.click,
      onEnter: (PointerEnterEvent event) => _onHoverChanged(enabled: true),
      onExit: (PointerExitEvent event) => _onHoverChanged(enabled: false),
      child: widget.builder(_isHovered),
    );
  }

  void _onHoverChanged({required bool enabled}) {
    setState(() {
      _isHovered = enabled;
    });
  }
}

///End
