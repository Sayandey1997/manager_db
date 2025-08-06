/*
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/common_screen/share_project.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../../constants/constants.dart';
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
                                 */
/* onTap: () => canEdit
                                      ? onMyDesignTemplateClick(
                                          project, context)
                                      : null,*//*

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
*/

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:kuick_diagram/r_widget/r_button.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
ValueNotifier<bool> isOverlayVisible = ValueNotifier(false);

class DashboardProjectCard extends StatefulWidget {
  final ConnectionData project;
  final int index;
  final List<ConnectionData> projectList;
  final List<Function()>? onPopMenuTap;
  final List<Widget>? onPopMenu;
  final Function()? onTap;
  final void Function(String menuName, ConnectionData project)? onMenuTapped;
  final double projectCardWidth;
  final double projectCardHeight;
  final double popupMenuXposition;
  final bool? isTrash;

  const DashboardProjectCard({
    super.key,
    required this.project,
    required this.index,
    required this.projectList,
    this.onPopMenuTap,
    this.onPopMenu,
    this.onTap,
    this.onMenuTapped,
    required this.projectCardWidth,
    required this.projectCardHeight,
    required this.popupMenuXposition,
    this.isTrash = false,
  });

  @override
  State<DashboardProjectCard> createState() => _DashboardProjectCardState();
}

class _DashboardProjectCardState extends State<DashboardProjectCard> {
  bool isShareMenuOpen = false;
  bool isMoreMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = AppThemes.color3;
    return BlocBuilder<ThemeBloc, ThemeState>(builder: (context, themeState) {
      return HoverBuilder(
        builder: (isHover) {
          return RContainer(
            decoration: isHover
                ? ShapeDecoration(
              color: backgroundColor,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: AppThemes.appColor,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
            )
                : ShapeDecoration(
              color: backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: isMoreMenuOpen? AppThemes.appColor : AppThemes.color4,
                  width: 1,
                ),
              ),
            ),
            child: RContainer(
              borderRadius: 8,
              width: double.infinity,
              height: double.infinity,
              bgColor: AppThemes.color3,
              padding: 12,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        ValueListenableBuilder(
                          valueListenable: isOverlayVisible,
                          builder: (context, isOverlayVisible, child) {
                            return HoverBuilder(
                              builder: (isHover) {
                                return Stack(
                                  children: [
                                    RContainer(
                                      bgColor: AppThemes.color4,
                                      borderRadius: 4,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(4),
                                        child: Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            Center(
                                              child: RSVGIcon(
                                                imageName: "bg_card2",
                                                imagePath: "icons",
                                                height: 132,
                                                width: 179,
                                                imageType: ImageType.png,
                                               // removeImageColor: true,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    (isHover || isShareMenuOpen || isMoreMenuOpen || isOverlayVisible)
                                        ? Stack(
                                      children: [
                                        InkWell(
                                          onTap: widget.onTap,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: AppThemes.canvasBg.withAlpha(127),
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 12,
                                          right: 10,
                                          child: GestureDetector(
                                            onTap: () {
                                              print('object');
                                            },
                                            child: Row(
                                              children: [
                                                HoverBuilder(
                                                  builder: (isHover) {
                                                    return Container(
                                                      height: 25,
                                                      width: 25,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: isHover || isOverlayVisible ? AppThemes.fixColor5 : AppThemes.fixColor1,
                                                      ),
                                                      alignment: Alignment.center,
                                                      child: InkWell(
                                                        onTap: () {
                                                          setState(() {
                                                            isShareMenuOpen = !isShareMenuOpen;
                                                          });
                                                        },
                                                        child: RSVGIcon(
                                                          imageName: "share",
                                                          imagePath: "svg",
                                                          height: 8,
                                                          width: 8,
                                                          color: AppThemes.fixColor4,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                                const SizedBox(width: 5),
                                                _buildPopupMenuButton(widget.popupMenuXposition),
                                              ],
                                            ),
                                          ),
                                        ),
                                        (widget.isTrash ?? false) ? SizedBox() : Positioned(
                                          bottom: 16,
                                          left: 65,
                                          right: 0,
                                          child: Stack(
                                            alignment: Alignment.bottomCenter,
                                            children: [
                                              HoverBuilder(
                                                builder: (isHover) {
                                                  return RButton(
                                                    height: 48,
                                                    width: 80,
                                                    borderRadius: RButtonConstants.borderRadius4,
                                                    bgColor: isHover ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                                    color: AppThemes.fixColor1,
                                                    onPressed: widget.onTap,
                                                    text: 'Connection',
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                        (widget.isTrash ?? false) ? SizedBox() : Positioned(
                                          left: 0,
                                          right: 0,
                                          bottom: -400,
                                          child: Center(
                                            child: ClipPath(
                                              clipper: BottomArcClipper(),
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  GestureDetector(
                                                    onTap: widget.onTap,
                                                    child: Container(
                                                      width: 800,
                                                      height: 800,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.rectangle,
                                                        gradient: RadialGradient(
                                                          colors: [
                                                            AppThemes.appBlueColor.withValues(alpha: 0.50),
                                                            Colors.transparent,
                                                          ],
                                                          radius: .85,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                        : const SizedBox(),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              child: RText(
                                text: widget.project.user ?? "",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                  color: AppThemes.color9,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            RText(
                              maxLines: 1,
                              alignment: Alignment.centerLeft,
                              text: "Edited 2 days ago",
                              style: TextStyleTypography.typoNormalStyle10.copyWith(
                                color: AppThemes.color8,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          HoverBuilder(builder: (isHover) {
                            return Container(
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isHover ? AppThemes.color7 : AppThemes.color4,
                              ),
                              alignment: Alignment.center,
                              child: RSVGIcon(
                                imageName: "lock",
                                imagePath: "svg",
                                height: 14,
                                width: 14,
                                color: AppThemes.color9,
                              ),
                            );
                          }),
                          SizedBox(width: 3.97),
                          HoverBuilder(builder: (isHover) {
                            return Container(
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isHover ? AppThemes.color7 : AppThemes.color4,
                              ),
                              alignment: Alignment.center,
                              child: RSVGIcon(
                                imageName: "star1",
                                imagePath: "svg",
                                height: 14,
                                width: 14,
                                color: AppThemes.color9,
                              ),
                            );
                          }),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }

  Widget _buildPopupMenuButton(double xPosition) {
    return MouseRegion(
      onHover: (_) {},
      onExit: (_) {},
      child: RPopupMenuButton(
        position: PopupMenuPosition.under,
        backgroundColor: AppThemes.color5,
        tooltip: "",
        clipBehavior: Clip.none,
        offset: Offset(-xPosition, 0),
        onMenuOpened: () {
          setState(() {
            isMoreMenuOpen = true;
          });
        },
        onMenuCancelled: () {
          setState(() {
            isMoreMenuOpen = false;
          });
        },
        onTap: List.generate((widget.onPopMenuTap ?? []).length, (index) {
          return () {
            widget.onPopMenuTap?[index].call();
            isOverlayVisible.value = false;
            setState(() {
              isMoreMenuOpen = false;
            });
          };
        }),
        child: ValueListenableBuilder(
          valueListenable: isOverlayVisible,
          builder: (context, isOverlayVisible, child) {
            return HoverBuilder(
              builder: (isHover) {
                return Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isHover || isOverlayVisible ? AppThemes.fixColor5 : AppThemes.fixColor1,
                  ),
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: RSVGIcon(
                      imageName: "more_new",
                      imagePath: "svg",
                      height: 12,
                      width: 12,
                      color: AppThemes.fixColor4,
                    ),
                  ),
                );
              },
            );
          },
        ),
        children: [
          for (int i = 0; i < (widget.onPopMenu ?? []).length; i++)
            HoverMenuItem(
              hoverColor: AppThemes.color6,
              defaultColor: AppThemes.color5,
              child: widget.onPopMenu![i],
            ),
        ],
      ),
    );
  }

  String _getModifiedDate(ConnectionData project) {
    try {
      if (!checkEmpty(project.timezone)) {
        DateTime date = DateTime.parse(project.timezone!);
        String formattedDate = DateFormat("MMM dd, yyyy, HH:mm").format(date);
        return formattedDate;
      } else {
        return "";
      }
    } catch (e) {
      return "";
    }
  }
}

class HoverMenuItem extends StatefulWidget {
  final Widget child;
  final Color hoverColor;
  final Color defaultColor;

  const HoverMenuItem({
    required this.child,
    this.hoverColor = const Color(0xFFE0E0E0),
    this.defaultColor = Colors.transparent,
    super.key,
  });

  @override
  State<HoverMenuItem> createState() => _HoverMenuItemState();
}

class _HoverMenuItemState extends State<HoverMenuItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Container(
        color: _isHovered ? widget.hoverColor : widget.defaultColor,
        child: widget.child,
      ),
    );
  }
}

class BottomArcClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, size.height * 0.3);
    path.quadraticBezierTo(
      size.width / 2,
      0,
      size.width,
      size.height * 0.3,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class CustomPopupMenu extends StatefulWidget {
  final List<Widget> items;
  final List<Function()>? onItemTap;

  const CustomPopupMenu({
    super.key,
    required this.items,
    this.onItemTap,
  });

  @override
  State<CustomPopupMenu> createState() => _CustomPopupMenuState();
}

class _CustomPopupMenuState extends State<CustomPopupMenu> {
  bool _isOpen = false;

  void _toggleMenu() {
    isOverlayVisible.value = true;
    setState(() {
      _isOpen = !_isOpen;
    });
  }

  void _closeMenu() {
    isOverlayVisible.value = false;
    setState(() {
      _isOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        InkWell(
          onTap: _toggleMenu,
          child: Container(
            height: 25,
            width: 25,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppThemes.fixColor1,
            ),
            alignment: Alignment.center,
            child: RSVGIcon(
              imageName: "more_new",
              imagePath: "svg",
              height: 12,
              width: 12,
              color: AppThemes.fixColor4,
            ),
          ),
        ),
        if (_isOpen)
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppThemes.color5,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(widget.items.length, (index) {
                return GestureDetector(
                  onTap: () {
                    widget.onItemTap?[index]();
                    _closeMenu();
                  },
                  child: HoverMenuItem(
                    hoverColor: AppThemes.color6,
                    defaultColor: AppThemes.color5,
                    child: widget.items[index],
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }
}
