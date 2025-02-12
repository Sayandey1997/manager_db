
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/commonwidgetclass/NoDataFound.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/modules/create_tables.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/shared_prefernces_storedata.dart';

class TableListScreen extends HookConsumerWidget {
  const TableListScreen({
    Key? key,
    required this.dataBasename,
    required this.mydataview,
    required this.getDataList,
  }) : super(key: key);

  final List dataBasename;
  final int mydataview;
  final List getDataList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ResponsiveLayout(
      mobileBody: SafeArea(
        child: Scaffold(
          body: tableviewBody(ref,context),
          floatingActionButton:InkWell(
            onTap: (){
              ref.read(screenShow.state).state='Create Tables';
            },
            child: CircleAvatar(

                backgroundColor: blueGrey100,
                child: Icon(Icons.add)),
          ),
        ),
      ),
      tabletBody: SafeArea(
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                  onPressed: () async {
                    ref.read(mydatashow.state).state = -1;
                    ref.read(commonDatabaseName.state).state = "";
                  },
                  icon: Icon(Icons.arrow_back_ios)),
              title: Text("${dataBasename[mydataview]}"),

            ),
            body: tableviewBody(ref,context),
            floatingActionButton:InkWell(
              onTap: (){
                ref.read(screenShow.state).state='Create Tables';
              },
              child: CircleAvatar(

                  backgroundColor: blueGrey100,
                  child: Icon(Icons.add)),
            ),
          )),
      desktopBody: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
                onPressed: () async {
                  // final _userPreferenceService=UserPreferences();
                  // await _userPreferenceService.saveState(2);
                  ref.read(mydatashow.state).state = -1;
                  ref.read(commonDatabaseName.state).state = "";
                },
                icon: Icon(Icons.arrow_back_ios)),
            title: Text("${dataBasename[mydataview]}"),
          ),
          body: tableviewBody(ref,context),
          floatingActionButton:InkWell(
            onTap: (){
              ref.read(screenShow.state).state='Create Tables';
            },
            child: CircleAvatar(

                backgroundColor: blueGrey100,
                child: Icon(Icons.add)),
          ),
        ),
      ),

    );
  }

  tableviewBody(WidgetRef ref,BuildContext context) {
    return resetApp?RestartApp(): getDataList.isEmpty?NoDataFound(isActiveAddBtn: true): ScrollConfiguration(
      behavior:customScrollConfigBeh(context),
      child: ListView.builder(
        padding: EdgeInsets.all(12),
        controller: ScrollController(),
        itemCount: getDataList.length,
        itemBuilder: (context, index) => InkWell(
          splashColor: transparent,
          hoverColor: transparent,
          onTap: () async {
            ref.read(isButtonTap.state).state = true;
            ref.read(rowByTableDataServiceProvider).getDataRowByTableRes = null;
            ref.read(screenShow.state).state = getDataList[index];
            ref.read(isQueryEdit.state).state = false;
            ref.read(appbarTitle.state).state=getDataList[index];
            final _userPreferenceService = UserPreferences();
            await _userPreferenceService.saveState(3);
            await _userPreferenceService.saveStateTableName(getDataList[index]);
          },
          child: Container(
            // margin: EdgeInsets.only(left: 8, top: 8),
            color: index.isEven ? grey.withOpacity(0.3) : white,
            padding:
            const EdgeInsets.only(left: 15, right: 8, top: 15, bottom: 15),
            //padding: const EdgeInsets.only(left: 8,right: 8,top: 15),
            child: Text(
              "${getDataList[index]}",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
    );
  }
}