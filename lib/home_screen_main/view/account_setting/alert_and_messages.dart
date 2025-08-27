import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/nameBatch.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/common_header.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';
import '../../shimmer/alerts_and_messages_shimmer.dart';
import 'bloc/notification_bloc.dart';
import 'model/notification_model.dart';

class AlertAndMessages extends StatefulWidget {
  const AlertAndMessages({super.key, this.onNewProjectTap});
  final void Function()? onNewProjectTap;

  @override
  State<AlertAndMessages> createState() => _AlertAndMessagesState();
}

class _AlertAndMessagesState extends State<AlertAndMessages> with TickerProviderStateMixin, WidgetsBindingObserver {
  int activeIndex = 0;
  TabController? tabController;
  Color activeColor = AppThemes.color9;
  Color inactiveColor = AppThemes.color8;
  bool markedAllRead = false;
  late List<bool> _isHovered;

  @override
  initState() {
    tabController = TabController(vsync: this, length: tabTitles.length);
    tabController?.addListener(() {
      _handleTabSelection(tabController);
    });
    _isHovered = List.generate(tabTitles.length, (_) => false);
    context.read<NotificationBloc>().add(GetNotificationEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: RColumn(
        bgColor: AppThemes.color2,
        paddingBottom: 15.0,
        paddingTop: 30,
        paddingLeft: (MediaQuery.sizeOf(context).width) / (50),
        paddingRight: (MediaQuery.sizeOf(context).width) / (50),
        alignment: Alignment.centerLeft,
        children: [
          CommonHeaderForAll(
            showButton: true,
            title: 'Alerts and Messages',
            subTitle:
            "Stay informed with important updates, notifications, and direct messages related to your account and activity.",
          ),
          BlocConsumer<NotificationBloc, NotificationState>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state is NotificationLoading) {
                return Center(
                  child:
                  SingleChildScrollView(
                      child: AlertsAndMessagesShimmer()
                  ),
                );
              } else if (state is GetNotificationState) {
                return
                  Expanded(
                  child: RColumn(
                    bgColor: Colors.transparent,
                    paddingBottom: 8.0,
                    paddingTop: 30,
                    alignment: Alignment.centerLeft,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          getTabHead(),
                        ],
                      ),
                      Expanded(child: getTabBody(state.data))
                    ],
                  ),
                );
              } else {
                return Center(
                  child: NoDataFounds(),
                );
              }
            },
          )
        ],
      ),
    );
  }

  List<MTab> tabTitles = [
    MTab(title: 'View All'),
    MTab(title: 'Mentions'),
    MTab(title: 'Archive'),
    MTab(title: 'Info', isMarked: true, markColor: Colors.blue),
    MTab(title: 'Warning', isMarked: true, markColor: Colors.orange),
    MTab(title: 'Critical', isMarked: true, markColor: Colors.red),
  ];
  Widget mTab(MTab tab, bool isActive) {
    return Visibility(
      visible: tab.isMarked,
      replacement: Text(
        tab.title,
        style: AppThemes.frontStyle14().copyWith(
          fontWeight: FontWeight.w500,
          color: isActive ? AppThemes.color9 : AppThemes.color8,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(radius: 3, backgroundColor: tab.isMarked ? tab.markColor : Colors.transparent),
          const SizedBox(
            width: 5,
          ),
          Text(
            tab.title,
            style: AppThemes.frontStyle14().copyWith(
              fontWeight: FontWeight.w500,
              color: isActive ? AppThemes.color9 : AppThemes.color8,
            ),
          ),
        ],
      ),
    );
  }

  Widget getTabHead() {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return Flexible(
          flex: 1,
          child: LayoutBuilder(builder: (context, constraints) {
            double maxWidth = constraints.maxWidth;
            double safeWidth = maxWidth > 968 ? 968 : maxWidth;
            return Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: safeWidth,
                child: RContainer(
                  marginBottom: 15,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppThemes.color7,
                        width: 2.0,
                      ),
                    ),
                  ),
                  child: RRow(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // marginBottom: 24.0,
                    children: [_customTabView(context)],
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _customTabView(BuildContext context) {
    return DefaultTabController(
      length: tabController!.length,
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return Row(
            children: List.generate(tabTitles.length, (index) {
              final isActive = activeIndex == index;
              final isHovered = _isHovered[index];

              return MouseRegion(
                onEnter: (_) => setState(() => _isHovered[index] = true),
                onExit: (_) => setState(() => _isHovered[index] = false),
                child: GestureDetector(
                  onTap: () {
                    tabController?.animateTo(index);
                    setState(() => activeIndex = index);
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: index == tabTitles.length - 1 ? 0 : 2, left: index == 0 ? 0 : 2),
                    child: Container(
                      height: 31,
                      width: 100,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isActive ? (isHovered ? AppThemes.color5 : AppThemes.color7) : (isHovered ? AppThemes.color7 : Colors.transparent),
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)),
                      ),
                      child: mTab(
                        tabTitles[index],
                        isActive,
                      ),
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }

  Widget getTabBody(List<NotificationModel> notification) {
    if (activeIndex == 0) {
      return _viewAllBody(notification);
    } else if (activeIndex == 1) {
      return _mentionsBody(notification);
    } else if (activeIndex == 2) {
      return _archiveBody(notification);
    } else if (activeIndex == 3) {
      return _infoBody(notification);
    } else if (activeIndex == 4) {
      return _warningBody(notification);
    } else if (activeIndex == 5) {
      return _criticalBody(notification);
    } else {
      return SizedBox();
    }
  }

  Widget _viewAllBody(List<NotificationModel> notification) {
    return
      notification.isEmpty? NoDataFounds():
      SingleChildScrollView(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: notification.length,
        separatorBuilder: (context, index) => Divider(
          thickness: 1,
          color: AppThemes.color7,
        ),
        itemBuilder: (context, index) {
          return
            notification.isEmpty ? NoDataFounds():
            RRow(crossAxisAlignment: CrossAxisAlignment.start, marginTop: 10, marginBottom: 10, children: [
            NameBatch(
                fullName: 'Lex Murphy',
                isBoxShapeCircle: true,
                height: 28, width: 28,
                fontStyle: AppThemes.frontStyle12()),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonTemplateText(
                  text: notification[index].message,
                  textType: TextType.title,
                ),
                CommonTemplateText(
                  text: notification[index].message,
                  textType: TextType.subtitle,
                  style: AppThemes.frontStyle12().copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppThemes.getColor8(context),
                  ),
                ),
              ],
            ),
          ]);
        },
      ),
    );
  }

  Widget _mentionsBody(List<NotificationModel> notifications) {
    // Filter notifications where the type is "info"
    final filteredNotifications = notifications.where((notification) => notification.type == "mentions").toList();

    return
      filteredNotifications.isEmpty? NoDataFounds():
      SingleChildScrollView(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filteredNotifications.length,
        separatorBuilder: (context, index) => Divider(
          thickness: 1,
          color: AppThemes.color7,
        ),
        itemBuilder: (context, index) {
          final notification = filteredNotifications[index];
          return RRow(
            crossAxisAlignment: CrossAxisAlignment.start,
            marginTop: 30,
            marginBottom: 30,
            children: [
              NameBatch(
                fullName: 'Lex Murphy',
                isBoxShapeCircle: true,
                height: 28, width: 28,
                fontStyle: AppThemes.frontStyle12(),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.title,
                  ),
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.subtitle,
                    style: AppThemes.frontStyle12().copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppThemes.getColor8(context),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _archiveBody(List<NotificationModel> notifications) {
    // Filter notifications where the type is "info"
    final filteredNotifications = notifications.where((notification) => notification.type == "archive").toList();

    return
      filteredNotifications.isEmpty?NoDataFounds():
      SingleChildScrollView(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filteredNotifications.length,
        separatorBuilder: (context, index) => Divider(
          thickness: 1,
          color: AppThemes.color7,
        ),
        itemBuilder: (context, index) {
          final notification = filteredNotifications[index];
          return RRow(
            crossAxisAlignment: CrossAxisAlignment.start,
            marginTop: 30,
            marginBottom: 30,
            children: [
              NameBatch(
                fullName: 'Lex Murphy',
                isBoxShapeCircle: true,
                height: 28, width: 28,
                fontStyle: AppThemes.frontStyle12(),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.title,
                  ),
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.subtitle,
                    style: AppThemes.frontStyle12().copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppThemes.getColor8(context),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _infoBody(List<NotificationModel> notifications) {
    // Filter notifications where the type is "info"
    final filteredNotifications = notifications.where((notification) => notification.type == "info").toList();

    return
      filteredNotifications.isEmpty? NoDataFounds():
      SingleChildScrollView(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filteredNotifications.length,
        separatorBuilder: (context, index) => Divider(
          thickness: 1,
          color: AppThemes.color7,
        ),
        itemBuilder: (context, index) {
          final notification = filteredNotifications[index];
          return RRow(
            crossAxisAlignment: CrossAxisAlignment.start,
            marginTop: 30,
            marginBottom: 30,
            children: [
              NameBatch(
                fullName: 'Lex Murphy',
                isBoxShapeCircle: true,
                height: 28, width: 28,
                fontStyle: AppThemes.frontStyle12(),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.title,
                  ),
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.subtitle,
                    style: AppThemes.frontStyle12().copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppThemes.getColor8(context),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _warningBody(List<NotificationModel> notifications) {
    // Filter notifications where the type is "info"
    final filteredNotifications = notifications.where((notification) => notification.type == "warning").toList();

    return
      filteredNotifications.isEmpty?NoDataFounds():
      SingleChildScrollView(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filteredNotifications.length,
        separatorBuilder: (context, index) => Divider(
          thickness: 1,
          color: AppThemes.color7,
        ),
        itemBuilder: (context, index) {
          final notification = filteredNotifications[index];
          return RRow(
            crossAxisAlignment: CrossAxisAlignment.start,
            marginTop: 30,
            marginBottom: 30,
            children: [
              NameBatch(
                fullName: 'Lex Murphy',
                isBoxShapeCircle: true,
                height: 28, width: 28,
                fontStyle: AppThemes.frontStyle12(),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.title,
                  ),
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.subtitle,
                    style: AppThemes.frontStyle12().copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppThemes.getColor8(context),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _criticalBody(List<NotificationModel> notifications) {
    // Filter notifications where the type is "info"
    final filteredNotifications = notifications.where((notification) => notification.type == "critical").toList();

    return
      filteredNotifications.isEmpty? NoDataFounds():
      SingleChildScrollView(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filteredNotifications.length,
        separatorBuilder: (context, index) => Divider(
          thickness: 1,
          color: AppThemes.color7,
        ),
        itemBuilder: (context, index) {
          final notification = filteredNotifications[index];
          return RRow(
            crossAxisAlignment: CrossAxisAlignment.start,
            marginTop: 30,
            marginBottom: 30,
            children: [
              NameBatch(
                fullName: 'Lex Murphy',
                isBoxShapeCircle: true,
                height: 28, width: 28,
                fontStyle: AppThemes.frontStyle12(),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.title,
                  ),
                  CommonTemplateText(
                    text: notification.message, // Display the filtered message
                    textType: TextType.subtitle,
                    style: AppThemes.frontStyle12().copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppThemes.getColor8(context),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  void _handleTabSelection(TabController? controller) {
    setState(() {
      activeIndex = controller?.index ?? 0;
    });
  }
}

class MTab {
  final String title;
  final Color? markColor;
  final bool isMarked;

  MTab({required this.title, this.markColor, this.isMarked = false});
}


/*

 /* Widget _viewAllBody() {
    return SingleChildScrollView(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 10,
        separatorBuilder: (context, index) => Divider(
          thickness: 1,
          color: AppThemes.color7,
        ),
        itemBuilder: (context, index) {
          return  RRow(
            crossAxisAlignment: CrossAxisAlignment.start,
            marginTop:30,
            marginBottom: 30,
            children: [
              NameBatch(fullName: 'Lex Murphy',isBoxShapeCircle: true),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTemplateText(
                    text: 'John commented on the task “Fix login bug”: “I think this is related to the auth token refresh.',textType: TextType.title,
                  ),
                  CommonTemplateText(
                    text: '12 min ago',textType: TextType.subtitle,
                    style: AppThemes.frontStyle12().copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppThemes.getColor8(context),
                    ),
                  ),

                  Visibility(
                    visible: index==3||index==7||index==11,
                    child: RRow(
                      marginTop: 16,
                      children: [
                        CommonTemplateButton(onPressed: (){},text: "Deny",buttonWidth: 80,),
                        SizedBox(width: 10,),
                        CommonTemplateButton(onPressed: (){},text: "Approve",buttonWidth: 80,buttonType: ButtonType.fillButton,),

                      ],
                    ),
                  ),
                ],
              ),
            ]);

        },
      ),
    );
  } */

*/