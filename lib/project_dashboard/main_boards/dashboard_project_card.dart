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


late final ValueNotifier<bool> isOverlayVisible;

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
  late ValueNotifier<bool> isOverlayVisible;
  @override
  void initState() {
    super.initState();
    isOverlayVisible = ValueNotifier(false);
  }

  @override
  void dispose() {
    isOverlayVisible.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = AppThemes.color3;
    return BlocBuilder<ThemeBloc, ThemeState>(builder: (context, themeState) {
      return HoverBuilder(
        builder: (isHover) {
          return RContainer(
            decoration: ShapeDecoration(
              color: backgroundColor,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: isMoreMenuOpen || isHover ? AppThemes.appColor : AppThemes.color4,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(8),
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
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween),
                  Expanded(
                    child: ValueListenableBuilder<bool>(
                      valueListenable: isOverlayVisible,
                      builder: (context, overlay, _) {
                        return Stack(
                          children: [
                            _buildPreviewImage(isHover),
                            if (isHover || isShareMenuOpen || isMoreMenuOpen || overlay) _buildOverlay(),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildFooter(),
                ],
              ),
            ),
          );
        },
      );
    });
  }

  Widget _buildPreviewImage(bool isHover) {
    final image = "";//widget.project.defaultPagePreviewImage;
    final hasImage = !checkEmpty(image);
    final isMobile = widget.index == 0;

    return RContainer(
      bgColor: AppThemes.color4,
      borderRadius: 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Stack(
          fit: StackFit.expand,
          alignment: Alignment.center,
          children: [
            if (hasImage) ...{
              CachedNetworkImage(
                imageUrl: image!,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                placeholder: (_, __) => const Center(child: CircularProgressIndicator()),
                errorWidget: (_, __, ___) => const SizedBox(),
              )
            } else ...{
              Center(
                child: RSVGIcon(
                  imageName: "bg_card2",
                  imagePath: "icons",
                  height: 132,
                  width: 179,
                  imageType: ImageType.png,
                  removeImageColor: true,
                ),
              )
            },
            if (isMobile) ...{
              Positioned(
                top: -1,
                left: 0,
                right: 0,
                child: Center(
                  child: RSVGIcon(
                    imageName: "mobile_top",
                    imagePath: "svg",
                    height: 14,
                    width: 88,
                    removeImageColor: true,
                    boxFit: BoxFit.contain,
                  ),
                ),
              ),
            },
            // ✅ Bottom Blue Gradient Overlay
            // ✅ Blue gradient background exactly like the screenshot
            isHover?Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: widget.projectCardHeight, // adjust based on your card height
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.bottomCenter,
                    radius: 1.7, // adjust for spread
                    colors: [
                      AppThemes.appBlueColor,                  // center bright blue
                      AppThemes.appBlueColor.withOpacity(0.1), // middle fade
                      Colors.transparent,                      // fade into nothing
                    ],
                    stops: [0.0, 0.4, 1.0], // controls the fade smoothness
                  ),
                ),
              )
            ):Container()

          ],
        ),
      ),
    );
  }

  Widget _buildOverlay() {
    return Stack(
      children: [
        InkWell(
          onTap: widget.onTap,
          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                color: AppThemes.canvasBg.withAlpha(127),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 10,
          child: Row(
            children: [
              InkWell(
                onTap: () => setState(() => isShareMenuOpen = !isShareMenuOpen),
                child: _buildHoverCircleIcon(
                  icon: "share",
                ),
              ),
              const SizedBox(width: 5),
              _buildPopupMenuButton(widget.popupMenuXposition),
            ],
          ),
        ),
        if (!(widget.isTrash ?? false))
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                HoverBuilder(
                  builder: (isHover) => RButton(
                    height: 48,
                    width: 80,
                    borderRadius: RButtonConstants.borderRadius4,
                    bgColor: isHover ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                    color: AppThemes.fixColor1,
                    onPressed: widget.onTap,
                    text: 'Connection',
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildHoverCircleIcon({required String icon}) {
    return HoverBuilder(
      builder: (isHover) => Container(
        height: 25,
        width: 25,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isHover ? AppThemes.fixColor5 : AppThemes.fixColor1,
        ),
        alignment: Alignment.center,
        child: RSVGIcon(
          imageName: icon,
          imagePath: "svg",
          height: 8,
          width: 8,
          color: AppThemes.fixColor4,
        ),
      ),
    );
  }

  Widget _buildPopupMenuButton(double xPosition) {
    return Builder(
        builder: (context) {
        return RPopupMenuButton(
          position: PopupMenuPosition.under,
          backgroundColor: AppThemes.color5,
          tooltip: "",
          clipBehavior: Clip.none,
          //offset: Offset(0, 0),
          offset: Offset(-xPosition, 0),
          onMenuOpened: () => setState(() => isMoreMenuOpen = true),
          onMenuCancelled: () => setState(() => isMoreMenuOpen = false),
          onTap: (widget.onPopMenuTap ?? []).asMap().entries.map((entry) {
            final index = entry.key;
            return () {
              entry.value();
              isOverlayVisible.value = false;
              setState(() => isMoreMenuOpen = false);
            };
          }).toList(),
          child: _buildHoverCircleIcon(icon: "more_new"),
          children: [
            for (final child in widget.onPopMenu ?? [])
              HoverBuilder(
                builder: (isHover) {
                  return Container(
                    color: isHover ? AppThemes.color6 : AppThemes.color5,
                    child: child,
                  );
                },
              )
          ],
        );
      }
    );
  }

  Widget _buildFooter() {
    return InkWell(
      onTap: widget.onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RText(
                  text: widget.project.connectionName ?? "",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                    color: AppThemes.color9,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                RText(
                  text: _getModifiedDate(widget.project),
                  maxLines: 1,
                  alignment: Alignment.centerLeft,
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
              _buildPlatformIcon("lock"),
              const SizedBox(width: 4),
              _buildPlatformIcon("star1"),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildPlatformIcon(String iconName) {
    return HoverBuilder(
      builder: (isHover) => Container(
        height: 24,
        width: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isHover ? AppThemes.color7 : AppThemes.color4,
        ),
        alignment: Alignment.center,
        child: RSVGIcon(
          imageName: iconName,
          imagePath: "svg",
          height: 14,
          width: 14,
          color: AppThemes.color9,
        ),
      ),
    );
  }

  String _getModifiedDate(ConnectionData project) {
    try {
      if (!checkEmpty(project.timezone)) {
        final date = DateTime.parse(project.timezone!);
        return DateFormat("MMM dd, yyyy, HH:mm").format(date);
      }
    } catch (_) {}
    return "";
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
