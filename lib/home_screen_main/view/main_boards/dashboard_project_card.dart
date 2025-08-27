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
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/r_widget/r_button.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


late final ValueNotifier<bool> isOverlayVisible;

class DashboardProjectCard extends StatefulWidget {
  final Project project;
  final int index;
  final List<Project> projectList;
  final List<Function()>? onPopMenuTap;
  final List<Widget>? onPopMenu;
  final Function()? onTap;
  final void Function(String menuName, Project project)? onMenuTapped;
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
                            _buildPreviewImage(),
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

  Widget _buildPreviewImage() {
    final image = widget.project.defaultPagePreviewImage;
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
                  imagePath: "image",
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
            }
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
        // (widget.isTrash ?? false)
        //     ? SizedBox()
        //     : Positioned(
        //         left: 0,
        //         right: 0,
        //         bottom: -400,
        //         child: Center(
        //             child: ClipPath(
        //                 clipper: BottomArcClipper(),
        //                 child: Stack(alignment: Alignment.center, children: [
        //                   GestureDetector(
        //                     onTap: widget.onTap,
        //                     child: Container(
        //                       width: 800,
        //                       height: 800,
        //                       decoration: BoxDecoration(
        //                         shape: BoxShape.rectangle,
        //                         gradient: RadialGradient(
        //                           colors: [
        //                             AppThemes.appBlueColor.withValues(alpha: 0.50),
        //                             Colors.transparent,
        //                           ],
        //                           radius: .85,
        //                         ),
        //                       ),
        //                     ),
        //                   )
        //                 ])))),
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
                    text: 'Design',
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
    return RPopupMenuButton(
      position: PopupMenuPosition.under,
      backgroundColor: AppThemes.color5,
      tooltip: "",
      clipBehavior: Clip.none,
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

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RText(
                text: widget.project.cmsProjectName ?? "",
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
            _buildPlatformIcon("i-phone_new"),
            const SizedBox(width: 4),
            _buildPlatformIcon("android_new"),
            const SizedBox(width: 4),
            _buildPlatformIcon("windows_new"),
          ],
        )
      ],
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

  String _getModifiedDate(Project project) {
    try {
      if (!checkEmpty(project.modified)) {
        final date = DateTime.parse(project.modified!);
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

//
// ValueNotifier<bool> isOverlayVisible = ValueNotifier(false);
//
// class DashboardProjectCard extends StatefulWidget {
//   final Project project;
//   final int index;
//   final List<Project> projectList;
//   final List<Function()>? onPopMenuTap;
//   final List<Widget>? onPopMenu;
//   final Function()? onTap;
//   final void Function(String menuName, Project project)? onMenuTapped;
//   final double projectCardWidth;
//   final double projectCardHeight;
//   final double popupMenuXposition;
//   final bool? isTrash;
//
//   const DashboardProjectCard({
//     super.key,
//     required this.project,
//     required this.index,
//     required this.projectList,
//     this.onPopMenuTap,
//     this.onPopMenu,
//     this.onTap,
//     this.onMenuTapped,
//     required this.projectCardWidth,
//     required this.projectCardHeight,
//     required this.popupMenuXposition,
//     this.isTrash = false,
//   });
//
//   @override
//   State<DashboardProjectCard> createState() => _DashboardProjectCardState();
// }
//
// class _DashboardProjectCardState extends State<DashboardProjectCard> {
//   bool isShareMenuOpen = false;
//   bool isMoreMenuOpen = false;
//
//   @override
//   Widget build(BuildContext context) {
//     final backgroundColor = AppThemes.color3;
//     return BlocBuilder<ThemeBloc, ThemeState>(builder: (context, themeState) {
//       return HoverBuilder(
//         builder: (isHover) {
//           return RContainer(
//             decoration: isHover
//                 ? ShapeDecoration(
//                     color: backgroundColor,
//                     shape: RoundedRectangleBorder(
//                       side: BorderSide(
//                         color: AppThemes.appColor,
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   )
//                 : ShapeDecoration(
//                     color: backgroundColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       side: BorderSide(
//                         color: isMoreMenuOpen? AppThemes.appColor : AppThemes.color4,
//                         width: 1,
//                       ),
//                     ),
//                   ),
//             child: RContainer(
//               borderRadius: 8,
//               width: double.infinity,
//               height: double.infinity,
//               bgColor: AppThemes.color3,
//               padding: 12,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                   ),
//                   Expanded(
//                     child: Stack(
//                       children: [
//                         ValueListenableBuilder(
//                           valueListenable: isOverlayVisible,
//                           builder: (context, isOverlayVisible, child) {
//                             return HoverBuilder(
//                               builder: (isHover) {
//                                 return Stack(
//                                   children: [
//                                     RContainer(
//                                       bgColor: AppThemes.color4,
//                                       borderRadius: 4,
//                                       child: ClipRRect(
//                                         borderRadius: BorderRadius.circular(4),
//                                         child: Stack(
//                                           fit: StackFit.expand,
//                                           children: [
//                                             if (widget.index == 0) ...[
//                                               Container(
//                                                 padding: EdgeInsets.symmetric(horizontal: 29),
//                                                 child: Stack(
//                                                   alignment: Alignment.center,
//                                                   children: [
//                                                     if (!checkEmpty(widget.project.defaultPagePreviewImage))
//                                                       Positioned.fill(
//                                                         left: 5,
//                                                         right: 5,
//                                                         child: CachedNetworkImage(
//                                                           imageUrl: widget.project.defaultPagePreviewImage ?? "",
//                                                           fit: BoxFit.cover,
//                                                           alignment: Alignment.topCenter,
//                                                           placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
//                                                           errorWidget: (context, url, error) => const SizedBox(),
//                                                         ),
//                                                       ),
//                                                     if (checkEmpty(widget.project.defaultPagePreviewImage))
//                                                       Center(
//                                                         child: RSVGIcon(
//                                                           imageName: "bg_card2",
//                                                           imagePath: "image",
//                                                           height: 132,
//                                                           width: 179,
//                                                           imageType: ImageType.png,
//                                                           removeImageColor: true,
//                                                         ),
//                                                       ),
//                                                     Positioned(
//                                                       top: -1,
//                                                       left: 0,
//                                                       right: 0,
//                                                       child: Center(
//                                                         child: RSVGIcon(
//                                                           imageName: "mobile_top",
//                                                           imagePath: "svg",
//                                                           height: 14,
//                                                           width: 88,
//                                                           removeImageColor: true,
//                                                           boxFit: BoxFit.contain,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               )
//                                             ] else if (!checkEmpty(widget.project.defaultPagePreviewImage)) ...[
//                                               CachedNetworkImage(
//                                                 imageUrl: widget.project.defaultPagePreviewImage ?? "",
//                                                 fit: BoxFit.cover,
//                                                 alignment: Alignment.topCenter,
//                                                 placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
//                                                 errorWidget: (context, url, error) => const SizedBox(),
//                                               )
//                                             ] else ...[
//                                               Center(
//                                                 child: RSVGIcon(
//                                                   imageName: "bg_card2",
//                                                   imagePath: "image",
//                                                   height: 132,
//                                                   width: 179,
//                                                   imageType: ImageType.png,
//                                                   removeImageColor: true,
//                                                 ),
//                                               ),
//                                             ]
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                     (isHover || isShareMenuOpen || isMoreMenuOpen || isOverlayVisible)
//                                         ? Stack(
//                                             children: [
//                                               InkWell(
//                                                 onTap: widget.onTap,
//                                                 child: Container(
//                                                   decoration: BoxDecoration(
//                                                     color: AppThemes.canvasBg.withAlpha(127),
//                                                     borderRadius: BorderRadius.circular(4),
//                                                   ),
//                                                 ),
//                                               ),
//                                               Positioned(
//                                                 top: 12,
//                                                 right: 10,
//                                                 child: GestureDetector(
//                                                   onTap: () {
//                                                     print('object');
//                                                   },
//                                                   child: Row(
//                                                     children: [
//                                                       HoverBuilder(
//                                                         builder: (isHover) {
//                                                           return Container(
//                                                             height: 25,
//                                                             width: 25,
//                                                             decoration: BoxDecoration(
//                                                               shape: BoxShape.circle,
//                                                               color: isHover || isOverlayVisible ? AppThemes.fixColor5 : AppThemes.fixColor1,
//                                                             ),
//                                                             alignment: Alignment.center,
//                                                             child: InkWell(
//                                                               onTap: () {
//                                                                 setState(() {
//                                                                   isShareMenuOpen = !isShareMenuOpen;
//                                                                 });
//                                                               },
//                                                               child: RSVGIcon(
//                                                                 imageName: "share",
//                                                                 imagePath: "svg",
//                                                                 height: 8,
//                                                                 width: 8,
//                                                                 color: AppThemes.fixColor4,
//                                                               ),
//                                                             ),
//                                                           );
//                                                         },
//                                                       ),
//                                                       const SizedBox(width: 5),
//                                                       _buildPopupMenuButton(widget.popupMenuXposition),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             (widget.isTrash ?? false) ? SizedBox() : Positioned.directional(
//                                                 bottom: 16,
//                                                textDirection: Directionality.of(context),
//                                                 // left: 0,
//                                                 // right: 0,
//                                                 child: HoverBuilder(
//                                                   builder: (isHover) {
//                                                     return RButton(
//                                                       height: 48,
//                                                       width: 80,
//                                                       borderRadius: RButtonConstants.borderRadius4,
//                                                       bgColor: isHover ? AppThemes.blueHoverColor : AppThemes.appBlueColor,
//                                                       color: AppThemes.fixColor1,
//                                                       onPressed: widget.onTap,
//                                                       text: 'Design',
//                                                     );
//                                                   },
//                                                 ),
//                                               ),
//                                               (widget.isTrash ?? false) ? SizedBox() : Positioned(
//                                                 left: 0,
//                                                 right: 0,
//                                                 bottom: -400,
//                                                 child: Center(
//                                                   child: ClipPath(
//                                                     clipper: BottomArcClipper(),
//                                                     child: Stack(
//                                                       alignment: Alignment.center,
//                                                       children: [
//                                                         GestureDetector(
//                                                           onTap: widget.onTap,
//                                                           child: Container(
//                                                             width: 800,
//                                                             height: 800,
//                                                             decoration: BoxDecoration(
//                                                               shape: BoxShape.rectangle,
//                                                               gradient: RadialGradient(
//                                                                 colors: [
//                                                                   AppThemes.appBlueColor.withValues(alpha: 0.50),
//                                                                   Colors.transparent,
//                                                                 ],
//                                                                 radius: .85,
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           )
//                                         : const SizedBox(),
//                                   ],
//                                 );
//                               },
//                             );
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Expanded(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             SizedBox(
//                               child: RText(
//                                 text: widget.project.cmsProjectName ?? "",
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyleTypography.typoNormalStyle14.copyWith(
//                                   color: AppThemes.color9,
//                                   fontWeight: FontWeight.w400,
//                                 ),
//                               ),
//                             ),
//                             RText(
//                               maxLines: 1,
//                               alignment: Alignment.centerLeft,
//                               text: _getModifiedDate(widget.project),
//                               style: TextStyleTypography.typoNormalStyle10.copyWith(
//                                 color: AppThemes.color8,
//                                 fontWeight: FontWeight.w400,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Row(
//                         children: [
//                           HoverBuilder(builder: (isHover) {
//                             return Container(
//                               height: 24,
//                               width: 24,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: isHover ? AppThemes.color7 : AppThemes.color4,
//                               ),
//                               alignment: Alignment.center,
//                               child: RSVGIcon(
//                                 imageName: "i-phone_new",
//                                 imagePath: "svg",
//                                 height: 14,
//                                 width: 14,
//                                 color: AppThemes.color9,
//                               ),
//                             );
//                           }),
//                           SizedBox(width: 3.97),
//                           HoverBuilder(builder: (isHover) {
//                             return Container(
//                               height: 24,
//                               width: 24,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: isHover ? AppThemes.color7 : AppThemes.color4,
//                               ),
//                               alignment: Alignment.center,
//                               child: RSVGIcon(
//                                 imageName: "android_new",
//                                 imagePath: "svg",
//                                 height: 14,
//                                 width: 14,
//                                 color: AppThemes.color9,
//                               ),
//                             );
//                           }),
//                           SizedBox(width: 3.97),
//                           HoverBuilder(builder: (isHover) {
//                             return Container(
//                               height: 24,
//                               width: 24,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: isHover ? AppThemes.color7 : AppThemes.color4,
//                               ),
//                               alignment: Alignment.center,
//                               child: RSVGIcon(
//                                 imageName: "windows_new",
//                                 imagePath: "svg",
//                                 height: 14,
//                                 width: 14,
//                               ),
//                             );
//                           }),
//                         ],
//                       )
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       );
//     });
//   }
//
//   Widget _buildPopupMenuButton(double xPosition) {
//     return MouseRegion(
//       onHover: (_) {},
//       onExit: (_) {},
//       child: RPopupMenuButton(
//         position: PopupMenuPosition.under,
//         backgroundColor: AppThemes.color5,
//         tooltip: "",
//         clipBehavior: Clip.none,
//         offset: Offset(-xPosition, 0),
//         onMenuOpened: () {
//           setState(() {
//             isMoreMenuOpen = true;
//           });
//         },
//         onMenuCancelled: () {
//           setState(() {
//             isMoreMenuOpen = false;
//           });
//         },
//         onTap: List.generate((widget.onPopMenuTap ?? []).length, (index) {
//           return () {
//             widget.onPopMenuTap?[index].call();
//             isOverlayVisible.value = false;
//             setState(() {
//               isMoreMenuOpen = false;
//             });
//           };
//         }),
//         child: ValueListenableBuilder(
//           valueListenable: isOverlayVisible,
//           builder: (context, isOverlayVisible, child) {
//             return HoverBuilder(
//               builder: (isHover) {
//                 return Container(
//                   height: 25,
//                   width: 25,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: isHover || isOverlayVisible ? AppThemes.fixColor5 : AppThemes.fixColor1,
//                   ),
//                   alignment: Alignment.center,
//                   child: Padding(
//                     padding: const EdgeInsets.only(top: 2),
//                     child: RSVGIcon(
//                       imageName: "more_new",
//                       imagePath: "svg",
//                       height: 12,
//                       width: 12,
//                       color: AppThemes.fixColor4,
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//         children: [
//           for (int i = 0; i < (widget.onPopMenu ?? []).length; i++)
//             HoverMenuItem(
//               hoverColor: AppThemes.color6,
//               defaultColor: AppThemes.color5,
//               child: widget.onPopMenu![i],
//             ),
//         ],
//       ),
//     );
//   }
//
//   String _getModifiedDate(Project project) {
//     try {
//       if (!checkEmpty(project.modified)) {
//         DateTime date = DateTime.parse(project.modified!);
//         String formattedDate = DateFormat("MMM dd, yyyy, HH:mm").format(date);
//         return formattedDate;
//       } else {
//         return "";
//       }
//     } catch (e) {
//       return "";
//     }
//   }
// }
//
// class HoverMenuItem extends StatefulWidget {
//   final Widget child;
//   final Color hoverColor;
//   final Color defaultColor;
//
//   const HoverMenuItem({
//     required this.child,
//     this.hoverColor = const Color(0xFFE0E0E0),
//     this.defaultColor = Colors.transparent,
//     super.key,
//   });
//
//   @override
//   State<HoverMenuItem> createState() => _HoverMenuItemState();
// }
//
// class _HoverMenuItemState extends State<HoverMenuItem> {
//   bool _isHovered = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return MouseRegion(
//       onEnter: (_) => setState(() => _isHovered = true),
//       onExit: (_) => setState(() => _isHovered = false),
//       child: Container(
//         color: _isHovered ? widget.hoverColor : widget.defaultColor,
//         child: widget.child,
//       ),
//     );
//   }
// }
//
// class BottomArcClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.moveTo(0, size.height * 0.3);
//     path.quadraticBezierTo(
//       size.width / 2,
//       0,
//       size.width,
//       size.height * 0.3,
//     );
//     path.lineTo(size.width, size.height);
//     path.lineTo(0, size.height);
//     path.close();
//
//     return path;
//   }
//
//   @override
//   bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
// }
//
// class CustomPopupMenu extends StatefulWidget {
//   final List<Widget> items;
//   final List<Function()>? onItemTap;
//
//   const CustomPopupMenu({
//     super.key,
//     required this.items,
//     this.onItemTap,
//   });
//
//   @override
//   State<CustomPopupMenu> createState() => _CustomPopupMenuState();
// }
//
// class _CustomPopupMenuState extends State<CustomPopupMenu> {
//   bool _isOpen = false;
//
//   void _toggleMenu() {
//     isOverlayVisible.value = true;
//     setState(() {
//       _isOpen = !_isOpen;
//     });
//   }
//
//   void _closeMenu() {
//     isOverlayVisible.value = false;
//     setState(() {
//       _isOpen = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.end,
//       children: [
//         InkWell(
//           onTap: _toggleMenu,
//           child: Container(
//             height: 25,
//             width: 25,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppThemes.fixColor1,
//             ),
//             alignment: Alignment.center,
//             child: RSVGIcon(
//               imageName: "more_new",
//               imagePath: "svg",
//               height: 12,
//               width: 12,
//               color: AppThemes.fixColor4,
//             ),
//           ),
//         ),
//         if (_isOpen)
//           Container(
//             margin: const EdgeInsets.only(top: 4),
//             padding: const EdgeInsets.all(6),
//             decoration: BoxDecoration(
//               color: AppThemes.color5,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: List.generate(widget.items.length, (index) {
//                 return GestureDetector(
//                   onTap: () {
//                     widget.onItemTap?[index]();
//                     _closeMenu();
//                   },
//                   child: HoverMenuItem(
//                     hoverColor: AppThemes.color6,
//                     defaultColor: AppThemes.color5,
//                     child: widget.items[index],
//                   ),
//                 );
//               }),
//             ),
//           ),
//       ],
//     );
//   }
// }
