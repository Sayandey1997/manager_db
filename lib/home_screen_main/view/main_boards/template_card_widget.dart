import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/hover_builder.dart';
import 'package:website_builder/features/select_template/models/get_project_response.dart';
import 'package:website_builder/features/theme/data.dart';

Widget templateCardWidget(BuildContext context,
    {required Project project,
      required int index,
      required List<Project> projectList,
      required GetProjectBloc projectBloc,
      required Widget popUpMenuButton,
      void Function()? onTap}) {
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
  final double cardHeight = cardWidth / 0.947;

 
  return HoverBuilder(
    builder: (isHover) {
      return GestureDetector(
        onTap: onTap,
        child: RContainer(
          borderRadius: 4.0,
          borderWidth: 2.0,
          decoration: isHover
              ? ShapeDecoration(
            color: AppThemes.getBackgroundColor(),
            shape: RoundedRectangleBorder(
              side:  BorderSide(
                color: AppThemes.getDividerColor(),
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x14101828),
                blurRadius: 24,
                offset: Offset(0, 20),
                spreadRadius: -4,
              )
            ],
          )
              : ShapeDecoration(
            color: AppThemes.getBackgroundColor(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
              side:  BorderSide(
                color: AppThemes.getDividerColor(),
                width: 1.0,
              ),
            ),
          ),
          borderColor: AppThemes.getDividerColor(),
          child: Expanded(
            
            child: Align(
              alignment: Alignment.topLeft,
              child: RContainer(
                marginLeft: 15,
                marginRight: 15,
                marginTop: 15,
                marginBottom: 15,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RContainer(
                          height: 24,
                          paddingLeft: 4,
                          paddingRight: 4,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: ColorConstants.success9,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 2.0),
                                child: RSVGIcon(
                                  imageName: "check_outline",
                                  imagePath: "svg",
                                  color: ColorConstants.white,
                                  height:15,
                                ),
                              ),
                              RText(
                                alignment: Alignment.centerLeft,
                                text: "Completed",
                                style: AppThemes.frontStyle12(),
                                color: ColorConstants.white,
                              ),
                              
                            ],
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 10,),
                    // // project image
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipOval(
                          child: RContainer(
                            bgColor: AppThemes.getCardColor(),
                            child: CachedNetworkImage(
                              imageUrl:
                              "https://images.pexels.com/photos/64221/flower-sunflower-karnataka-india-64221.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2",
                              height: (cardWidth) / (4) < 5
                                  ? 5
                                  : (cardWidth) / (4),
                              width: (cardWidth) / (4) < 5
                                  ? 5
                                  : (cardWidth) / (4),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
          
                    const SizedBox(
                      height: 5,
                    ),
                    // project name
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RText(
                          text: project.cmsProjectName ?? "",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyleTypography.typoNormalStyle16
                              .copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                            // fontSize: 15,
                            fontSize: (cardWidth) / (27) < 7
                                ? 7
                                : (cardWidth) / (27),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // first subrow
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RText(
                          alignment: Alignment.centerLeft,
                          text:"Project Name",
                          style: AppThemes.frontStyle12()
                              .copyWith(color: AppThemes.getTabTextColor(),
                            fontWeight: FontWeight.w500,fontSize: (cardWidth) / (30) < 7
                                ? 7
                                : (cardWidth) / (30),),
                        ),
                        Spacer(),
                        RText(
                          alignment: Alignment.centerLeft,
                          text:"Project X",
                          style: AppThemes.frontStyle12()
                              .copyWith(color: AppThemes.getTabTextColor(),
                            fontWeight: FontWeight.w500,fontSize: (cardWidth) / (30) < 7
                                ? 7
                                : (cardWidth) / (30),),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // first devider
                    RContainer(
                      height: 1,
                      bgColor: AppThemes.getDividerColor(),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // 2nd subrow
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RText(
                          alignment: Alignment.centerLeft,
                          text:"Project Manager",
                          style: AppThemes.frontStyle12()
                              .copyWith(color: AppThemes.getTabTextColor(),
                            fontWeight: FontWeight.w500,fontSize: (cardWidth) / (30) < 7
                                ? 7
                                : (cardWidth) / (30),),
                        ),
                        Spacer(),
                        RText(
                          alignment: Alignment.centerLeft,
                          text:"John Doe",
                          style: AppThemes.frontStyle12()
                              .copyWith(color: AppThemes.getTabTextColor(),
                            fontWeight: FontWeight.w500,fontSize: (cardWidth) / (30) < 7
                                ? 7
                                : (cardWidth) / (30),),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // 2nd devider
                    RContainer(
                      height: 1,
                      bgColor: AppThemes.getDividerColor(),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // 3rd subrow
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RText(
                          alignment: Alignment.centerLeft,
                          text:"Start Date",
                          style: AppThemes.frontStyle12()
                              .copyWith(color: AppThemes.getTabTextColor(),
                            fontWeight: FontWeight.w500,fontSize: (cardWidth) / (30) < 7
                                ? 7
                                : (cardWidth) / (30),),
                        ),
                        Spacer(),
                        RText(
                          alignment: Alignment.centerLeft,
                          text:"01/06/2024",
                          style: AppThemes.frontStyle12()
                              .copyWith(color: AppThemes.getTabTextColor(),
                            fontWeight: FontWeight.w500,fontSize: (cardWidth) / (30) < 7
                                ? 7
                                : (cardWidth) / (30),),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    // edit button
                    RContainer(
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: ColorConstants.information0,
                      ),
                      child: RText(
                        alignment: Alignment.center,
                        text:"View/Edit",
                        style: AppThemes.frontStyle12()
                            .copyWith(
                          color: ColorConstants.white,
                          fontWeight: FontWeight.w400,fontSize: (cardWidth) / (30) < 7
                            ? 7
                            : (cardWidth) / (30),),
                      ),
                              
                    ),
                 
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

