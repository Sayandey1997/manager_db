import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class StructureColumnDeletePopup extends StatefulWidget {
  final void Function()? onCancelTap;
  final void Function()? onDeleteTap;
  final String? title;
  final String? message;

  const StructureColumnDeletePopup({super.key,this.onCancelTap,this.onDeleteTap, this.title="Drop table record?", this.message="Are you sure you want to drop table record?"});

  @override
  State<StructureColumnDeletePopup> createState() => _SelectCustomDeleteDialogWidgetState();
}

class _SelectCustomDeleteDialogWidgetState extends State<StructureColumnDeletePopup> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: contentBox(context),
    );
  }

  Widget contentBox(BuildContext context) {
    return RContainer(
        height: 240,
        width: 400,
        bgColor: AppThemes.color2,
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                RSVGIcon(
                  imageName: context.read<ThemeBloc>().state.themeData==AppThemes.lightTheme? "light_delete_icon" : "delete_icon",
                  imagePath: "svg",
                  height: 48.0,
                  width: 48.0,
                ),
                const SizedBox(
                  height: 20,
                ),
                RText(text: '${widget.title}', style: TextStyleTypography.typoMediumStyle18.copyWith(fontWeight: FontWeight.w600), color:AppThemes.color9,),
                const SizedBox(
                  height: 8,
                ),
                RText(text: '${widget.message}', style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w400), color:AppThemes.color8,),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: HoverBuilder(
                          builder: (isHovered) {
                            return RContainerButton(
                              innerPadding: EdgeInsets.only(left: 10,right: 10),
                              text: "Cancel",
                              height: 44,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: ColorConstants.transparent,
                                border: Border.all(
                                  color: isHovered? AppThemes.color9 : AppThemes.color8, // Border color
                                  width: 1, // Border width
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              borderRadius: 4.0,
                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                fontWeight: FontWeight.w400,
                                color: isHovered? AppThemes.color9:AppThemes.color8,
                              ),
                              onPressed: () {
                                widget.onCancelTap!();
                              },
                            );
                          }
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Expanded(
                      child: BlocBuilder<HomeBloc, HomeState>(
                        buildWhen: (previous, current) =>
                        previous.isStructureLoadingMap != current.isStructureLoadingMap ||
                            previous.structureListMap != current.structureListMap,
                        builder: (context, state) {
                          final isLoading = state.isStructureLoadingMap[Constants.tableId] ?? false;
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RContainerButton(
                                  isLoading: isLoading,
                                  loadingWidget: const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(AppThemes.notificationCountColor),
                                    ),
                                  ),
                                  innerPadding: EdgeInsets.only(left: 10,right: 10),
                                  text: "Confirm",
                                  height: 44,
                                  width: 171,
                                  decoration: BoxDecoration(
                                    color: isHovered? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                    border: Border.all(
                                      color: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent, // Border color
                                      width: 1, // Border width
                                    ),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  borderRadius: 4.0,
                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.notificationCountColor,
                                  ),
                                  onPressed: isLoading ? null : widget.onDeleteTap,
                                );
                              }
                          );
                        },
                      ),
                    ),

                  ],
                )
              ],
            ),
          ),
        ));
  }
}
