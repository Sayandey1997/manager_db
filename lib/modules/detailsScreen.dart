// ignore_for_file: unnecessary_statements
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sql_manager/common_all/commonwidget/common_Alertdilog.dart';
import 'package:sql_manager/common_all/commonwidget/common_text.dart';
import 'package:sql_manager/common_all/commonwidget/commonelevatedbutton.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/commonwidgetclass/NoDataFound.dart';
import 'package:sql_manager/common_all/custom_textfromfild.dart';
import 'package:sql_manager/common_all/flutter_tost.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/common_all/mydatepicker.dart';
import 'package:sql_manager/modules/datamodel/commonObjects.dart';
import 'package:sql_manager/modules/filterWidgetMob.dart';
import 'package:sql_manager/providers_all/common_functionality_providers.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/globals.dart';
import 'package:sql_manager/util/utility.dart';
import '../util/shared_prefernces_storedata.dart';

var tableChailDelete=[];
var shortLengthItems = [
  '10',
  '25',
  '30',
  '40',
  '50',
  '100',
];
String dropDownValue = shortLengthItems[0];

class DetailsScreen extends StatefulHookConsumerWidget {
 final String? pageName;
   final String? dbname;
  DetailsScreen({super.key, this.pageName, this.dbname});
  _DetailsScreenState createState() => _DetailsScreenState();
}

class _DetailsScreenState extends ConsumerState<DetailsScreen> {
  FToast fToast = FToast();
  var priKey;
  final ScrollController controller = ScrollController();
  final ScrollController controller2 = ScrollController();
  TextEditingController searchconr = TextEditingController();
  TextEditingController dataController = TextEditingController();
  bool isEdit = false;
  bool searchField = false;
  bool selectSaveQuery = false;
  int currentPage = 1;
  List headerList = [];
  List<bool> checkBool = [];
  List<Map> valueList = [];
  var isAllChecked = false;
  var myResponce;
  var sqlQueryResponce;
  Map? picDateRange;
  String? picRange;
  bool deleteActive = false;
  bool isButton = false;
  bool deleteAllActive = false;
  bool isInsertTap = false;
  bool isShowSaveQuery=false;
  bool isShowSaveBtn=false;
  TextEditingController saveNameCon = TextEditingController();
  DateTimeRange dateRange = DateTimeRange(
    start:
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
    end:
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
  );

  ///====== Page
  int totalCount = 0;
  int totalPage = 0;
  String? tableName = "";
  int _currentSortColumn = 0;
  bool _isAscending = true;
  String shortKey = '';
  String query = "Select * from";
  bool isCalled = false;
  String queryDropdownValue = 'Select Query';
  Map<String, dynamic> savedQueryMap = {};
  var deleteAlertList = [];
  FiltersData? filtersData;
  bool showDelete = false;
  @override
  Widget build(BuildContext context) {
    bool isButtonTaps = ref.read(isButtonTap.state).state;
    fToast.init(context);
    useEffect(() {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        beginFun() async {
          final _userPreferenceService = UserPreferences();
          String saveQuery = await _userPreferenceService.getStateQuery();
          var query = !isButtonTaps
              ? saveQuery
              : 'Select * from ${widget.pageName} LIMIT $dropDownValue OFFSET ${(0 * int.parse(dropDownValue))}';
          var queryFilter = "";
          ref.read(rowByTableDataServiceProvider).getDataRowByTable(
              tableName: widget.pageName,
              filter: {
                "take": dropDownValue,
                "skip": (0 * int.parse(dropDownValue))
              },
              dbNAme: widget.dbname,
              query: query,
              fquery: queryFilter);
          isCalled = true;
          // await ref.read(rowByTableDataServiceProvider).getDataRowByTable(tableName: widget.pageName, filter: {"take": dropdownvalue, "skip": (0 * int.parse(dropdownvalue))}, dbNAme: widget.dbname);

          var queryListData = await _userPreferenceService.getQueryList();
          if (!Utility.checkEmpty(queryListData)) {
            savedQueryMap['Select Query'] =
                await _userPreferenceService.saveStateQuery(query);
            var newSavedQueryMap = json.decode(queryListData);
            savedQueryMap.addAll(newSavedQueryMap);
            checkSaveQuery();
          }
        }
        beginFun();
      });
      return;
    }, []);
    var db = widget.dbname;
    myResponce = ref.watch(rowByTableDataServiceProvider).getDataRowByTableRes;
    if (!Utility.checkEmpty(myResponce) && Utility.checkEmpty(headerList))
      initializeTable(myResponce);
 /*   if(!Utility.checkEmpty(myResponce)&&!Utility.checkEmpty(myResponce['schema'])){
      var pRIFieldName= findPRIFieldName(myResponce);
      if(!Utility.checkEmpty(pRIFieldName)){
        deleteActive=false;
        deleteAllActive=false;
      }else{
        deleteActive=true;
        deleteAllActive=true;
      }
    }*/
    if (Utility.checkEmpty(myResponce)) {
      return LoadingScreen();
    } else {
      if (myResponce['status'] == 'Success') {
        checkSaveBtn(containsValue: myResponce['query']);
        var findLimit =
            myResponce['query'].toString().toLowerCase().contains('limit');
        if(myResponce['query'].toString().toLowerCase().contains('asc')||myResponce['query'].toString().toLowerCase().contains('desc')){}else{
          _currentSortColumn=0;
        }
        if (findLimit) {
          String limit = myResponce['query']
              .toString()
              .toLowerCase()
              .split('limit')[1]
              .trim()
              .split(' ')[0];
          int limits = int.parse(limit);
          if (limits <= 10) {
            dropDownValue = '10';
          } else if (limits <= 25) {
            dropDownValue = '25';
          } else if (limits <= 30) {
            dropDownValue = '30';
          } else if (limits <= 40) {
            dropDownValue = '40';
          } else if (limits <= 50) {
            dropDownValue = '50';
          } else {
            dropDownValue = '100';
          }
        }
      }
      
      if (!Utility.checkEmpty(myResponce) &&  !Utility.checkEmpty(myResponce['query'])) {
        if (isInsertTap == false) {
          if (selectSaveQuery == false) {
            dataController.text = myResponce['query'];
          }
        }
        query = myResponce['query'];
        // if(!Utility.checkEmpty(myResponce['tbName'])){
        //   ref.read(appbarTitle.state).state=myResponce['tbName'];
        // }
        final _userPreferenceService = UserPreferences();
        _userPreferenceService.saveState(3);
        if (!Utility.checkEmpty(query))
          _userPreferenceService.saveStateQuery(query);
        if (!Utility.checkEmpty(sqlQueryResponce) &&
            !Utility.checkEmpty(sqlQueryResponce['query']) &&
            sqlQueryResponce['status'] == 'Success') {
          if (sqlQueryResponce['query']
              .toString()
              .toLowerCase()
              .contains('show')) {
            deleteActive = true;
            deleteAllActive = true;
          } else if (sqlQueryResponce['query']
              .toString()
              .toLowerCase()
              .contains('select')) {
            deleteActive = false;
            deleteAllActive = false;}
         else {
            deleteActive = true;
            deleteAllActive = true;
          }
        }
      }
      // checkPRIKey
      deleteActive= checkPRIKey(myResponce,headerList,deleteActive);
      // checkPRIKey
      if(!Utility.checkEmpty(headerList)) {
        priKey= findPRIFieldName(myResponce);
        if (!Utility.checkEmpty(priKey)) {
           priKey=='-1'?priKey=null:priKey;
          print("%%%%%%%%%%%%%%%$priKey");
        } else {
          priKey=null;
          showCustomToast(fToast, false, 'Primary Id not found');
        }
      }
      isEdit = ref.watch(isQueryEdit.state).state;
      isInsertTap = false;
      if (pageRefresh && isCalled) {
        if (!Utility.checkEmpty(myResponce)) initializeTable(myResponce);
        pageRefresh = false;
        isCalled = false;
      }
      checkSaveQuery();
      return ResponsiveLayout(
        mobileBody: SafeArea(
          child: Scaffold(
            body: resetApp ? RestartApp() : detailsScreenBody(context, db),
          ),
        ),
        tabletBody: Scaffold(
          appBar: AppBar(
            title: Text(tableName ?? ""),
            leading: IconButton(
                onPressed: () async {
                  final _userPreferenceService = UserPreferences();
                  await _userPreferenceService.saveState(2);
                  ref.read(screenShow.state).state = "";
                },
                icon: Icon(Icons.arrow_back_ios)),
          ),
          body: resetApp ? RestartApp() : detailsScreenBody(context, db),
        ),
        desktopBody: Scaffold(
          appBar: AppBar(
            title: Text(tableName ?? ""),
            leading: IconButton(
                onPressed: () async {
                  final _userPreferenceService = UserPreferences();
                  await _userPreferenceService.saveState(2);
                  ref.read(screenShow.state).state = "";
                },
                icon: Icon(Icons.arrow_back_ios)),
          ),
          body: resetApp ? RestartApp() : detailsScreenBody(context, db),
        ),
      );
    }
  }

  Widget detailsScreenBody(BuildContext context, String? db) {

    return Container(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///Query container
          isEdit ? _queryTextField() : _queryResultContainer(context),
          ///Query button
          ResponsiveLayout.isMobile(context)?
          isEdit
                  ? Container(
                    padding: const EdgeInsets.only(top: 10,bottom: 10),
                    child: ScrollConfiguration(
                      behavior: customScrollConfigBeh(context),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                            children: [
                              if(isShowSaveQuery&& headerList.isEmpty) selectQuerySave(margin: EdgeInsets.only(right: 10)),
                              _goButton(margin: EdgeInsets.only(right: 10)),
                              _clearButton(margin: EdgeInsets.only(right: 10)),
                              _cancelButton(),

                            ],
                          ),
                      ),
                    ),
                  )
                  :headerList.isEmpty? Padding(
                    padding: const EdgeInsets.only(top: 10,bottom: 10),
                    child: Row(
                        children: [
                          !isShowSaveQuery?SizedBox():selectQuerySave(margin: EdgeInsets.only(right: 10)),
                          _insertButton()
                        ],
                      ),
                  ):SizedBox()


    ///web
              : isEdit
                  ? Container(
                padding: const EdgeInsets.only(top: 10,bottom: 10),
                child: Row(
                  children: [
                    isShowSaveQuery?selectQuerySave(margin: EdgeInsets.only(right: 10)):SizedBox(),
                    _goButton(margin: EdgeInsets.only(right: 10)),
                    _clearButton(margin: EdgeInsets.only(right: 10)),
                    _cancelButton(),
                  ],
                ),
              )
                  : Padding(
                padding:  EdgeInsets.only(top: 10,bottom: 10),
                child: Row(
                  children: [
                    isShowSaveQuery?selectQuerySave(margin: EdgeInsets.only(right: 10)):SizedBox(),
                    _insertButton()
                  ],
                ),
              ),

          ///Query button
          Expanded(
              child: headerList.isEmpty
                  ? NoDataFound()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ///Filter buttons
                        ResponsiveLayout.isMobile(context)
                            ?Container(
                          padding:  EdgeInsets.only(bottom: 10,top:isEdit?0:10),
                          child: ScrollConfiguration(
                            behavior: customScrollConfigBeh(context),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  !isShowSaveQuery?SizedBox():selectQuerySave(margin: EdgeInsets.only(right: 10)),
                                 isEdit?SizedBox(): _insertButton(
                                    margin: EdgeInsets.only(right: 10)
                                  ),
                                  deleteActive?SizedBox(): _filterBtnMob(context, db,margin:EdgeInsets.only(right: 10)),
                                  _resetAllBtnMob(db,margin:EdgeInsets.only(right: 10) ),
                                  if(!deleteAllActive)
                                    selectDeleteMob(db??'')
                                ],
                              ),
                            ),
                          ),
                        )
                            : Container(
                          margin: EdgeInsets.only(bottom: 10),
                          height: 50,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                               Expanded(
                                  flex:2,
                                  child:filterField(context, db,false)),
                              Expanded(child: filterButtons(context, db),),
                            ],),
                        ),



                        ///old
                         ///Filter buttons
                        ///table view
                        tableView(context, tableName ?? '', db ?? ''),

                        ///table view
                        ///pagegaination
                        if (!Utility.checkEmpty(myResponce['data']))
                          if (currentPage == 1 && totalPage <= 1)
                            SizedBox()
                          else if (!Utility.checkEmpty(myResponce['count']))
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 8),
                              child: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                runSpacing: 10,
                                runAlignment: WrapAlignment.center,
                                children: [
                                  IconButton(
                                      onPressed: currentPage > 1
                                          ? () async {
                                              Map<String, dynamic> cFilter = {
                                                "date": picDateRange ?? {},
                                                "id": searchconr.text,
                                                "take": dropDownValue,
                                                "skip": ((currentPage - 2) *
                                                    int.parse(dropDownValue))
                                              };
                                              Map pqrsponce = preaperQuery(
                                                  tb: tableName ?? "",
                                                  filter: cFilter,
                                                  currentQry:
                                                      dataController.text);
                                              var query = pqrsponce['qry'];
                                              var queryFilter =
                                                  pqrsponce['fqry'];
                                              var currentresponce = await ref
                                                  .read(
                                                      rowByTableDataServiceProvider)
                                                  .getDataRowByTable(
                                                      tableName: tableName,
                                                      filter: cFilter,
                                                      dbNAme: db,
                                                      query: query,
                                                      fquery: queryFilter);
                                              if (!Utility.checkEmpty(
                                                  currentresponce))
                                                tableBodyChange(
                                                    currentresponce);
                                              setState(() {
                                                currentPage > 1
                                                    ? currentPage--
                                                    : null;
                                                showDelete=false;
                                              });
                                            }
                                          : null,
                                      icon: Icon(Icons.arrow_back_ios)),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child:
                                        Text("Page $currentPage of $totalPage"),
                                  ),
                                  IconButton(
                                      onPressed: totalPage > currentPage
                                          ? () async {
                                              // var query='Select * from ${widget.pageName} LIMIT ${dropdownvalue} OFFSET ${((currentPage) * int.parse(dropdownvalue))}';
                                              Map<String, dynamic> cFilter = {
                                                "date": picDateRange ?? {},
                                                "id": searchconr.text,
                                                "take": dropDownValue,
                                                "skip": ((currentPage) *
                                                    int.parse(dropDownValue))
                                              };
                                              Map pqrsponce = preaperQuery(
                                                  tb: tableName ?? "",
                                                  filter: cFilter,
                                                  currentQry:
                                                      dataController.text);
                                              var query = pqrsponce['qry'];
                                              var queryFilter =
                                                  pqrsponce['fqry'];
                                              var currentresponceinc = await ref
                                                  .read(
                                                      rowByTableDataServiceProvider)
                                                  .getDataRowByTable(
                                                      tableName: tableName,
                                                      filter: cFilter,
                                                      dbNAme: db,
                                                      query: query,
                                                      fquery: queryFilter);
                                              if (!Utility.checkEmpty(
                                                  currentresponceinc))
                                                tableBodyChange(
                                                    currentresponceinc);
                                              setState(() {
                                                totalPage > currentPage
                                                    ? currentPage++
                                                    : null;
                                                showDelete=false;
                                              });
                                            }
                                          : null,
                                      icon: Icon(Icons.arrow_forward_ios)),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Text(
                                        "${(((currentPage - 1) * int.parse(dropDownValue)) + 1)}-${totalCount > (int.parse(dropDownValue) * currentPage) ? (int.parse(dropDownValue) * currentPage) : totalCount} of $totalCount"),
                                  ),
                                ],
                              ),
                            )

                        ///pagegaination
                      ],
                    )),
        ],
      ),
    );
  }

  Container _resetAllBtnMob(String? db,{EdgeInsetsGeometry? margin}) {
    return Container(
      margin:margin,
        height: 50,
        width: 50,
        decoration: BoxDecoration(
            color: resetBtnColor,
            borderRadius:BorderRadius.circular(cBorderRadius)),
        child: IconButton(onPressed: ()async{
          await _resetAllFunction(db);
          }, icon: Icon(Icons.refresh)));
  }

  Widget _filterBtnMob(BuildContext context, String? db,{EdgeInsetsGeometry? margin}) {
    return Container(

      margin: margin,
      height: 50,
      width: 50,
      decoration: BoxDecoration( color: filterBtnColor,
                    borderRadius:BorderRadius.circular(cBorderRadius)),
      child: InkWell(
        onTap:deleteAllActive?null: ()async{
                                           if(Utility.checkEmpty(filtersData)){
                                             searchconr.clear();
                                             //dropDownValue=dropDownValue[0];
                                           }else{
                                             searchconr.text=filtersData!.searchId??'';
                                           //  dropDownValue=filtersData!.dropDownValue??'10';
                                           }
                                           /*FiltersData?*/ filtersData= await showModalBottomSheet(
                                             context: context, builder: (context) {
                                            return FilterBottomSheet(
                                              filterData: FiltersGetData(db??'', tableName??'', searchconr, deleteAllActive, picRange, myResponce, picDateRange, dateRange),priKey: priKey, );
                                             },);
                                           if(!Utility.checkEmpty(filtersData)) {
                                             // searchconr.text=filtersData!.searchId??'';
                                             if (!Utility.checkEmpty(
                                                 filtersData!.dropDownValue) ||
                                                 !Utility.checkEmpty(
                                                     filtersData!.searchId) ||
                                                 !Utility.checkEmpty(
                                                     filtersData!
                                                         .picDateRange)) {
                                              /* if (priKey != null) {*/
                                                 Map<String,
                                                     dynamic> cFilter = {
                                                   "date": filtersData!
                                                       .picDateRange ?? {},
                                                   "id": filtersData!.searchId,
                                                   "take": filtersData!
                                                       .dropDownValue ??
                                                       dropDownValue,
                                                   "skip": 0,
                                                   'keyname':priKey
                                                 };
                                                 Map pqrsponce = preaperQuery(
                                                     tb: tableName ?? "",
                                                     filter: cFilter,
                                                     currentQry: dataController
                                                         .text);
                                                 var query = pqrsponce['qry'];
                                                 var queryFilter = pqrsponce['fqry'];
                                                 var currentresponce = await ref
                                                     .read(
                                                     rowByTableDataServiceProvider)
                                                     .getDataRowByTable(
                                                     tableName: tableName,
                                                     filter: cFilter,
                                                     dbNAme: db,
                                                     query: query,
                                                     fquery: queryFilter);
                                                 if (!Utility.checkEmpty(
                                                     currentresponce)) tableBodyChange(
                                                     currentresponce);
                                                 picRange =
                                                     filtersData!.picRange;
                                                 searchconr.text =
                                                     filtersData!.searchId ??
                                                         '';
                                                 dropDownValue = filtersData!
                                                     .dropDownValue ??
                                                     shortLengthItems[0];
                                                 if (!Utility.checkEmpty(
                                                     filtersData!.dateRange)) {
                                                   dateRange =
                                                       filtersData!.dateRange;
                                                 } else {
                                                   dateRange = DateTimeRange(
                                                     start: DateTime(DateTime
                                                         .now()
                                                         .year, DateTime
                                                         .now()
                                                         .month, DateTime
                                                         .now()
                                                         .day),
                                                     end: DateTime(DateTime
                                                         .now()
                                                         .year, DateTime
                                                         .now()
                                                         .month, DateTime
                                                         .now()
                                                         .day),
                                                   );
                                                 }
                                                 picDateRange =
                                                     filtersData!.picDateRange;
                                               }
                                             }
                                          /* }else{
                                            // showCustomToast(fToast, false, 'Primary Id not found');
                                           }*/
                                         },
        child: Icon(Icons.filter_alt_outlined),
      ),
    );
  }

  Widget _cancelButton({EdgeInsetsGeometry? margin}) {
  return Container(
    margin: margin,
    height: 50,
    width: 100,
      child: CommonElevatedButton(
          backgroundColor: red50,
          foregroundColor: black,
          onPressed: () {
            // setState(() {
            ref.read(isQueryEdit.state).state = false;
            // });
          },
          child: Text("Cancel")),
    );
  }

  Widget _clearButton({EdgeInsetsGeometry? margin}) {
    return Container(
      margin: margin,
      height: 50,
      width: 100,
      child: CommonElevatedButton(
          backgroundColor: blueGrey100,
          foregroundColor: black,
          onPressed: () {
            setState(() {
              selectSaveQuery = true;
              dataController.text = "";
              queryDropdownValue = 'Select Query';
            });
          },
          child: Text("Clear")),
    );
  }

  Row filterButtons(BuildContext context, String? db) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _resetAllButton(db),
        SizedBox(width: 10),
        showDelete ? _deleteButton(db, context) : deleteAllButton(db, context),
      ],
    );
  }

  Row filterField(BuildContext context, String? db, bool isMobile) {
    return Row(
      children: [
        if (!deleteAllActive) filterById(isMobile, db,priKey,margin: EdgeInsets.only(right: 10)),
        // SizedBox(width: 10),
        if (!deleteAllActive) filterByDate(db, isMobile,margin: EdgeInsets.only(right: 10)),
        // SizedBox(width: 10),
        if (!Utility.checkEmpty(myResponce) &&
            !Utility.checkEmpty(myResponce['count']))
          filterByLength(db, isMobile),
      ],
    );
  }

  Container filterByLength(String? db, bool isMobile) {
    return Container(
      width: isMobile ? double.infinity : null,
      height: 50,
      padding: EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(cBorderRadius),
          border: Border.all(color: grey)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          focusColor: transparent,
          value: dropDownValue,
          icon: const Icon(Icons.keyboard_arrow_down),
          items: shortLengthItems.map((String items) {
            return DropdownMenuItem(
              value: items,
              child: Text(items),
            );
          }).toList(),
          onChanged: (String? newValue) async {
            currentPage = 1;
            Map<String, dynamic> cFilter = {
              "date": picDateRange ?? "",
              "id": searchconr.text,
              "take": newValue,
              "skip": ((currentPage - 1) * int.parse(dropDownValue))
            };
            Map pqrsponce = preaperQuery(
                tb: tableName ?? "",
                filter: cFilter,
                currentQry: dataController.text);
            var query = pqrsponce['qry'];
            var queryFilter = pqrsponce['fqry'];
            var myResponcek = await ref
                .read(rowByTableDataServiceProvider)
                .getDataRowByTable(
                    tableName: tableName,
                    filter: cFilter,
                    dbNAme: db,
                    query: query,
                    fquery: queryFilter);
            dropDownValue = newValue!;
            if (!Utility.checkEmpty(myResponcek)) tableBodyChange(myResponcek);
            setState(() {});
          },
        ),
      ),
    );
  }

  Widget filterByDate(String? db, bool isMobile, {EdgeInsets? margin}) {
    return Container(
      margin:margin ,
      child: InkWell(
        hoverColor: transparent,
        onTap: () async {
          await pickDateRange();
          if (Utility.checkEmpty(picRange)) {
            showCustomToast(fToast, false, "Please Select Date");
            // print("Please Select Date");
          } else {
            if(priKey!=null || priKey=='-1'){ } else{
              showCustomToast(fToast, false, 'Primary Id not found');
            }
            Map<String, dynamic> cFilter = {
              "date": picDateRange ?? "",
              "id": searchconr.text,
              "take": dropDownValue,
              "skip": ((currentPage - 1) * int.parse(dropDownValue)),
              'keyname':priKey
            };
            Map pqrsponce = preaperQuery(
                tb: tableName ?? "",
                filter: cFilter,
                currentQry: dataController.text);
            var query = pqrsponce['qry'];
            var queryFilter = pqrsponce['fqry'];
            var responcDateFilterdata = await ref
                .read(rowByTableDataServiceProvider)
                .getDataRowByTable(
                tableName: tableName,
                filter: cFilter,
                dbNAme: db,
                query: "$query",
                fquery: queryFilter);
            if (!Utility.checkEmpty(responcDateFilterdata))
              tableBodyChange(responcDateFilterdata);

          }
        },
        child: Container(
          width: 230,
          height: 50,
          padding: EdgeInsets.only(left: 10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(cBorderRadius),
              border: Border.all(color: grey)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(child: Text(picRange ?? 'Date Filter (Created_At)',overflow: TextOverflow.ellipsis)),
              Utility.checkEmpty(picRange)
                  ? SizedBox()
                  : IconButton(
                      hoverColor: transparent,
                      onPressed: () async {
                        //WHERE created_at > ? AND created_at < ?
                        // var query='Select * from ${tableName} LIMIT ${dropdownvalue} OFFSET ${((currentPage-1) * int.parse(dropdownvalue))}';
                        // var queryFilter ="";
                      /*  if(priKey!=null || priKey=='-1'){  }else{
                          showCustomToast(fToast, false, 'Primary Id not found');
                        }*/
                        Map<String, dynamic> cFilter = {
                          "date": {},
                          "id": searchconr.text,
                          "take": dropDownValue,
                          "skip": ((currentPage - 1) * int.parse(dropDownValue)),
                          'keyname':priKey
                        };
                        Map pqrsponce = preaperQuery(
                            tb: tableName ?? "",
                            filter: cFilter,
                            currentQry: dataController.text);
                        var query = pqrsponce['qry'];
                        var queryFilter = pqrsponce['fqry'];
                        var responcDateFilter = await ref
                            .read(rowByTableDataServiceProvider)
                            .getDataRowByTable(
                                tableName: tableName,
                                filter: cFilter,
                                dbNAme: db,
                                query: "$query ",
                                fquery: queryFilter);
                        if (!Utility.checkEmpty(responcDateFilter))
                          tableBodyChange(responcDateFilter);
                        picDateRange = {};
                        setState(() {
                          picRange = null;
                          picDateRange = {};
                        });
                        dateRange = DateTimeRange(
                            start: DateTime.now().subtract(Duration(days: 0)),
                            end: DateTime.now().subtract(Duration(days: 0)));
                    },
                      icon: Icon(Icons.close))
            ],
          ),
        ),
      ),
    );
  }

  Container filterById(bool isMobile, String? db, priKey,{EdgeInsets? margin}) {
    return Container(
      margin:margin ,
      width:  230,
      height: 50,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(cBorderRadius),
          border: Border.all(color: grey)),
      padding: EdgeInsets.symmetric(vertical: 0.0, horizontal: 10),
      child: TextFormField(
        maxLength: 10,
        controller: searchconr,
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly
        ], // Onl
        onChanged: (value) async {
          if(priKey!=null || priKey=='-1'){
          setState(() {
            searchField = false;
          });
          if (value.isEmpty) {
            // Map<String,dynamic> cFilter = {"date": picdaterange ?? {}, "id": searchconr.text, "take": dropDownValue,"skip": ((currentPage-1) * int.parse(dropDownValue))};
            Map<String, dynamic> cFilter = {
              "sort": {"key": shortKey, "order": _isAscending ? 'ASC' : "DESC"},
              "date": picDateRange ?? "",
              "id": searchconr.text,
              "take": dropDownValue,
              "skip": ((currentPage - 1) * int.parse(dropDownValue)),
              'keyname':priKey
            };
            Map pqrsponce = preaperQuery(
                tb: tableName ?? "",
                filter: cFilter,
                currentQry: dataController.text);
            var query = pqrsponce['qry'];
            var queryFilter = pqrsponce['fqry'];
            var filterByIDRes = await ref
                .read(rowByTableDataServiceProvider)
                .getDataRowByTable(
                    tableName: tableName,
                    filter: cFilter,
                    dbNAme: db,
                    query: "$query",
                    fquery: queryFilter);
            if (!Utility.checkEmpty(filterByIDRes))
              tableBodyChange(filterByIDRes);
          }}else{
            showCustomToast(fToast, false, 'Primary Id not found');
          }
        },
        decoration: InputDecoration(
            border: InputBorder.none,
            //contentPadding: EdgeInsets.symmetric(vertical: 0.0, horizontal: 10),
            //border: OutlineInputBorder(gapPadding: 0,borderRadius: BorderRadius.circular(cBorderRadius)),
            counterText: "",
            hintText: "Search ${priKey == null ?'':priKey}",
            suffixIcon: searchconr.text.isEmpty
                ? null
                : IconButton(
                    onPressed: () async {
                      if(priKey!=null || priKey=='-1'){
                      searchField == true
                          ? searchconr.text = ""
                          : searchconr.text;
                      searchField = !searchField;
                      //String queryFilter ="";
                      Map<String, dynamic> cFilter = {
                        "date": picDateRange ?? {},
                        "id": searchconr.text,
                        "take": dropDownValue,
                        "skip": ((currentPage - 1) * int.parse(dropDownValue)),
                        'keyname':priKey
                      };
                      Map pqrsponce = preaperQuery(
                          tb: tableName ?? "",
                          filter: cFilter,
                          currentQry: dataController.text);
                      //print(pqrsponce);
                      // print(query);
                      var query = pqrsponce['qry'];
                      var queryFilter = pqrsponce['fqry'];
                      var filterByIDRes = await ref
                          .read(rowByTableDataServiceProvider)
                          .getDataRowByTable(
                              tableName: tableName,
                              filter: cFilter,
                              dbNAme: db,
                              query: "$query",
                              fquery: queryFilter);
                      if (!Utility.checkEmpty(filterByIDRes))
                        tableBodyChange(filterByIDRes);
                    }
                      else{
                        showCustomToast(fToast, false, 'Primary Id not found');
                      }
                    },
                    icon: searchField == true
                        ? Icon(Icons.close)
                        : Icon(Icons.search))),
      ),
    );
  }

  SizedBox _resetAllButton(String? db) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: resetBtnColor,
            foregroundColor: black,
          ),
          onPressed: () async {
            await _resetAllFunction(db);
          },
          child: Text("Reset All")),
    );
  }

  Future<void> _resetAllFunction(String? db) async {
    deleteActive = false;
    deleteAllActive = false;
    Map<String, dynamic> cFilter = {"take": 10};
    Map pqrsponce = preaperQuery(
        tb: tableName ?? "", filter: cFilter, currentQry: dataController.text);
    var query = pqrsponce['qry'];
    var queryFilter = pqrsponce['fqry'];
    var myResponcereset = await ref
        .read(rowByTableDataServiceProvider)
        .getDataRowByTable(
            tableName: tableName,
            filter: cFilter,
            dbNAme: db,
            query: "$query",
            fquery: queryFilter);
    if (!Utility.checkEmpty(myResponcereset)) initializeTable(myResponcereset);
    if (!Utility.checkEmpty(myResponcereset)) {
      //  print(myResponcereset!['status']);
      if (!Utility.checkEmpty(myResponcereset!['status']))
        showCustomToast(
            fToast,
            myResponcereset['status'] == 'Success' ? true : false,
            'Reset All Data');
    }
    sqlQueryResponce = null;
    //setState(() {
    picRange = null;
    picDateRange = {};
    searchconr.text = "";
    dropDownValue = shortLengthItems[0];
    currentPage = 1;
    // });
    dateRange = DateTimeRange(
        start: DateTime.now().subtract(Duration(days: 0)),
        end: DateTime.now().subtract(Duration(days: 0)));
  }

  SizedBox _deleteButton(String? db, BuildContext context) {
    return SizedBox(
      height: 50,
      child: CommonElevatedButton(
          backgroundColor: red50,
          foregroundColor: black,
          onPressed: deleteActive
              ? null
              : deleteAllActive
                  ? () async {
            var idIndex = findIndexFromList(headerList);
            if(idIndex>=0){
                      var selectList = [];
                      for (int i = 0; i < checkBool.length; i++) {
                        if (checkBool[i]) {
                          var idIndex = findIndexFromList(headerList);
                          selectList.add(valueList[i][headerList[idIndex]]);
                        }
                      }
                      if (selectList.isEmpty) {
                        showCustomToast(fToast, false, 'Please Select value');
                      } else {
                        if (!Utility.checkEmpty(myResponce) &&
                            !Utility.checkEmpty(myResponce['query'])) {
                          String querys =
                              myResponce['query'].toString().toLowerCase();
                          var value =
                              querys.substring(querys.indexOf('show') + 5);
                          commonAlertDialog(
                            context: context,
                            content: Text(
                              'Are you sure to delete $value',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            actions: [
                              SizedBox(
                                height: 35,
                                child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("Cancel"),
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: white,
                                        foregroundColor: black)),
                              ),
                              SizedBox(
                                height: 35,
                                child: ElevatedButton(
                                    onPressed: () async {
                                      var deleteRes = await ref
                                          .read(serviceProvider)
                                          .deleteDataByTbleID(
                                              db, "$value",headerList[idIndex] ,selectList,  tableChailDelete );
                                      //  print('deleteRes :::::::::::::::::::::$deleteRes');
                                      if (!Utility.checkEmpty(deleteRes) &&
                                          !Utility.checkEmpty(
                                              deleteRes['status']) &&
                                          !Utility.checkEmpty(
                                              deleteRes['status'])) {
                                       if( deleteRes['status'] == 'success') {
                                            showDelete = false;
                                          }
                                          showCustomToast(
                                            fToast,
                                            deleteRes['status'] == 'success'
                                                ? true
                                                : false,
                                            deleteRes['msg']);


                                      }
                                    },
                                    child: Text("Delete")),
                              ),
                            ],
                          );
                        }
                      }
                    }else{
              showCustomToast(fToast, false, 'Primary Id not found');
            }
          }

          : () async {
            var idIndex = findIndexFromList(headerList);
            if(idIndex>=0){
                      List cnvheaderList = [];
                      for (var h in headerList) {
                        cnvheaderList.add(h.toLowerCase());
                      }
                      if(findPRIFieldName(myResponce) != null){
                      String tbKey =  findPRIFieldName(myResponce)??'';/*'${tableName}_ID';*/
                      int index = cnvheaderList.indexOf(tbKey.toLowerCase());
                      var idlist = [];
                      for (int i = 0; i < checkBool.length; i++) {
                        if (checkBool[i]) {
                          // if(dataController.text.contains('select *')||dataController.text.contains('from *'))
                          idlist.add(valueList[i][headerList[index]]);
                        }
                      }
                      if (Utility.checkEmpty(idlist)) {
                        showCustomToast(
                            fToast, false, "Please Select ${headerList[idIndex]}");
                      }
                      if (!Utility.checkEmpty(idlist)) {
                        var deleteAlertres={};
                        tableChailDelete = [];
                        if(basketTblNmChain.toString().contains('$tableName')) {
                    deleteAlertres = await ref
                            .read(dataServiceProvider)
                            .getdeletealert(
                                dbname: db ?? "", tableName: tableName ?? "");
                        }
                        // print("deleteAlerts::::::::::::$deleteAlertres");
                        if (!Utility.checkEmpty(deleteAlertres['data'])) {
                          var deletealertreList = Utility.objToPluckArray(
                              deleteAlertres['data'], 'TABLE_NAME');
                          tableChailDelete = Utility.objToPluckArray(
                              deleteAlertres['data'], 'TABLE_NAME');
                          // print("deletealertreList:::::::::::::$deletealertreList");
                          commonAlertDialog(
                              context: context,
                              content: ScrollConfiguration(
                                behavior: customScrollConfigBeh(context),
                                child: SingleChildScrollView(
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  controller: ScrollController(),
                                  physics: AlwaysScrollableScrollPhysics(),
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        // List.generate(deletealertreList.length, (index) =>

                                        Text(
                                          'Are you sure to delete the data for $tableName?',
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600),
                                        ),

                                        SizedBox(height: 10),
                                        Text(
                                            'Please note that dependent data will also be deleted from the tables mentioned below -'),
                                        for (int i = 0;
                                            i < deletealertreList.length;
                                            i++)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 5.0, top: 10),
                                            child: Text(
                                              deletealertreList[i].toString(),
                                            ),
                                          ),
                                        SizedBox(height: 10),
                                        Divider(),
                                      ]),
                                ),
                              ),
                              actions: [
                                SizedBox(
                                  height: 35,
                                  child: CommonElevatedButton(
                                      backgroundColor: white,
                                      foregroundColor: black,
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text("Cancel")),
                                ),
                                SizedBox(
                                  height: 35,
                                  child: CommonElevatedButton(
                                      backgroundColor: red50,
                                      foregroundColor: black,
                                      onPressed: () async {
                                        var deleteresponce = await ref
                                            .read(serviceProvider)
                                            .deleteDataByTbleID(
                                                db, "$tableName",headerList[idIndex] ,idlist, tableChailDelete);
                                        //print("deletealertres:::::::::::::$deleteresponce");
                                        if (!Utility.checkEmpty(
                                                deleteresponce) &&
                                            !Utility.checkEmpty(
                                                deleteresponce['status']) &&
                                            !Utility.checkEmpty(
                                                deleteresponce['status'])) {
                                          if( deleteresponce['status'] == 'success') {
                                            showDelete = false;
                                          }
                                          showCustomToast(
                                              fToast,
                                              deleteresponce['status'] ==
                                                      'success'
                                                  ? true
                                                  : false,
                                              deleteresponce['msg']);
                                        }
                                        Map<String, dynamic> cFilter = {
                                          "date": picDateRange ?? "",
                                          "id": searchconr.text,
                                          "take": dropDownValue,
                                          "skip": ((currentPage - 1) *
                                              int.parse(dropDownValue))
                                        };
                                        Map pqrsponce = preaperQuery(
                                            tb: tableName ?? "",
                                            filter: cFilter,
                                            currentQry: dataController.text);
                                        var query = pqrsponce['qry'];
                                        var queryFilter = pqrsponce['fqry'];
                                        var deleteresponcedata = await ref
                                            .read(rowByTableDataServiceProvider)
                                            .getDataRowByTable(
                                                tableName: tableName,
                                                filter: cFilter,
                                                dbNAme: db,
                                                query: "$query",
                                                fquery: queryFilter);
                                        if (!Utility.checkEmpty(
                                            deleteresponcedata))
                                          tableBodyChange(deleteresponcedata);

                                        Navigator.pop(context);
                                      },
                                      child: Text("Delete")),
                                ),
                              ]);
                        } else {
                          tableChailDelete=[];
                          commonAlertDialog(
                            context: context,
                            content: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // List.generate(deletealertreList.length, (index) =>

                                  Text(
                                    'Are you sure to delete the data for $tableName?',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(height: 10),
                                  Divider(),
                                ]),
                            actions: [
                              SizedBox(
                                height: 35,
                                child: CommonElevatedButton(
                                    backgroundColor: white,
                                    foregroundColor: black,
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("Cancel")),
                              ),
                              SizedBox(
                                height: 35,
                                child: CommonElevatedButton(
                                    backgroundColor: red50,
                                    foregroundColor: black,
                                    onPressed: () async {
                                      var deleteresponce = await ref
                                          .read(serviceProvider)
                                          .deleteDataByTbleID(
                                              db, "$tableName", headerList[idIndex],idlist, tableChailDelete);
                                      // print("deletealertres:::::::::::::$deleteresponce");
                                      if (!Utility.checkEmpty(deleteresponce) &&
                                          !Utility.checkEmpty(
                                              deleteresponce['status']) &&
                                          !Utility.checkEmpty(
                                              deleteresponce['status'])) {
                                        if( deleteresponce['status'] == 'success') {
                                          showDelete = false;
                                        }
                                        showCustomToast(
                                            fToast,
                                            deleteresponce['status'] ==
                                                    'success'
                                                ? true
                                                : false,
                                            deleteresponce['msg']);
                                      }
                                      Map<String, dynamic> cFilter = {
                                        "date": picDateRange ?? "",
                                        "id": searchconr.text,
                                        "take": dropDownValue,
                                        "skip": ((currentPage - 1) *
                                            int.parse(dropDownValue))
                                      };
                                      Map pqrsponce = preaperQuery(
                                          tb: tableName ?? "",
                                          filter: cFilter,
                                          currentQry: dataController.text);
                                      var query = pqrsponce['qry'];
                                      var queryFilter = pqrsponce['fqry'];
                                      var deleteresponcedata = await ref
                                          .read(rowByTableDataServiceProvider)
                                          .getDataRowByTable(
                                              tableName: tableName,
                                              filter: cFilter,
                                              dbNAme: db,
                                              query: "$query",
                                              fquery: queryFilter);
                                      if (!Utility.checkEmpty(
                                          deleteresponcedata))
                                        tableBodyChange(deleteresponcedata);
                                      Navigator.pop(context);
                                    },
                                    child: Text("Delete")),
                              ),
                            ],
                          );
                        }
                      }
                    }}else{
      showCustomToast(fToast, false, 'Primary Id not found');
      }},
          child: Text("Delete")),
    );
  }

  SizedBox deleteAllButton(String? db, BuildContext context) {
    return SizedBox(
      height: 50,
      child: CommonElevatedButton(
          backgroundColor: red50,
          foregroundColor: black,
          onPressed: deleteAllActive
              ? null
              : () async {
            // var idIndex = findIndexFromList(headerList);
           /* if(idIndex>=0){*/
                  var idlist = [];
                  var deletealertres={};
                  tableChailDelete = [];
                  if(basketTblNmChain.toString().contains('$tableName')) {
                    deletealertres = await ref
                        .read(dataServiceProvider)
                        .getdeletealert(
                        dbname: db ?? "", tableName: tableName ?? "");
                  }
                  // var deletealertres = await ref
                  //     .read(dataServiceProvider)
                  //     .getdeletealert(
                  //         dbname: db ?? "", tableName: tableName ?? "");
                  // print("deletealertres:::::::::::::$deletealertres");
                  if (!Utility.checkEmpty(deletealertres['data'])) {
                    var deletealertreList = Utility.objToPluckArray(
                        deletealertres['data'], 'TABLE_NAME');
                    tableChailDelete = Utility.objToPluckArray(
                        deletealertres['data'], 'TABLE_NAME');
                    // print("deletealertreList:::::::::::::$deletealertreList");
                    commonAlertDialog(
                      context: context,
                      content: ScrollConfiguration(
                        behavior: customScrollConfigBeh(context),
                        child: SingleChildScrollView(
                          controller: ScrollController(),
                          physics: AlwaysScrollableScrollPhysics(),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Are you sure to delete all table data for  $tableName?',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600),
                                ),
                                SizedBox(height: 10),
                                Text(
                                    'Please note that dependent data will also be deleted from the tables mentioned below -'),
                                for (int i = 0;
                                    i < deletealertreList.length;
                                    i++)
                                  Padding(
                                    padding:
                                        EdgeInsets.only(bottom: 5.0, top: 10),
                                    child: Text(
                                      deletealertreList[i].toString(),
                                    ),
                                  ),
                                SizedBox(height: 10),
                                Divider(),
                              ]),
                        ),
                      ),
                      actions: [
                        SizedBox(
                          height: 35,
                          child: CommonElevatedButton(
                              backgroundColor: white,
                              foregroundColor: black,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("Cancel")),
                        ),
                        SizedBox(
                          height: 35,
                          child: CommonElevatedButton(
                              backgroundColor: red50,
                              foregroundColor: black,
                              onPressed: () async {

                                var deleteresponce = await ref
                                    .read(serviceProvider)
                                    .deleteDataByTbleID(
                                        db, "$tableName", priKey==null?'':priKey,idlist, tableChailDelete,
                                        qry: dataController.text);
                                if (!Utility.checkEmpty(deleteresponce) &&
                                    !Utility.checkEmpty(
                                        deleteresponce['status']) &&
                                    !Utility.checkEmpty(
                                        deleteresponce['status'])) {
                                  showCustomToast(
                                      fToast,
                                      deleteresponce['status'] == 'success'
                                          ? true
                                          : false,
                                      deleteresponce['msg']);
                                }

                                Map<String, dynamic> cFilter = {
                                  "date": picDateRange ?? "",
                                  "id": searchconr.text,
                                  "take": dropDownValue,
                                  "skip": ((currentPage - 1) *
                                      int.parse(dropDownValue))
                                };
                                Map pqrsponce = preaperQuery(
                                    tb: tableName ?? "",
                                    filter: cFilter,
                                    currentQry: dataController.text);
                                var query = pqrsponce['qry'];
                                var queryFilter = pqrsponce['fqry'];
                                var deleteresponcedata = await ref
                                    .read(rowByTableDataServiceProvider)
                                    .getDataRowByTable(
                                        tableName: tableName,
                                        filter: cFilter,
                                        dbNAme: db,
                                        query: "$query",
                                        fquery: queryFilter);
                                if (!Utility.checkEmpty(deleteresponcedata))
                                  tableBodyChange(deleteresponcedata);
                                Navigator.pop(context);
                              },
                              child: Text("Delete")),
                        ),
                      ],
                    );
                  }
                  else {
                    tableChailDelete=[];
                    commonAlertDialog(
                      context: context,
                      content: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Are you sure to delete all table data for  $tableName?',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ]),
                      actions: [
                        SizedBox(
                          height: 35,
                          child: CommonElevatedButton(
                              backgroundColor: white,
                              foregroundColor: black,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("Cancel")),
                        ),
                        SizedBox(
                          height: 35,
                          child: CommonElevatedButton(
                              backgroundColor: red50,
                              foregroundColor: black,
                              onPressed: () async {
                                var deleteresponce = await ref
                                    .read(serviceProvider)
                                    .deleteDataByTbleID(
                                        db, "$tableName", /*headerList[idIndex]*/ priKey==null?'':priKey,idlist, tableChailDelete,
                                        qry: dataController.text);
                                if (!Utility.checkEmpty(deleteresponce) &&
                                    !Utility.checkEmpty(
                                        deleteresponce['status']) &&
                                    !Utility.checkEmpty(
                                        deleteresponce['status'])) {
                                  showCustomToast(
                                      fToast,
                                      deleteresponce['status'] == 'success'
                                          ? true
                                          : false,
                                      deleteresponce['msg']);
                                }
                                Map<String, dynamic> cFilter = {
                                  "date": picDateRange ?? "",
                                  "id": searchconr.text,
                                  "take": dropDownValue,
                                  "skip": ((currentPage - 1) *
                                      int.parse(dropDownValue))
                                };
                                Map pqrsponce = preaperQuery(
                                    tb: tableName ?? "",
                                    filter: cFilter,
                                    currentQry: dataController.text);
                                var query = pqrsponce['qry'];
                                var queryFilter = pqrsponce['fqry'];
                                var deleteresponcedata = await ref
                                    .read(rowByTableDataServiceProvider)
                                    .getDataRowByTable(
                                        tableName: tableName,
                                        filter: cFilter,
                                        dbNAme: db,
                                        query: "$query",
                                        fquery: queryFilter);
                                if (!Utility.checkEmpty(deleteresponcedata))
                                  tableBodyChange(deleteresponcedata);
                                Navigator.pop(context);
                              },
                              child: Text("Delete")),
                        ),
                      ],
                    );
                  }
           /*     }else{
              showCustomToast(fToast, false, 'Primary Id not found');
            }*/
            },
          child: Text("Delete All")),
    );
  }

  Widget _queryTextField() {
    return Column(
      children: [
        Container(
          height:ResponsiveLayout.isMobile(context)?100: 180,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(cBorderRadius),
              border: Border.all(color: black12)),
          child: TextFormField(
            controller: dataController,
            autofocus: true,
            decoration: InputDecoration(
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                hintText: 'Enter Search Query'),
            maxLines: null,
            expands: true,
          ),
        ),
      ],
    );
  }

  Widget selectQuerySave({EdgeInsetsGeometry? margin} ) {

    //     'savedQuerryMap.entries.map::::::::::;;${savedQuerryMap.entries.length}');
    return PopupMenuButton(
      position: PopupMenuPosition.under,
      tooltip: 'Select Save Query',
      child: Container(
        margin: margin,
        padding: EdgeInsets.only(left: 8),
        constraints:
            BoxConstraints(maxWidth: 120, minWidth: 120, maxHeight: 50),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(cBorderRadius),
            border: Border.all(color: grey)),
        alignment: Alignment.centerRight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
                width: 80,
                child: Text(
                  queryDropdownValue,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(),
                )),
            Icon(Icons.arrow_drop_down_outlined)
          ],
        ),
      ),
      onSelected: (newVal) {
        searchconr.clear();
        setState(() {
          if (queryDropdownValue != 'Select Query') {
            selectSaveQuery = true;
            dataController.clear();
            dataController.text = newVal.toString();
          }
          goButtonFunction();
        });
      },
      itemBuilder: (BuildContext bc) => savedQueryMap.entries.map((entry) {
        return PopupMenuItem(
          onTap: () {
            setState(() {
              queryDropdownValue =
                  entry.key == 'Select Query' ? 'Select Query' : '${entry.key}';
            });
          },
          value: entry.value,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                  width: 100,
                  child: Text('${entry.key}', overflow: TextOverflow.ellipsis)),
              entry.key == 'Select Query'
                  ? SizedBox()
                  : IconButton(
                      onPressed: () async {
                        final _userPreferenceService = UserPreferences();
                        savedQueryMap.remove(entry.key);
                        String currentValue = jsonEncode(savedQueryMap);
                        _userPreferenceService.saveQueryList(currentValue);
                        // String queryListDatas=await _userPreferenceService.getQueryList();

                        showCustomToast(fToast, true, 'Save Query Deleted');
                        checkSaveQuery();
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.delete))
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget selectDeleteMob(String db)
  {

    return InkWell(
      onTap: showDelete
          ? () async {
        var idIndex = findIndexFromList(headerList);
        if(idIndex>=0) {
          String tbKeys = findPRIFieldName(myResponce) ??
              ''; /*'${tableName}_ID';*/
          List cnvheaderList = [];
          for (var h in headerList) {
            cnvheaderList.add(h.toLowerCase());
          }
          String tbKey = findPRIFieldName(myResponce) ??
              ''; /*'${tableName}_ID';*/
          int index = cnvheaderList.indexOf(tbKey.toLowerCase());
          var idlist = [];
          for (int i = 0; i < checkBool.length; i++) {
            if (checkBool[i]) {
              idlist.add(valueList[i][headerList[index]]);
            }
          }
          if (Utility.checkEmpty(idlist)) {
            showCustomToast(fToast, false, "Please Select ${tableName}_ID");
          }
          if (!Utility.checkEmpty(idlist)) {
            var deleteAlertres={};
            tableChailDelete = [];
            if(basketTblNmChain.toString().contains('$tableName')) {
              deleteAlertres = await ref
                  .read(dataServiceProvider)
                  .getdeletealert(
                  dbname: db ?? "", tableName: tableName ?? "");
            }
            // var deleteAlertres = await ref
            //     .read(dataServiceProvider)
            //     .getdeletealert(dbname: db, tableName: tableName ?? "");
            // print("deleteAlerts::::::::::::$deleteAlertres");
            if (!Utility.checkEmpty(deleteAlertres['data'])) {
              var deletealertreList = Utility.objToPluckArray(
                  deleteAlertres['data'], 'TABLE_NAME');
              tableChailDelete = Utility.objToPluckArray(
                  deleteAlertres['data'], 'TABLE_NAME');
              // print("deletealertreList:::::::::::::$deletealertreList");
              commonAlertDialog(
                  context: context,
                  content: ScrollConfiguration(
                    behavior: customScrollConfigBeh(context),
                    child: SingleChildScrollView(
                      controller: ScrollController(),
                      physics: AlwaysScrollableScrollPhysics(),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // List.generate(deletealertreList.length, (index) =>

                            Text(
                              'Are you sure to delete the data for $tableName?',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),

                            SizedBox(height: 10),
                            Text(
                                'Please note that dependent data will also be deleted from the tables mentioned below -'),
                            for (int i = 0;
                            i < deletealertreList.length;
                            i++)
                              Padding(
                                padding: const EdgeInsets.only(
                                    bottom: 5.0, top: 10),
                                child: Text(
                                  deletealertreList[i].toString(),
                                ),
                              ),
                            SizedBox(height: 10),
                            Divider(),
                          ]),
                    ),
                  ),
                  actions: [
                    SizedBox(
                      height: 35,
                      child: CommonElevatedButton(
                          backgroundColor: white,
                          foregroundColor: black,
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Cancel")),
                    ),
                    SizedBox(
                      height: 35,
                      child: CommonElevatedButton(
                          backgroundColor: red50,
                          foregroundColor: black,
                          onPressed: () async {
                            var deleteresponce = await ref
                                .read(serviceProvider)
                                .deleteDataByTbleID(
                                db, "$tableName", headerList[idIndex],idlist, tableChailDelete);
                            //print("deletealertres:::::::::::::$deleteresponce");
                            if (!Utility.checkEmpty(deleteresponce) &&
                                !Utility.checkEmpty(
                                    deleteresponce['status']) &&
                                !Utility.checkEmpty(
                                    deleteresponce['status'])) {
                              if( deleteresponce['status'] == 'success') {
                                showDelete = false;
                              }
                              showCustomToast(
                                  fToast,
                                  deleteresponce['status'] == 'success'
                                      ? true
                                      : false,
                                  deleteresponce['msg']);
                            }
                            Map<String, dynamic> cFilter = {
                              "date": picDateRange ?? "",
                              "id": searchconr.text,
                              "take": dropDownValue,
                              "skip": ((currentPage - 1) *
                                  int.parse(dropDownValue))
                            };
                            Map pqrsponce = preaperQuery(
                                tb: tableName ?? "",
                                filter: cFilter,
                                currentQry: dataController.text);
                            var query = pqrsponce['qry'];
                            var queryFilter = pqrsponce['fqry'];
                            var deleteresponcedata = await ref
                                .read(rowByTableDataServiceProvider)
                                .getDataRowByTable(
                                tableName: tableName,
                                filter: cFilter,
                                dbNAme: db,
                                query: "$query",
                                fquery: queryFilter);
                            if (!Utility.checkEmpty(deleteresponcedata))
                              tableBodyChange(deleteresponcedata);

                            Navigator.pop(context);
                          },
                          child: Text("Delete")),
                    ),
                  ]);
            }
            else {
              tableChailDelete=[];
              commonAlertDialog(
                context: context,
                content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // List.generate(deletealertreList.length, (index) =>

                      Text(
                        'Are you sure to delete the data for $tableName?',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 10),
                      Divider(),
                    ]),
                actions: [
                  SizedBox(
                    height: 35,
                    child: CommonElevatedButton(
                        backgroundColor: white,
                        foregroundColor: black,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel")),
                  ),
                  SizedBox(
                    height: 35,
                    child: CommonElevatedButton(
                        backgroundColor: red50,
                        foregroundColor: black,
                        onPressed: () async {
                          var deleteresponce = await ref
                              .read(serviceProvider)
                              .deleteDataByTbleID(db, "$tableName", headerList[idIndex],idlist, tableChailDelete);
                          // print("deletealertres:::::::::::::$deleteresponce");
                          if (!Utility.checkEmpty(deleteresponce) &&
                              !Utility.checkEmpty(
                                  deleteresponce['status']) &&
                              !Utility.checkEmpty(
                                  deleteresponce['status'])) {
                            if( deleteresponce['status'] == 'success') {
                              showDelete = false;
                            }
                            showCustomToast(
                                fToast,
                                deleteresponce['status'] == 'success'
                                    ? true
                                    : false,
                                deleteresponce['msg']);

                          }
                          Map<String, dynamic> cFilter = {
                            "date": picDateRange ?? "",
                            "id": searchconr.text,
                            "take": dropDownValue,
                            "skip": ((currentPage - 1) *
                                int.parse(dropDownValue))
                          };
                          Map pqrsponce = preaperQuery(
                              tb: tableName ?? "",
                              filter: cFilter,
                              currentQry: dataController.text);
                          var query = pqrsponce['qry'];
                          var queryFilter = pqrsponce['fqry'];
                          var deleteresponcedata = await ref
                              .read(rowByTableDataServiceProvider)
                              .getDataRowByTable(
                              tableName: tableName,
                              filter: cFilter,
                              dbNAme: db,
                              query: "$query",
                              fquery: queryFilter);
                          if (!Utility.checkEmpty(deleteresponcedata))
                            tableBodyChange(deleteresponcedata);
                          Navigator.pop(context);
                        },
                        child: Text("Delete")),
                  ),
                ],
              );
            }
          }
        }else{
          showCustomToast(fToast, false, 'Primary Id not found');
        } }

          : () async {
        //if(idIndex>=0){
              var idlist = [];
              var deletealertres={};
              tableChailDelete = [];
              if(basketTblNmChain.toString().contains('$tableName')) {
                deletealertres = await ref
                    .read(dataServiceProvider)
                    .getdeletealert(
                    dbname: db ?? "", tableName: tableName ?? "");
              }
             // var deletealertres = await ref.read(dataServiceProvider) .getdeletealert(dbname: db, tableName: tableName ?? "");tableName
              // print("deletealertres:::::::::::::$deletealertres");
              if (!Utility.checkEmpty(deletealertres['data'])) {
                var deletealertreList = Utility.objToPluckArray(
                    deletealertres['data'], 'TABLE_NAME');
                tableChailDelete = Utility.objToPluckArray(
                    deletealertres['data'], 'TABLE_NAME');
                // print("deletealertreList:::::::::::::$deletealertreList");
                commonAlertDialog(
                  context: context,
                  content: ScrollConfiguration(
                    behavior: customScrollConfigBeh(context),
                    child: SingleChildScrollView(
                      controller: ScrollController(),
                      physics: AlwaysScrollableScrollPhysics(),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Are you sure to delete all table data for  $tableName?',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 10),
                            Text(
                                'Please note that dependent data will also be deleted from the tables mentioned below -'),
                            for (int i = 0; i < deletealertreList.length; i++)
                              Padding(
                                padding: EdgeInsets.only(bottom: 5.0, top: 10),
                                child: Text(
                                  deletealertreList[i].toString(),
                                ),
                              ),
                            SizedBox(height: 10),
                            Divider(),
                          ]),
                    ),
                  ),
                  actions: [
                    SizedBox(
                      height: 35,
                      child: CommonElevatedButton(
                          backgroundColor: white,
                          foregroundColor: black,
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Cancel")),
                    ),
                    SizedBox(
                      height: 35,
                      child: CommonElevatedButton(
                          backgroundColor: red50,
                          foregroundColor: black,
                          onPressed: () async {
                            var deleteresponce = await ref
                                .read(serviceProvider)
                                .deleteDataByTbleID(db, "$tableName",/*headerList[idIndex]*/ priKey==null?'':priKey,idlist, tableChailDelete,
                                    qry: dataController.text);
                            if (!Utility.checkEmpty(deleteresponce) &&
                                !Utility.checkEmpty(deleteresponce['status']) &&
                                !Utility.checkEmpty(deleteresponce['status'])) {
                              showCustomToast(
                                  fToast,
                                  deleteresponce['status'] == 'success'
                                      ? true
                                      : false,
                                  deleteresponce['msg']);
                            }

                            Map<String, dynamic> cFilter = {
                              "date": picDateRange ?? "",
                              "id": searchconr.text,
                              "take": dropDownValue,
                              "skip":
                                  ((currentPage - 1) * int.parse(dropDownValue))
                            };
                            Map pqrsponce = preaperQuery(
                                tb: tableName ?? "",
                                filter: cFilter,
                                currentQry: dataController.text);
                            var query = pqrsponce['qry'];
                            var queryFilter = pqrsponce['fqry'];
                            var deleteresponcedata = await ref
                                .read(rowByTableDataServiceProvider)
                                .getDataRowByTable(
                                    tableName: tableName,
                                    filter: cFilter,
                                    dbNAme: db,
                                    query: "$query",
                                    fquery: queryFilter);
                            if (!Utility.checkEmpty(deleteresponcedata))
                              tableBodyChange(deleteresponcedata);
                            Navigator.pop(context);
                          },
                          child: Text("Delete")),
                    ),
                  ],
                );
              }
              else {
                tableChailDelete=[];
                commonAlertDialog(
                  context: context,
                  content: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Are you sure to delete all table data for  $tableName?',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ]),
                  actions: [
                    SizedBox(
                      height: 35,
                      child: CommonElevatedButton(
                          backgroundColor: white,
                          foregroundColor: black,
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Cancel")),
                    ),
                    SizedBox(
                      height: 35,
                      child: CommonElevatedButton(
                          backgroundColor: red50,
                          foregroundColor: black,
                          onPressed: () async {
                            var deleteresponce = await ref
                                .read(serviceProvider)
                                .deleteDataByTbleID(db, "$tableName", priKey==null?'':priKey/* headerList[idIndex]*/,idlist, tableChailDelete,
                                    qry: dataController.text);
                            if (!Utility.checkEmpty(deleteresponce) &&
                                !Utility.checkEmpty(deleteresponce['status']) &&
                                !Utility.checkEmpty(deleteresponce['status'])) {
                              showCustomToast(
                                  fToast,
                                  deleteresponce['status'] == 'success'
                                      ? true
                                      : false,
                                  deleteresponce['msg']);
                            }
                            Map<String, dynamic> cFilter = {
                              "date": picDateRange ?? "",
                              "id": searchconr.text,
                              "take": dropDownValue,
                              "skip":
                                  ((currentPage - 1) * int.parse(dropDownValue))
                            };
                            Map pqrsponce = preaperQuery(
                                tb: tableName ?? "",
                                filter: cFilter,
                                currentQry: dataController.text);
                            var query = pqrsponce['qry'];
                            var queryFilter = pqrsponce['fqry'];
                            var deleteresponcedata = await ref
                                .read(rowByTableDataServiceProvider)
                                .getDataRowByTable(
                                    tableName: tableName,
                                    filter: cFilter,
                                    dbNAme: db,
                                    query: "$query",
                                    fquery: queryFilter);
                            if (!Utility.checkEmpty(deleteresponcedata))
                              tableBodyChange(deleteresponcedata);
                            Navigator.pop(context);
                          },
                          child: Text("Delete")),
                    ),
                  ],
                );
              }
         /*   }else{
        showCustomToast(fToast, false, 'Primary Id not found');
        }*/
        },
      child: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
              color: red50, borderRadius: BorderRadius.circular(cBorderRadius)),
          child:
              Icon(showDelete ? Icons.delete_outline_outlined : Icons.delete)),
    );

  }

  Column _queryResultContainer(BuildContext context) {
    return Column(
      children: [
        Container(
          constraints: BoxConstraints(maxHeight: 180),
          decoration: BoxDecoration(
            color: myResponce!['status'] != "Success" ? red50 : green50,
            border: Border.all(color: black12),
            borderRadius: BorderRadius.circular(cBorderRadius),
          ),
          padding: EdgeInsets.all(12),
          width: MediaQuery.of(context).size.width,
          child: ScrollConfiguration(
            behavior: customScrollConfigBeh(context),
            child: SingleChildScrollView(
              controller: ScrollController(),
              physics: AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${myResponce!['status']}",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      if (myResponce['status'] == "Success")

                      !isShowSaveBtn? CommonElevatedButton(
                            onPressed: () async {
                              saveNameCon.clear();
                              commonAlertDialog(
                                  context: context,
                                  content: QuerySaveDilog(saveNameCon: saveNameCon),
                                  actions: [
                                    CommonElevatedButton(
                                        backgroundColor: white,
                                        foregroundColor: black,
                                        onPressed: () {
                                          Navigator.pop(context);
                                          saveNameCon.clear();
                                        },
                                        child: Text("Cancel")),
                                    CommonElevatedButton(
                                        onPressed:() async {
                                          if(saveNameCon.text.isEmpty){
                                            showCustomToast(
                                                fToast, false, 'Please enter the Save Query name');
                                          }else{
                                          final _userPreferenceService =
                                              UserPreferences();
                                          String savedQuery =
                                              await _userPreferenceService
                                                  .getQueryList();
                                          //  print('ddd$savedQuery');
                                          Map<String, dynamic> queryList = {};
                                          queryList[saveNameCon.text] =
                                              myResponce['query'].toString();
                                          if (savedQuery.isNotEmpty) {
                                            Map<String, dynamic> dara =
                                                json.decode(savedQuery);
                                            queryList.addAll(dara);
                                          }
                                          String data = json.encode(queryList);
                                          _userPreferenceService
                                              .saveQueryList(data);
                                          showCustomToast(
                                              fToast, true, 'Query Saved');
                                          Navigator.pop(context);
                                          var queryListData =
                                              await _userPreferenceService
                                                  .getQueryList();
                                          if (!Utility.checkEmpty(
                                              queryListData)) {
                                            savedQueryMap['Select Query'] =
                                                await _userPreferenceService
                                                    .saveStateQuery(query);
                                            var newSavedQuerryMap =
                                                json.decode(queryListData);
                                            savedQueryMap
                                                .addAll(newSavedQuerryMap);
                                          }
                                        }
                                          checkSaveQuery();
                                          },
                                        child: Text('Save'))
                                  ]
                                  //{'Select Query':'Select Query',"pos basket":"Select * from pos_basket LIMIT 10 OFFSET 0","login user":"Select * from login_user LIMIT 10 OFFSET 0"}
                                  );
                            },
                            child: Text('Save')):SizedBox()
                    ],
                  ),
                  Divider(
                      color: myResponce!['status'] != "Success" ? red : green,
                      thickness: 2),
                  SizedBox(height: 5),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text("${myResponce!['query']}")),
                      SizedBox(width: 10),
                      ElevatedButton(
                          onPressed: () async {
                            ref.read(isQueryEdit.state).state = true;
                            final _userPreferenceService = UserPreferences();
                            var queryListData =
                                await _userPreferenceService.getQueryList();
                            if (!Utility.checkEmpty(queryListData)) {
                              savedQueryMap['Select Query'] =
                                  await _userPreferenceService
                                      .saveStateQuery(query);

                              var newSavedQuerryMap =
                                  json.decode(queryListData);
                              savedQueryMap.addAll(newSavedQuerryMap);
                            }
                            selectSaveQuery = false;
                          },
                          child: Text("Edit"))
                    ],
                  ),
                  myResponce!['status'] != "Success"
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            Text("MySQL ${myResponce!['status']}:",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w600)),
                            SizedBox(height: 5),
                            Text("${myResponce!['msg']}"),
                          ],
                        )
                      : SizedBox()
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _goButton({EdgeInsetsGeometry? margin}) {
    return Container(
      margin: margin,
      height: 50,
      width: 100,
      child: CommonElevatedButton(
          backgroundColor: green52,
          foregroundColor: black,
          onPressed: goButtonFunction,
          child: Text("Go".toUpperCase())),
    );
  }

  void goButtonFunction() async {
    sqlQueryResponce = null;
    if (!Utility.checkEmpty(dataController.text)) {
      // var res =await ref.read(rowByTableDataServiceProvider).getsqlBuilderExquisite(dbname: ref.read(commonDatabaseName.state).state,query: dataController.text);
      //todo querfilterchange to dynamic
      var queryFilter = "";
      var res = await ref.read(rowByTableDataServiceProvider).getDataRowByTable(
          tableName: tableName,
          filter: {"take": "", "skip": ""},
          dbNAme: widget.dbname,
          query: "${dataController.text}",
          fquery: queryFilter);
      // print(' queryres============   $res');
      if (!Utility.checkEmpty(res) &&
          res!['status'] == 'Success' /*&& !Utility.checkEmpty(res!['data'])*/)
        sqlQueryDataInit(res);
      sqlQueryResponce = res;
      ref.read(isQueryEdit.state).state = false;
      //   print(tableName??'');
      ref.read(appbarTitle.state).state = tableName ?? '';
    } else {
      showCustomToast(fToast, false, 'Please fill query field !');
    }
  }

  Widget _insertButton({EdgeInsets?margin}) {
    return Container(
      margin:margin ,
        height: 50,
        width: 100,
        child: CommonElevatedButton(
            backgroundColor: green52,
            foregroundColor: black,
            onPressed: Utility.checkEmpty(myResponce['schema'])
                ? null
                : () {
                    ref.read(commonTableName.state).state = tableName ?? '';
                    var editableObjs = ref.read(editableObj.state).state = [];
                    for (int i = 0; i < myResponce['schema'].length; i++) {
                      var data = myResponce['schema'][i];
                      editableObjs.add(EditableObject(
                          keys: data['Field'],
                          value: '',
                          type: data['Type'],
                          controler: TextEditingController(),
                          pKey: data['Key'],
                        extra:  data['Extra']
                      )
                      );
                    }
                    editableObjs.forEach((element) {});
                    ref.read(editRowId.state).state = -2;
                    setState(() {
                      isEdits = false;
                    });
                  },
            child: Text('Insert')));
  }

  Expanded tableView(BuildContext context, String table, String db) {
    return Expanded(
      child: Scrollbar(
        controller: controller2,
        thumbVisibility: true,
        child: ScrollConfiguration(
          behavior: customScrollConfigBeh(context),
          child: SingleChildScrollView(
            controller: controller2,
            scrollDirection: Axis.horizontal,
            child: ScrollConfiguration(
              behavior: customScrollConfigBeh(context),
              child: SingleChildScrollView(
                  controller: controller,
                  //padding: EdgeInsets.all(12),
                  child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        // decoration: BoxDecoration(border: Border.all()),
                        child: DataTable(
                          columnSpacing: 10,
                          sortColumnIndex: _currentSortColumn,
                          sortAscending: _isAscending,
                          decoration: BoxDecoration(
                            border: Border.all(color: black12, width: 2),
                            borderRadius: BorderRadius.circular(cBorderRadius),
                          ),
                          horizontalMargin: 12,
                          headingRowColor: MaterialStateProperty.all(blueGrey100),
                          columns: <DataColumn>[
                            DataColumn(
                              label: Text('#'),
                            ),
                            if (!deleteActive)
                              DataColumn(
                                label: SizedBox(
                                    height: 100,
                                    width: 80,
                                    child: Checkbox(
                                        value: isAllChecked,
                                        onChanged:valueList.length<=0?null: (valu) {
                                          // setState(() {
                                          for (int i = 0;
                                              i < checkBool.length;
                                              i++) {
                                            checkBool[i] = valu!;
                                          }
                                          isAllChecked = valu!;
                                          //   });
                                          setState(() {
                                            if (isAllChecked) {
                                              showDelete = true;
                                            } else {
                                              showDelete = false;
                                            }
                                          });
                                        })),
                              ),
                            if (!deleteActive)
                              DataColumn(
                                label: Text('Delete'),
                              ),
                            for (int j = 0; j < headerList.length; j++)
                              DataColumn(
                                  label: Text("${headerList[j]}"),
                                  onSort: deleteAllActive
                                      ? null
                                      : (columnIndex, _) async {
                                          _currentSortColumn = columnIndex;
                                          if (_isAscending) {
                                            _isAscending = false;
                                            Map<String, dynamic> cFilter = {
                                              "sort": {
                                                "key": '${headerList[j]}',
                                                "order": "DESC"
                                              },
                                              "date": picDateRange ?? "",
                                              "id": searchconr.text,
                                              "take": dropDownValue,
                                              "skip": ((currentPage - 1) *
                                                  int.parse(dropDownValue))
                                            };
                                            //Map<String,dynamic> cFilter = { "sort" : {"key": '${tableName}_Id', "order" :"DESC" },"take":"", "skip": "",};
                                            Map pqrsponce = preaperQuery(
                                                tb: tableName ?? "",
                                                filter: cFilter,
                                                currentQry: dataController.text);
                                            var query = pqrsponce['qry'];
                                            var queryFilter = pqrsponce['fqry'];
                                            var descRes = await ref
                                                .read(rowByTableDataServiceProvider)
                                                .getDataRowByTable(
                                                    tableName: tableName,
                                                    filter: cFilter,
                                                    dbNAme: widget.dbname,
                                                    query: query,
                                                    fquery: queryFilter);
                                            // print('des=========$descRes');
                                            if (!Utility.checkEmpty(descRes))
                                              tableBodyChange(descRes);
                                          } else {
                                            _isAscending = true;
                                            shortKey = '${headerList[j]}';
                                            // Map<String,dynamic> cFilter = {"date": picdaterange??"", "id": searchconr.text,"take":dropDownValue,"skip": ((currentPage-1) * int.parse(dropDownValue))};
                                            //Map<String,dynamic> cFilter = { "sort" : {"key": '${tableName}_Id', "order" :"ASC" },"take":"", "skip": "",};
                                            Map<String, dynamic> cFilter = {
                                              "sort": {
                                                "key": '${headerList[j]}',
                                                "order": "ASC"
                                              },
                                              "date": picDateRange ?? "",
                                              "id": searchconr.text,
                                              "take": dropDownValue,
                                              "skip": ((currentPage - 1) *
                                                  int.parse(dropDownValue))
                                            };
                                            Map pqrsponce = preaperQuery(
                                                tb: tableName ?? "",
                                                filter: cFilter,
                                                currentQry: dataController.text);
                                            var query = pqrsponce['qry'];
                                            var queryFilter = pqrsponce['fqry'];
                                            var ascRes = await ref
                                                .read(rowByTableDataServiceProvider)
                                                .getDataRowByTable(
                                                    tableName: tableName,
                                                    filter: cFilter,
                                                    dbNAme: widget.dbname,
                                                    query: query,
                                                    fquery: queryFilter);
                                            if (!Utility.checkEmpty(ascRes))
                                              tableBodyChange(ascRes);
                                          }
                                        }),
                            if (!deleteAllActive && query.toString().contains('*'))
                              DataColumn(
                                label: Padding(
                                  padding: const EdgeInsets.only(left: 40.0),
                                  child: Text('Edit'),
                                ),
                              ),
                          ],
                          rows: List<DataRow>.generate(
                            valueList.length, //data.length,
                            (int index) => DataRow(
                              color: MaterialStateProperty.resolveWith<Color?>(
                                  (Set<MaterialState> states) {
                                if (checkBool[index] == true) {
                                  return green50;
                                } else {
                                  if (states.contains(MaterialState.selected)) {
                                    return Theme.of(context)
                                        .colorScheme
                                        .primary
                                        .withOpacity(0.08);
                                  }
                                  // Even rows will have a grey color.
                                  if (index.isEven) {
                                    return Colors.grey.withOpacity(0.3);
                                  }
                                  return null;
                                }

                                // Use default value for other states and odd rows.
                              }),
                              cells: <DataCell>[
                                DataCell(Text((index + 1).toString())),
                                if (!deleteActive)
                                  DataCell(SizedBox(
                                      height: 100,
                                      width: 80,
                                      child: Checkbox(
                                          value: checkBool[index],
                                          onChanged: (value) {
                                            checkBool[index] = !checkBool[index];
                                            if (value!) {
                                              bool isalltrue = true;
                                              for (int i = 0;
                                                  i < checkBool.length;
                                                  i++) {
                                                if (!checkBool[i]) {
                                                  isalltrue = false;
                                                }
                                              }
                                              isAllChecked = isalltrue;
                                            } else {
                                              isAllChecked = false;
                                            }
                                            setState(() {
                                              if (checkBool.contains(true)) {
                                                showDelete = true;
                                              } else {
                                                showDelete = false;
                                              }
                                            });
                                          }))),
                                if (!deleteActive)
                                  DataCell(InkWell(
                                    hoverColor: transparent,
                                    onTap: () async {
                                      deleteAlertList = [];
                                      var idIndex = findIndexFromList(headerList);
                                      if (idIndex >= 0) {
                                      var deleteAlertres={};
                                      tableChailDelete = [];
                                        if(basketTblNmChain.toString().contains('$tableName')) {
                                          deleteAlertres = await ref
                                              .read(dataServiceProvider)
                                              .getdeletealert(
                                              dbname: db ?? "", tableName: tableName ?? "");
                                        }
                                        // var deleteAlertres = await ref
                                        //     .read(dataServiceProvider)
                                        //     .getdeletealert(
                                        //         dbname: db,
                                        //         tableName: tableName ?? "");
                                        // print("deleteAlerts::::::::::::$deleteAlertres");
                                        if (!Utility.checkEmpty(
                                            deleteAlertres['data'])) {
                                          deleteAlertList = Utility.objToPluckArray(
                                              deleteAlertres['data'], 'TABLE_NAME');
                                          tableChailDelete = Utility.objToPluckArray(
                                              deleteAlertres['data'], 'TABLE_NAME');
                                        }
                                        commonAlertDialog(
                                            context: context,
                                            content: ScrollConfiguration(
                                              behavior:
                                                  customScrollConfigBeh(context),
                                              child: SingleChildScrollView(
                                                controller: ScrollController(),
                                                child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      // List.generate(deletealertreList.length, (index) =>

                                                      Text(
                                                        'Are you sure to delete the data for $tableName?',
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.w600),
                                                      ),

                                                      SizedBox(height: 10),
                                                      if (deleteAlertList
                                                          .isNotEmpty)
                                                        Text(
                                                            'Please note that dependent data will also be deleted from the tables mentioned below -'),
                                                      if (deleteAlertList
                                                          .isNotEmpty)
                                                        for (int i = 0;
                                                            i <deleteAlertList .length;
                                                            i++)
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                        .only(
                                                                    bottom: 5.0,
                                                                    top: 10),
                                                            child: Text(
                                                              deleteAlertList[i]
                                                                  .toString(),
                                                            ),
                                                          ),
                                                      SizedBox(height: 10),
                                                      Divider(),
                                                    ]),
                                              ),
                                            ),
                                            actions: [
                                              SizedBox(
                                                height: 35,
                                                child: CommonElevatedButton(
                                                    backgroundColor: white,
                                                    foregroundColor: black,
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: Text("Cancel")),
                                              ),
                                              SizedBox(
                                                height: 35,
                                                child: CommonElevatedButton(
                                                    backgroundColor: red50,
                                                    foregroundColor: black,
                                                    onPressed: () async {
                                                      var deleteresponce = await ref
                                                          .read(serviceProvider)
                                                          .deleteDataByTbleID(
                                                              db, "$tableName",'${headerList[idIndex]}' ,[
                                                        valueList[index]
                                                            [headerList[idIndex]]
                                                      ], tableChailDelete);
                                                      //print("deletealertres:::::::::::::$deleteresponce");
                                                      if (!Utility.checkEmpty(
                                                              deleteresponce) &&
                                                          !Utility.checkEmpty(
                                                              deleteresponce[
                                                                  'status']) &&
                                                          !Utility.checkEmpty(
                                                              deleteresponce[
                                                                  'status'])) {
                                                        showCustomToast(
                                                            fToast,
                                                            deleteresponce[
                                                                        'status'] ==
                                                                    'success'
                                                                ? true
                                                                : false,
                                                            deleteresponce['msg']);
                                                      }
                                                      Map<String, dynamic> cFilter =
                                                          {
                                                        "date": picDateRange ?? "",
                                                        "id": searchconr.text,
                                                        "take": dropDownValue,
                                                        "skip": ((currentPage - 1) *
                                                            int.parse(
                                                                dropDownValue))
                                                      };
                                                      Map pqrsponce = preaperQuery(
                                                          tb: tableName ?? "",
                                                          filter: cFilter,
                                                          currentQry:
                                                              dataController.text);
                                                      var query = pqrsponce['qry'];
                                                      var queryFilter =
                                                          pqrsponce['fqry'];
                                                      var deleteresponcedata = await ref
                                                          .read(
                                                              rowByTableDataServiceProvider)
                                                          .getDataRowByTable(
                                                              tableName: tableName,
                                                              filter: cFilter,
                                                              dbNAme: db,
                                                              query: "$query",
                                                              fquery: queryFilter);
                                                      if (!Utility.checkEmpty(
                                                          deleteresponcedata))
                                                        tableBodyChange(
                                                            deleteresponcedata);
                                                      Navigator.pop(context);
                                                    },
                                                    child: Text("Delete")),
                                              ),
                                            ]);
                                      } else {
                                        showCustomToast(
                                            fToast, false, 'Primary Id not found');
                                      }
                                    },
                                    child: Container(
                                      height: 100,
                                      width: 80,
                                      alignment: Alignment.centerLeft,
                                      child: Icon(Icons.delete),
                                    ),
                                  )),
                                for (var data in valueList[index].entries)
                                  DataCell(Text(data.value.toString())),
                                if (!deleteAllActive &&
                                    query.toString().contains('*'))
                                  DataCell(SizedBox(
                                    height: 100,
                                    width: 100,
                                    child: InkWell(
                                        hoverColor: transparent,
                                        onTap: !query.toString().contains('*')
                                            ? null
                                            : () {
                                          var idIndex = findIndexFromList(headerList);
                                          if (idIndex >= 0){
                                                ref .read(commonTableName.state)
                                                    .state = tableName ?? '';
                                                var editableObjs = ref
                                                    .read(editableObj.state)
                                                    .state = [];
                                                var myNewList = valueList[index]
                                                    .entries
                                                    .map((e) => e.value)
                                                    .toList();
                                                for (int i = 0;
                                                    i < myResponce['schema'].length;
                                                    i++) {
                                                  var data =
                                                      myResponce['schema'][i];
                                                  var value = myNewList[i];
                                                  editableObjs.add(EditableObject(
                                                      keys: data['Field'],
                                                      value: value,
                                                      type: data['Type'],
                                                      controler:
                                                          TextEditingController(
                                                              text:
                                                                  value.toString()),
                                                      pKey: data['Key'],
                                                    extra: data['Extra']
                                                  ));
                                                }
                                                editableObjs.forEach((element) {});
                                                ref.read(editRowId.state).state =
                                                    index;
                                                setState(() {
                                                  isEdits = true;
                                                });}else{
                                            showCustomToast(
                                                fToast, false, 'Primary Id not found');
                                          }
                                              },
                                        child: Container(
                                            padding: EdgeInsets.all(12),
                                            child: Image.asset(
                                                'assets/icons/edit.png',
                                                height: 18,
                                                width: 18))),
                                  )),
                              ],
                            ),
                          ),
                        ),
                      ),
                       if(valueList.length<=0)
                        SizedBox(
                          height: MediaQuery.of(context).size.height*0.5,
                            width:MediaQuery.of(context).size.width*0.85,
                            child: NoDataFound())
                    ],
                  )),
            ),
          ),
        ),
      ),
    );
  }

  checkSaveQuery(){
    if(savedQueryMap.toString().contains(',')){
     setState(() {
       isShowSaveQuery=true;
     });
    }else{
      setState(() {
        isShowSaveQuery=false;
      });
    }
  }

  checkSaveBtn({required String containsValue}){
    if(savedQueryMap.toString().contains(containsValue)){
      setState(() {
        isShowSaveBtn=true   ;
      });
    }else{
      setState(() {
        isShowSaveBtn=false;
      });
    }
  }

  Map<String, dynamic> preaperQuery( {required String tb, Map? filter, required String currentQry}) {
    Map<String, dynamic> res = {};
    String query = "Select * from $tb";
    String qFilter = '';
    String sortFilter = '';
    String qLimitFilter = '';

    if (!Utility.checkEmpty(filter)) {
      // var primaryId = tb + '_Id';
      var primaryId = filter?['keyname'];
      // print(filter);
      if (!Utility.checkEmpty(filter?['id']) &&
          !Utility.checkEmpty(filter?['date']) &&
          !Utility.checkEmpty(filter?['date']['fromdate'])) {
        qFilter =
            " WHERE created_at > '${filter?['date']['fromdate']} 00:00:00' AND created_at < '${filter?['date']['todate']} 23:59:59' AND $primaryId = ${filter?['id']}";
      } else if (!Utility.checkEmpty(filter?['id'])) {
        qFilter = qFilter + ' WHERE $primaryId = ${filter?['id']}';
      } else if (!Utility.checkEmpty(filter?['date']) &&
          !Utility.checkEmpty(filter?['date']['fromdate'])) {
        qFilter = qFilter +
            " WHERE created_at > '${filter?['date']['fromdate']} 00:00:00' AND created_at < '${filter?['date']['todate']} 23:59:59'";
      }

      if (!Utility.checkEmpty(filter?['sort'])) {
        if (!Utility.checkEmpty(filter?['sort']['key']) &&
            !Utility.checkEmpty(filter?['sort']['order'])) {
          sortFilter = ' ORDER BY ' +
              filter?['sort']['key'] +
              " " +
              filter?['sort']['order'];
        }
      }

      if (!Utility.checkEmpty(filter?['take'])) {
        // limit = Utility.checkInt(filter['take']);
        qLimitFilter = ' LIMIT ${filter?['take']}';
      }

      if (!Utility.checkEmpty(filter?['skip'])) {
        // skip = Utility.checkInt(filter['skip']);
        qLimitFilter = qLimitFilter + ' OFFSET ${filter?['skip']}';
      }
    }
    if (!Utility.checkEmpty(currentQry)) {
      if (currentQry.toLowerCase().contains('from')) {
        var splitted = currentQry.toLowerCase().split('from');
        query = splitted[0] + "from $tb";
        // query = query + qFilter + qLimitFilter ;
      } else if (currentQry.toLowerCase().contains('show')) {
        // query = currentQry;
      }
    }
    if (!Utility.checkEmpty(sortFilter)) {
      res['qry'] = query + qFilter + sortFilter + qLimitFilter;
    } else {
      res['qry'] = query + qFilter + qLimitFilter;
    } // print('check lower case ${res['qry']}');
    if (!Utility.checkEmpty(res['qry'])) {
      // res['qry'] = res['qry'].toString().toLowerCase();
    }
    // print('check lower case ${res['qry']}');
    res['fqry'] = qFilter;
    if (!Utility.checkEmpty(res['fqry'])) {
      // res['fqry'] = res['fqry'].toString().toLowerCase();
    }
    return res;
  }

  void initializeTable(myResponce) {
    //print("initializeTable");

    isAllChecked = false;
    headerList.clear();
    valueList.clear();
    checkBool.clear();
    tableName = myResponce!['tbName'];
    //  headerList = myResponce['keys'];
    if (!Utility.checkEmpty(myResponce!['data'])) {
      if (myResponce!['data'].length > 0) {
        for (var i in myResponce!['data'][0].entries) {
          headerList.add(i.key);
        }
        for (Map entries in myResponce!['data']) {
          valueList.add(entries);
          checkBool.add(false);
        }
      }
      totalCount = myResponce['count'] ?? 0;
      totalPage = (totalCount / int.parse(dropDownValue)).floor();
      var remainder = totalCount % int.parse(dropDownValue);
      // print('remainder:   $remainder');
      // print('remainder2:   $totalPage');
      if (remainder > 0) {
        totalPage = totalPage + 1;
        //totalPage = totalPage + 1;
      }
    }
    //print("tableName:$tableName");
  }

  void tableBodyChange(myResponce) {
    isAllChecked = false;
    valueList.clear();
    checkBool.clear();
    if ( !Utility.checkEmpty(myResponce!['data'])&&myResponce!['data'].length > 0) {
      for (Map entries in myResponce!['data']) {
        valueList.add(entries);
        checkBool.add(false);
      }
    }
    totalCount = myResponce['count'] ?? 0;
    totalPage = (totalCount / int.parse(dropDownValue)).floor();
    // var remainder = (totalCount / int.parse(dropDownValue)).ceil();
    var remainder = (totalCount % int.parse(dropDownValue));
    if (remainder > 0) {
      totalPage = totalPage + 1;
    }
  }

  void sqlQueryDataInit(myResponce) {
    isAllChecked = false;
    headerList.clear();
    valueList.clear();
    checkBool.clear();
    // print(myResponce);
    tableName = myResponce!['tbName'];
    if (!Utility.checkEmpty(myResponce['data'])) {
      if (myResponce!['data'].length > 0) {
        for (var i in myResponce!['data'][0].entries) {
          headerList.add(i.key);
        }
        for (Map entries in myResponce!['data']) {
          valueList.add(entries);
          checkBool.add(false);
        }
        totalCount = myResponce['count'] ?? 0;
        totalPage = (totalCount / int.parse(dropDownValue)).floor();
        var remainder = (totalCount / int.parse(dropDownValue)).ceil();
        if (remainder > 0) {
          totalPage = totalPage + 1;
        }
      }
    }
  }

  findIndexFromList(List headerList) {
   // print('findIndexFromList:::::::');
    List cnvheaderList = [];
    for (var h in headerList) {
      cnvheaderList.add(h.toLowerCase());
    }
    if(findPRIFieldName(myResponce)!=null){
    String tbKey =  findPRIFieldName(myResponce)??'';
    int index = cnvheaderList.indexOf(tbKey.toLowerCase());
    return index;
    }
  }

  Future pickDateRange() async {
    MyFilterData? newDateRange = await showMyDateRangePicker(
      context: context,
      initialDateRange: dateRange,
      firstDate: DateTime(2019),
      lastDate: DateTime(DateTime.now().year + 1),
      isRange: true,
      isGAnalytics: true,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: black, // <-- SEE HERE
              onPrimary: white, // <-- SEE HERE
              onSurface: black, // <-- SEE HERE
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                backgroundColor: black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (newDateRange == null) return;
    if (newDateRange.dateTimeRange == null) {
      dateRange = DateTimeRange(
          start: DateTime.now().subtract(Duration(days: 0)),
          end: DateTime.now().subtract(Duration(days: 0)));
      return;
    }
    setState(() {
      dateRange = newDateRange.dateTimeRange ?? dateRange;
      dateRange = newDateRange.dateTimeRange!;
      String formatedstartdate =
          DateFormat('yyyy-MM-dd').format(dateRange.start);
      String formatedenddate = DateFormat('yyyy-MM-dd').format(dateRange.end);
      picDateRange = {"fromdate": formatedstartdate, "todate": formatedenddate};
      picRange = "$formatedstartdate - $formatedenddate";
      picDateRange = {"fromdate": formatedstartdate, "todate": formatedenddate};
    });
  }

  bool daysBetween(DateTime from, DateTime to) {
    // print("From : $from");
    // print("to : $to");
    from = DateTime(from.year, from.month, from.day);
    to = DateTime(to.year, to.month, to.day);
    var diff = to.difference(from).inDays;
    //print("diff : $diff");
    if (diff < -1)
      return true;
    else
      return false;
    //return (to.difference(from).inHours / 24).round();
  }
}

String? findPRIFieldName(var myResponce) {
  if(!Utility.checkEmpty(myResponce) && myResponce['schema'].toString().contains('PRI')){
    for(int i=0;i<myResponce['schema'].length;i++){
      if(myResponce['schema'][i]['Key']=='PRI'){
       // print('${myResponce['schema'][i]['Field']}');
        var findField="${myResponce['schema'][i]['Field']}";
        return findField;
      }
    }
  }
  var findField='-1';
  return findField;
}
bool checkPRIKey(var myResponce,List headerList,bool deleteActive) {
  if(!Utility.checkEmpty(myResponce) && myResponce['schema'].toString().contains('PRI')){
    for(int i=0;i<myResponce['schema'].length;i++){
      if(myResponce['schema'][i]['Key']=='PRI'){
      //  print('${myResponce['schema'][i]['Field']}');
        var checkVal=headerList.toString().toLowerCase();
        var key=myResponce['schema'][i]['Field'].toString().toLowerCase();
        if(checkVal.contains('$key')){
          deleteActive=false;
        }else{
          deleteActive=true;
        }
      }
    }
  }
  return deleteActive;
}

class QuerySaveDilog extends StatelessWidget {
   QuerySaveDilog({
    super.key,
    required this.saveNameCon,
  });

  final TextEditingController saveNameCon;
   final  _formQuerySaveDilogKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formQuerySaveDilogKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          commonText(
              data: 'Query label',
              fontWeight: FontWeight.w600),
          SizedBox(height: 10),
          commonText(
              data:
                  'This label helps to find queries',
              fontSize: 14),
          SizedBox(height: 10),
          Container(
            // width: 180,
            child: TextFormField(
          //     validator: (value) {
          // if (_formKey.currentState.isNull){
          // return 'Enter a valid email!';
          // }
          // },
              onChanged: (value){
                // setState(() {
                //   if(value.isNotEmpty){
                //     // saveActive=false;
                //   }
                //
                // });
              },
                decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(
                            horizontal: 10),
                    border: OutlineInputBorder(),
                    hintText: 'Enter query label'),
                controller: saveNameCon),
          ),
        ],
      ),
    );
  }
}
