import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../../../common/helper/navigation_helper.dart';


class TrashCustomPopup extends StatefulWidget {
  final void Function()? onCancelTap;
  final void Function()? onDeleteTap;
  final int itemId;
  final int index;

  const TrashCustomPopup({super.key,this.onCancelTap,this.onDeleteTap, required this.itemId, required this.index});

  @override
  State<TrashCustomPopup> createState() => _SelectTrashCustomPopupWidgetState();
}

class _SelectTrashCustomPopupWidgetState extends State<TrashCustomPopup> {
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
            child: RColumn(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppThemes.color5, // Outer ash circle
                  ),

                  child: Center(
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppThemes.color4, // Inner black circle
                      ),

                      child: Center(
                        child: RSVGIcon(
                          imageName: "alert",
                          imagePath: "svg",
                          height: 20.0,
                          width: 20.0,
                          removeImageColor: true,
                          color: AppThemes.color8,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                RText(text: 'Move to Trash?', style: TextStyleTypography.typoMediumStyle18, color: AppThemes.color9),
                const SizedBox(
                  height: 8,
                ),
                RText(text: 'Do you want to move the selected project to trash?', style: AppThemes.frontStyle14(), color: AppThemes.color8),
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
                        child: HoverBuilder(
                          builder: (isHover) {
                            return RContainer(
                              height: 44,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: ShapeDecoration(
                                color: Colors.transparent,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),
                                  side: BorderSide(
                                    color: isHover ? AppThemes.color9 : AppThemes.color8,
                                    width: 1,
                                  ),
                                ),
                              ),
                              child: Align(
                                alignment: Alignment.center,
                                child: RText(
                                  text: 'Cancel',
                                  style: AppThemes.frontStyle14().copyWith(
                                    color: isHover? AppThemes.color9: AppThemes.color8,
                                  ),
                                ),
                              ),
                            );
                          }
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () async{
                          widget.onDeleteTap!();
                          // DeleteFromAllProjectEvent
                          // projectBloc.add(DeleteItemEvent(project.cmsProjectId!, index, "d"));
                          // final bloc = context.read<DashboardOperationsBloc>();
                          // String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
                          // bloc.add(DeleteFromAllProjectEvent(widget.itemId, widget.index, 'dp', workSpaceId.toInt ?? 0));
                          //   CustomNavigationHelper.router.pop();
                          // bloc.add(GetForAllProjectEvent(workSpaceId.toInt ?? 0));
                        },
                        child: HoverBuilder(
                          builder: (isHover) {
                            return RContainer(
                              height: 44,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isHover? AppThemes.blueHoverColor: AppThemes.fixColor3,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Align(
                                alignment: Alignment.center,
                                child: RText(
                                  text: 'Confirm',
                                  style: AppThemes.frontStyle14().copyWith(
                                    color: AppThemes.fixColor1
                                  ),
                                ),
                              ),
                            );
                          }
                        ),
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
