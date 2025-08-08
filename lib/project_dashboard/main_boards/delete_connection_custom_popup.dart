import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_bloc.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_state.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../../../common/helper/navigation_helper.dart';


class DeleteConnectionCustomPopup extends StatefulWidget {
  final void Function()? onCancelTap;
  final void Function()? onDeleteTap;
  final int itemId;
  final int index;

  const DeleteConnectionCustomPopup({super.key,this.onCancelTap,this.onDeleteTap, required this.itemId, required this.index});

  @override
  State<DeleteConnectionCustomPopup> createState() => _DeleteConnectionCustomPopupWidgetState();
}

class _DeleteConnectionCustomPopupWidgetState extends State<DeleteConnectionCustomPopup> {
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
                Center(
                  child: RSVGIcon(
                    imageName: context.read<ThemeBloc>().state.themeData==AppThemes.lightTheme? "light_delete_icon" : "delete_icon",
                    imagePath: "svg",
                    height: 48.0,
                    width: 48.0,
                    removeImageColor: true,
                    //color: AppThemes.color8,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                RText(text: 'Delete Connection?', style: TextStyleTypography.typoMediumStyle18, color: AppThemes.color9),
                const SizedBox(
                  height: 8,
                ),
                RText(text: 'Do you want to delete the selected Connection?', style: AppThemes.frontStyle14(), color: AppThemes.color8),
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
                      child: BlocListener<ProjectBloc, ProjectState>(
                        listenWhen: (previous, current) => previous.connectionDeleteLoading != current.connectionDeleteLoading,
                        listener: (context, state) {
                          final isSuccess = state.connectionDeleteLoading ?? false;
                          print("isSuccess::${isSuccess}");
                          if (isSuccess==false) {
                            showToastMessage(ctx!, true, "Connection deleted successfully");
                            Navigator.pop(context);

                          }
                        },
                        child: BlocBuilder<ProjectBloc,ProjectState>(
                            buildWhen: (previous, current) => previous.connectionDeleteLoading != current.connectionDeleteLoading||
                                previous.connectionList != current.connectionList,
                            builder: (context,projectState) {
                              return HoverBuilder(
                                  builder: (isHovered) {
                                    return RContainerButton(
                                        isLoading: projectState.connectionDeleteLoading!,
                                        loadingWidget: const SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                          ),
                                        ),
                                        innerPadding: EdgeInsets.only(left: 10,right: 10),
                                        text: "Confirm",
                                        height: 44,
                                        width: double.infinity,
                                        bgColor:  isHovered ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                                        borderRadius: 4.0,
                                        isIconSvg: false,
                                        svgIconLeft: Padding(
                                          padding: const EdgeInsets.only(left:5.0),
                                          child: RSVGIcon(
                                            imageName: "contact_plus",
                                            imagePath: "svg",
                                            color: AppThemes.fixColor3,
                                            height: 15,
                                            width: 15,
                                          ),
                                        ),
                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: AppThemes.fixColor1,
                                        ),
                                        onPressed: () {
                                          if(widget.onDeleteTap!=null){
                                            widget.onDeleteTap!();
                                          }
                                        }
                                    );
                                  }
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
