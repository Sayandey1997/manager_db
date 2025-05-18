import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class StructureColumnDeletePopup extends StatefulWidget {
  final void Function()? onCancelTap;
  final void Function()? onDeleteTap;
  final String? title;
  final String? message;

  const StructureColumnDeletePopup({super.key,this.onCancelTap,this.onDeleteTap, this.title="Delete table record?", this.message="Are you sure you want to delete table record?"});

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
        bgColor: AppThemes.getCardColor(),
        borderRadius: 4,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                RSVGIcon(
                  imageName: "delete_icon",
                  imagePath: "svg",
                  height: 48.0,
                  width: 48.0,
                ),
                const SizedBox(
                  height: 20,
                ),
                RText(text: '${widget.title}', style: TextStyleTypography.typoMediumStyle18, color: Theme.of(context).colorScheme.onPrimary),
                const SizedBox(
                  height: 8,
                ),
                RText(text: '${widget.message}', style: TextStyleTypography.typoNormalStyle14, color: Color(0xff8e979f)),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          widget.onCancelTap!();
                        },
                        child: RContainer(
                          height: 44,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            color: Theme.of(context).colorScheme.onPrimary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: RText(
                              text: 'Cancel',
                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                color: AppThemes.getBackgroundColor(),
                              ),
                            ),
                          ),
                        ),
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
                          return InkWell(
                            onTap: isLoading ? null : widget.onDeleteTap,
                            child: RContainer(
                              height: 44,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: ColorConstants.information0,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                ),
                              )
                                  : RText(
                                text: 'Confirm',
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                  color: ColorConstants.white,
                                ),
                              ),
                            ),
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
