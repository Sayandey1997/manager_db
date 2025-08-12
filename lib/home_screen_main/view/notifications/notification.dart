import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/commonwidget/no_data_found.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_dropdown.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import 'package:website_builder/features/theme/data.dart';

import '../account_setting/bloc/notification_bloc.dart';


class NotificationsPopup extends StatefulWidget {
  const NotificationsPopup({super.key});

  @override
  State<NotificationsPopup> createState() => _NotificationsPopupState();
}

class _NotificationsPopupState extends State<NotificationsPopup> {
  String showFilterNotification = 'viewAll';

  @override
  void initState() {
    super.initState();
    // Fetch notifications after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationBloc>().add(GetNotificationEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> filterList = [
      "View All",
      "Mentions",
      "Archive",
      "Info",
      "Warning",
      "Critical"
    ];
    String? selectedValue = showFilterNotification == 'viewAll'
        ? filterList[0]
        : filterList.firstWhere(
            (item) => item.toLowerCase() == showFilterNotification,
            orElse: () => filterList[0],
          );

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
      ),
      child: Container(
        color: AppThemes.color1,
        height: 718,
        width: 396,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              color: AppThemes.color1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Notifications',
                          style: TextStyleTypography.typoSemiBoldStyle12.copyWith(
                            color: AppThemes.color9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 10.0),
                        RDropdown(
                          hintStyle: AppThemes.frontStyle12(color: AppThemes.color8),
                          itemTextStyle: AppThemes.frontStyle12(color: AppThemes.color9),
                          defaultTextColor: AppThemes.color9,
                          borderColor: AppThemes.color5,
                          isSelectedEnable: true,
                          alignment: Alignment.centerLeft,
                          /*hintStyle: TextStyleTypography.typoSemiBoldStyle12.copyWith(
                            color: AppThemes.color8,
                            fontWeight: FontWeight.w500,
                          ),*/
                          marginTop: 5,
                          dropdownBorderRadius: 4,
                          isNotification: true,
                          itemHoverColor: AppThemes.color7,
                          activeColor: AppThemes.color4,
                          menuItemColor: AppThemes.color5,
                          itemBorderColor: AppThemes.color4,
                          bgColor: AppThemes.color3,
                         // height: Constants.widgetHeight,
                          itemBorderWidth: 1,
                          hasBorder: true,
                          dropdownPadding: const EdgeInsets.only(top: 3, bottom: 3, left: 1, right: 1),
                          isDashboard: true,
                          showCheckIcon: false,
                          cornerRadius: 4,
                          height: 44,
                          iconWidth: 23,
                          padding: const EdgeInsets.only(left: 8.0),
                          margin: 0.0,
                          hintPadding: const EdgeInsets.only(left: 8.0),
                         // dropdownMargin: const EdgeInsets.only(top: 15, bottom: 15),
                          width: 80,
                          itemHeight: 30,
                          hint: selectedValue,
                          style: TextStyleTypography.typoSemiBoldStyle12.copyWith(
                            color: AppThemes.color9,
                            fontWeight: FontWeight.w500,
                          ),
                          selectedValue: selectedValue,
                          items: filterList,
                          icon: Container(
                            margin: EdgeInsets.zero,
                            child: RSVGIcon(
                              imageName: "down_arrow",
                              imagePath: "svg",
                              width: 30,
                              height: 30,
                              color: AppThemes.color8,
                            ),
                          ),
                          expandIcon:
                          Container(
                            margin: EdgeInsets.zero,
                            child: RSVGIcon(
                              imageName: "direction_up",
                              imagePath: "svg",
                              width: 20,
                              height: 20,
                              color: AppThemes.color8,
                            ),
                          ),
                          itemAsString: (item) => item,
                          onChanged: (value) {
                            setState(() {
                              if (value == "Mentions") {
                                showFilterNotification = 'mentions';
                              } else if (value == "Archive") {
                                showFilterNotification = 'archive';
                              } else if (value == "Info") {
                                showFilterNotification = 'info';
                              } else if (value == "Warning") {
                                showFilterNotification = 'warning';
                              } else if (value == "Critical") {
                                showFilterNotification = 'critical';
                              } else {
                                showFilterNotification = 'viewAll';
                              }
                            });
                          },
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Mark all as read',
                          style: AppThemes.frontStyle12().copyWith(
                            color: AppThemes.color8,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 3),
                          child: RSVGIcon(
                            imageName: "check_outline",
                            imagePath: "svg",
                            color: AppThemes.color8,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: BlocConsumer<NotificationBloc, NotificationState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is NotificationLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is GetNotificationState) {
                    final filteredNotifications = (showFilterNotification == 'viewAll')
                        ? state.data
                        : state.data
                            .where((notification) => notification.type == showFilterNotification)
                            .toList();

                    return (filteredNotifications.isNotEmpty)? ListView.builder(
                      itemCount: filteredNotifications.length,
                      itemBuilder: (context, index) {
                        return NotificationItem(
                          title: filteredNotifications[index].title,
                          time: filteredNotifications[index].readAt ?? '',
                        );
                      },
                    ) : NoDataFounds();
                  } else {
                    return Center(
                      child: NoDataFounds(),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class NotificationItem extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String time;
  final String imgUrl;
  final List<Widget>? actions;
  final bool isRead;

  const NotificationItem({
    super.key,
    required this.title,
    this.subtitle,
    required this.time,
    this.imgUrl = "https://images.pexels.com/photos/64221/flower-sunflower-karnataka-india-64221.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2",
    this.actions,
    this.isRead = true,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        HoverBuilder(builder: (isHovered) {
          return Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppThemes.color7,
                  width: 0.90,
                ),
              ),
              color: !isRead
                  ? isHovered
                      ? AppThemes.color1
                      : AppThemes.color5
                  : isHovered
                      ? AppThemes.color6
                      : AppThemes.color2,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.4, vertical: 14.4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 14.4,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ClipOval(
                        child: RContainer(
                          bgColor: AppThemes.getCardColor(),
                          child: CachedNetworkImage(
                            imageUrl: imgUrl,
                            width: 28.0,
                            height: 28.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      // Row(
                      //   children: [
                      //     SizedBox(width: 291,child: Text(title),),
                      //   ],
                      // ),
                      SizedBox(
                        width: 300.60,
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Lex Murphy',
                                style: TextStyle(
                                  color: AppThemes.getIconColor(),
                                  fontSize: 12.60,
                                  fontWeight: FontWeight.w600,
                                  height: 1.43,
                                ),
                              ),
                              TextSpan(
                                text: ' requested access to ',
                                style: TextStyle(
                                  color: AppThemes.getIconColor(),
                                  fontSize: 12.60,
                                  fontWeight: FontWeight.w500,
                                  height: 1.43,
                                ),
                              ),
                              TextSpan(
                                text: 'UNIX directory tree hierarchy',
                                style: TextStyle(
                                  color: AppThemes.getIconColor(),
                                  fontSize: 12.60,
                                  fontWeight: FontWeight.w700,
                                  height: 1.43,
                                ),
                              ),
                              TextSpan(
                                text: '  ',
                                style: TextStyle(
                                  color: AppThemes.getIconColor(),
                                  fontSize: 12.60,
                                  fontWeight: FontWeight.w500,
                                  height: 1.43,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        child: actions != null
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: actions!,
                              )
                            : null,
                      ),
                      Row(
                        children: [
                          if (subtitle != null) Text(subtitle!),
                          SizedBox(height: 8.0),
                          Text(time,
                              style: TextStyle(
                                color: AppThemes.getShadowColor(),
                              )),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        !isRead
            ? Positioned(
                top: 7,
                left: 7,
                child: Container(
                  width: 7.20,
                  height: 7.20,
                  decoration: ShapeDecoration(
                    color: Color(0xFF90CDF4),
                    shape: OvalBorder(
                      side: BorderSide(width: 0.90, color: Color(0xFF4299E1)),
                    ),
                  ),
                ),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}

              
/* 
                  return ListView(
                    shrinkWrap: true,
                    children: [
                      NotificationItem(
                        isRead: false,
                        title: 'Lex Murphy requested access to UNIX directory tree hierarchy',
                        time: 'Today at 9:42 AM',
                        actions: [
                          CommonTemplateButton(
                            onPressed: () {},
                            text: "Approve",
                            buttonWidth: 80,
                            buttonType: ButtonType.fillButton,
                          ),
                          SizedBox(width: 14.4),
                          CommonTemplateButton(
                            onPressed: () {},
                            text: "Decline",
                            buttonWidth: 80,
                          ),
                        ],
                      ),

                      NotificationItem(
                        isRead: false,
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      NotificationItem(
                        title: 'Ray Arnold left 6 comments on Isla Nublar SOC2 compliance report',
                        time: 'Last Wednesday at 9:42 AM',
                      ),
                      // NotificationItem(
                      //   title: 'Denise Nedry replied to Anna Sizand',
                      //   subtitle:
                      //       '"Oh, I finished de-bugging the phones, but the system\'s compiling for eighteen minutes, or twent..."',
                      //   time: 'Last Wednesday at 9:42 AM',
                      // ),
                      // NotificationItem(
                      //   title:
                      //       'John Hammond attached a file to Isla Nublar SOC2 compliance report',
                      //   subtitle: 'EY_review.pdf 2mb',
                      //   time: 'Last Wednesday at 9:42 AM',
                      // ),
                      // NotificationItem(
                      //   title:
                      //       'Denise Nedry commented on Isla Nublar SOC2 compliance report',
                      //   subtitle:
                      //       '"Oh, I finished de-bugging the phones, but the system\'s compiling for eighteen minutes, or twent..."',
                      //   time: 'Last Wednesday at 9:42 AM',
                      // ),
                      // NotificationItem(
                      //   title: 'New Account created',
                      //   time: 'Last Wednesday at 9:42 AM',
                      // ),
                    ],
                  );
                 */
        
