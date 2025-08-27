import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:kuick_diagram/r_widget/r_common_dialog.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_dropdown.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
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
        height: MediaQuery.of(context).size.height * 0.8,
        width: 396,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              color: AppThemes.color1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14.4, vertical:1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        HoverBuilder(
                          builder: (onHover) {
                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                RDropdown<String>(
                                  dropdownMargin: const EdgeInsets.only(top: 5),
                                  itemHoverColor: AppThemes.color7,
                                  menuItemColor: AppThemes.color5,
                                  itemBorderColor: Colors.transparent /*AppThemes.color4*/,
                                  marginTop: 5,
                                  dropdownPadding: EdgeInsets.only(top: 5, bottom: 5),
                                  borderType: DropDownBroder.Default,
                                  isDashboard: true,
                                  showCheckIcon: false,
                                  height: 41,
                                  width: 90,
                                  bgColor: onHover? AppThemes.color5: Colors.transparent,
                                  cornerRadius: 4,
                                  iconWidth: 17,
                                  padding: const EdgeInsets.only(left: 14.0),
                                  margin: 0.0,
                                  hintPadding: const EdgeInsets.only(left: 14.0),
                                  alignment: Alignment.centerLeft,
                                  expandIcon:
                                  RSVGIcon(
                                    imageName: "direction_up",
                                    imagePath: "svg",
                                    width: 20,
                                    height: 20,
                                    color: AppThemes.color8,
                                  ),
                                  icon: RSVGIcon(
                                    imageName: "down_arrow",
                                    imagePath: "svg",
                                    width: 20,
                                    height: 20,
                                    color: AppThemes.color8,
                                  ),
                                  borderColor: Colors.transparent /*AppThemes.color5,*/,
                                  activeColor: AppThemes.color4,
                                  isSelectedEnable: true,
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
                                  items: filterList,
                                  style: AppThemes.frontStyle12(color: AppThemes.color8),
                                  hintStyle: AppThemes.frontStyle12(color: AppThemes.color8),
                                  itemTextStyle: AppThemes.frontStyle12(color: AppThemes.color9),
                                  defaultTextColor: AppThemes.color9,
                                  hint: selectedValue,
                                  selectedValue: selectedValue,
                                ),
                              ],
                            );
                          }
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

                    return (filteredNotifications.isNotEmpty)?
                    ListView.builder(
                      itemCount: filteredNotifications.length,
                      itemBuilder: (context, index) {
                        final notif = filteredNotifications[index];
                        return NotificationItem(
                          index: index,
                          title: notif.title,
                          subtitle: filteredNotifications[index].message,
                          time: notif.readAt ?? '',
                          isRead: notif.isRead,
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
  final int index;

  const NotificationItem({
    super.key,
    required this.title,
    this.subtitle,
    required this.time,
    this.imgUrl = "https://images.pexels.com/photos/64221/flower-sunflower-karnataka-india-64221.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2",
    this.actions,
    /*this.isRead = true,*/
    required this.isRead,
    required this.index,

  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        HoverBuilder(builder: (isHovered) {
          return Container(
            decoration: BoxDecoration(

              border: index == 0
                  ? null
                  : Border(
                top: BorderSide(
                  color: AppThemes.color4,
                  width: 0.90,
                ),
              ),

              color: !isRead
                  ? (isHovered ? AppThemes.color5 : AppThemes.color1)
                  : (isHovered ? AppThemes.color6 : AppThemes.color2),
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
                      Stack(
                        clipBehavior: Clip.none,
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
                        ),]
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    spacing: 2,
                    children: [
                      // Row(
                      //   children: [
                      //     SizedBox(width: 291,child: Text(title),),
                      //   ],
                      // ),
                      SizedBox(
                        width: 300.60,
                        child:
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: subtitle,
                                style: TextStyle(
                                  color: AppThemes.getIconColor(),
                                  fontSize: 12.60,
                                  fontWeight: FontWeight.w600,
                                  height: 1.43,
                                ),
                              ),
                             /* TextSpan(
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
                              ),*/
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
                          if (!isRead)
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Row(
                                children: [
                                  HoverBuilder(
                                    builder: (isHover) {
                                      return CommonButton(
                                      onTap: () {},
                                        text: "Approve",
                                        width: 73.8,
                                        height: 25.2,
                                        color: isHover ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                                        textColor: AppThemes.fixColor1,
                                      );
                                    }
                                  ),
                                  SizedBox(width: 14.4),
                                  HoverBuilder(
                                    builder: (isHover) {
                                      return CommonButton(
                                        onTap: () {},
                                        text: "Decline",
                                        width: 73.8,
                                        height: 25.2,
                                        color: Colors.transparent,
                                        textColor: isHover ? AppThemes.color9 : AppThemes.color8,
                                        borderColor: isHover ? AppThemes.color9 : AppThemes.color8,
                                        buttonType: ButtonType.outline,
                                      );
                                    }
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),

                      if (time.isNotEmpty)
                          Text(time,
                              style: TextStyle(
                                color: AppThemes.getShadowColor(),
                              )),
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
        
