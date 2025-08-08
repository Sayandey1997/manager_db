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
  final ValueNotifier<bool> isShareMenuOpen = ValueNotifier(false);
  final ValueNotifier<bool> isMoreMenuOpen = ValueNotifier(false);

  @override
  void dispose() {
    isShareMenuOpen.dispose();
    isMoreMenuOpen.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = AppThemes.color3;
    return BlocBuilder<ThemeBloc, ThemeState>(builder: (context, themeState) {
      return HoverBuilder(
        builder: (isHover) {
          return RContainer(
            decoration: isHover ?
            ShapeDecoration(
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
                  color: isMoreMenuOpen.value
                      ? AppThemes.appColor
                      : AppThemes.color4,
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
                        ValueListenableBuilder<bool>(
                          valueListenable: isOverlayVisible,
                          builder: (context, overlayVisible, child) {
                            return HoverBuilder(
                              builder: (isHover) {
                                return ValueListenableBuilder<bool>(
                                  valueListenable: isShareMenuOpen,
                                  builder: (_, shareOpen, __) {
                                    return ValueListenableBuilder<bool>(
                                      valueListenable: isMoreMenuOpen,
                                      builder: (_, moreOpen, __) {
                                        return Stack(
                                          children: [
                                            RContainer(
                                              bgColor: AppThemes.color4,
                                              borderRadius: 4,
                                              child: ClipRRect(
                                                borderRadius:
                                                BorderRadius.circular(4),
                                                child: Stack(
                                                  fit: StackFit.expand,
                                                  children: [
                                                    Center(
                                                      child: RSVGIcon(
                                                        imageName: "bg_card2",
                                                        imagePath: "icons",
                                                        height: 132,
                                                        width: 179,
                                                        imageType:
                                                        ImageType.png,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            (isHover || shareOpen || moreOpen || overlayVisible) ?
                                            Stack(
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
                                                  child: Row(
                                                    children: [
                                                      HoverBuilder(
                                                        builder: (isHover) {
                                                          return Container(
                                                            height: 25,
                                                            width: 25,
                                                            decoration:
                                                            BoxDecoration(
                                                              shape: BoxShape.circle,
                                                              color: isHover || overlayVisible
                                                                  ? AppThemes.fixColor5
                                                                  : AppThemes.fixColor1,
                                                            ),
                                                            alignment: Alignment.center,
                                                            child: InkWell(
                                                              onTap: () {
                                                                isShareMenuOpen.value = !isShareMenuOpen.value;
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
                                                (widget.isTrash ?? false) ? const SizedBox() :
                                                Positioned(
                                                  bottom: 16,
                                                  left: 65,
                                                  right: 0,
                                                  child: HoverBuilder(builder: (isHover) {
                                                      return RButton(
                                                        height: 48,
                                                        width: 80,
                                                        borderRadius:
                                                        RButtonConstants.borderRadius4,
                                                        bgColor: isHover ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                                        color: AppThemes.fixColor1,
                                                        onPressed: widget.onTap,
                                                        text: 'Connection',
                                                      );
                                                    },
                                                  ),
                                                ),
                                                (widget.isTrash ?? false) ? const SizedBox() :
                                                Positioned(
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
                                text: widget.project.connectionName ?? "",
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
                                color: isHover
                                    ? AppThemes.color7
                                    : AppThemes.color4,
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
                          const SizedBox(width: 3.97),
                          HoverBuilder(builder: (isHover) {
                            return Container(
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isHover
                                    ? AppThemes.color7
                                    : AppThemes.color4,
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
    Offset _calculateOffset(BuildContext context) {
      final screenWidth = MediaQuery.of(context).size.width;
      const menuWidth = 200; // Adjust if your menu is wider

      // Check if popup will overflow right edge
      if ((xPosition + menuWidth) > screenWidth) {
        final shiftLeft = menuWidth - (screenWidth - xPosition);
        return Offset(-shiftLeft.clamp(0, menuWidth).toDouble(), 0);
      }
      return Offset(-xPosition, 0);
    }

    PopupMenuPosition _calculateMenuPosition(BuildContext context) {
      try {
        final renderBox = context.findRenderObject() as RenderBox;
        final positionY = renderBox.localToGlobal(Offset.zero).dy;
        final screenHeight = MediaQuery.of(context).size.height;

        // If not enough space below, open upward
        return (screenHeight - positionY < 200)
            ? PopupMenuPosition.over
            : PopupMenuPosition.under;
      } catch (e) {
        // Fallback
        return PopupMenuPosition.under;
      }
    }

    return MouseRegion(
      child: RPopupMenuButton(
        position: _calculateMenuPosition(context),
        backgroundColor: AppThemes.color5,
        tooltip: "",
        clipBehavior: Clip.none,
        offset: _calculateOffset(context),
        onMenuOpened: () => isMoreMenuOpen.value = true,
        onMenuCancelled: () => isMoreMenuOpen.value = false,
        onTap: List.generate((widget.onPopMenuTap ?? []).length, (index) {
          return () {
            widget.onPopMenuTap?[index].call();
            isOverlayVisible.value = false;
            isMoreMenuOpen.value = false;
          };
        }),
        child: ValueListenableBuilder(
          valueListenable: isOverlayVisible,
          builder: (context, overlayVisible, child) {
            return HoverBuilder(
              builder: (isHover) {
                return Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isHover || overlayVisible
                        ? AppThemes.fixColor5
                        : AppThemes.fixColor1,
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
              hoverColor: AppThemes.color7,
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
        String formattedDate =
        DateFormat("MMM dd, yyyy, HH:mm").format(date);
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
  final ValueNotifier<bool> isHovered = ValueNotifier(false);

  @override
  void dispose() {
    isHovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => isHovered.value = true,
      onExit: (_) => isHovered.value = false,
      child: ValueListenableBuilder<bool>(
        valueListenable: isHovered,
        builder: (context, hover, _) {
          return Container(
            color: hover ? widget.hoverColor : widget.defaultColor,
            child: widget.child,
          );
        },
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

