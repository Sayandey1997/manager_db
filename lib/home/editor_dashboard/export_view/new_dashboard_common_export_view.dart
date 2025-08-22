import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_radio.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_switch.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import 'package:sqlparser/sqlparser.dart' as sql;

enum OptionType { quick, custom }
class NewDashboardCommonExportView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;
  const NewDashboardCommonExportView({super.key, this.onGoTap});

  @override
  State<NewDashboardCommonExportView> createState() => _NewDashboardCommonExportViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonExportViewState extends State<NewDashboardCommonExportView> {
  /*List<String> formatSets = [
    'SQL',
    'CSV',
    'JSON'
  ];*/
  List<String> formatSets = [
    'SQL'
  ];
  List<String> functionDumpingData = [
    'INSERT',
    'UPDATE',
    'REPLACE'
  ];
  List<String> outputCompatibilityData = [
    'NONE', 'ANSI', 'DB2','MAXDB','MYSQL323','MYSQL40','MYSQL','ORACLE','TRADITIONAL'
  ];
  List<String> compressionData = [
    'NONE', 'zipped', 'gzipped'
  ];
  List<String> charSetOfFile = [
    'iso-8859-6',
    'iso-8859-7',
    'iso-8859-8',
    'iso-8859-9',
    'iso-8859-10',
    'iso-8859-11',
    'iso-8859-12',
    'iso-8859-13',
    'iso-8859-14',
    'iso-8859-15',
    'windows-1250',
    'windows-1251',
    'windows-1252',
    'windows-1256',
    'windows-1257',
    'koit-8r',
    'utf-8',
  ];
  ValueNotifier<String> selectedFormatSetsList = ValueNotifier<String>("SQL");
  final TextEditingController _formatController = TextEditingController();
  final TextEditingController _noOfRowsController = TextEditingController();
  final TextEditingController _rowBeginAtController = TextEditingController();
  final TextEditingController _functionDumpingDataController = TextEditingController();
  final TextEditingController _outputCompatibilityController = TextEditingController();
  final TextEditingController _compressionController = TextEditingController();
  final TextEditingController _charSetFileController = TextEditingController();

  final ValueNotifier<bool> renameExportSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> useLockSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> futureExportSwitch = ValueNotifier<bool>(true);
  final ValueNotifier<bool> displayCommentSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> timeStampSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> encloseExportSwitch = ValueNotifier<bool>(true);
  final ValueNotifier<bool> disableForeignSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> exportMetadataSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> exportViewSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> addDropSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> addCreateSwitch = ValueNotifier<bool>(true);
  final ValueNotifier<bool> notExistsSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> autoIncrementSwitch = ValueNotifier<bool>(true);
  final ValueNotifier<bool> addCreateViewSwitch = ValueNotifier<bool>(true);

  final ValueNotifier<bool> simpleViewSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> currentUserSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> replaceViewSwitch = ValueNotifier<bool>(false);

  final ValueNotifier<bool> createProcedureSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> createTriggerSwitch = ValueNotifier<bool>(true);
  final ValueNotifier<bool> encloseTableSwitch = ValueNotifier<bool>(true);

  final ValueNotifier<bool> truncateTableSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> insertDelaySwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> insertIgnoreSwitch = ValueNotifier<bool>(false);

  ValueNotifier<bool> dumpBinarySwitch = ValueNotifier<bool>(true);
  final ValueNotifier<bool> dumpTimeStampSwitch = ValueNotifier<bool>(true);


  final ValueNotifier<String> _exportMethodOption = ValueNotifier<String>("Quick - display only the minimal options");
  final ValueNotifier<String> _selectedRowOption = ValueNotifier<String>("Dump all rows");
  final ValueNotifier<String> _selectedOutputOption = ValueNotifier<String>("Save Output to a file");
  final ValueNotifier<String> _selectedStructureData = ValueNotifier<String>("Structure and data");
  final ValueNotifier<String> _selectedSyntaxData = ValueNotifier<String>("both of the above");

  final ValueNotifier<int> _maxLengthQuery = ValueNotifier<int>(5000);

  late HomeBloc homeBloc;

  @override
  void initState() {
    super.initState();
    _formatController.text = "SQL";
    _noOfRowsController.text=Constants.totalRows;
    _rowBeginAtController.text="0";
    _functionDumpingDataController.text="INSERT";
    _outputCompatibilityController.text="NONE";
    _compressionController.text="NONE";
    _charSetFileController.text="utf-8";
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
  }

  void _increment() {
    if(_maxLengthQuery.value<5000){
      _maxLengthQuery.value++;
    }
  }

  void _decrement() {
    if (_maxLengthQuery.value > 0){
      _maxLengthQuery.value--;

    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
        buildWhen: (previous, current) => previous.browseDataMap != current.browseDataMap,
      builder: (context,state) {
          if(state.browseDataMap!=null && state.browseDataMap.isNotEmpty && state.browseDataMap[Constants.tableId]!=null){
            _noOfRowsController.text=Constants.totalRows;
          }
        return Container(
            decoration: BoxDecoration(
              color: AppThemes.color5,
            ),
            height: double.infinity,
            width: double.infinity,
            child: ScrollConfiguration(
              behavior: MyCustomScrollBehavior(),
              child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Container(
                          width: MediaQuery.sizeOf(context).width-Constants.editorLeftPanelWidth,
                          decoration: BoxDecoration(
                            color: AppThemes.color1,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left:12,right:12.0, top:9,bottom: 9),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: RText(
                                    text: "Exporting rows from \"${Constants.tableName}\" table",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 1),
                      fileToExportView(),
                      formatView(),
                      rowView(),

                      ValueListenableBuilder<String>(
                        valueListenable: _exportMethodOption,
                        builder: (context, selectionOptions, child) {
                          return Visibility(
                            visible: selectionOptions=="Custom - display all possible options",
                            child: Column(
                              children: [
                                outputView(),
                                formatSpecificOptionView(),
                              ],
                            )
                          );
                        }
                      ),

                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10,top:20,bottom:20.0),
                          child:  SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                SizedBox(width: 5,),
                                BlocBuilder<HomeBloc, HomeState>(
                                    buildWhen: (previous, current) =>
                                    previous.isExportLoading != current.isExportLoading ,
                                    builder: (context, state) {
                                      final isLoading = state.isExportLoading ?? false;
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
                                          text: "Export",
                                          height: 31,
                                          width: 78,
                                          bgColor:  isHovered?AppThemes.blueHoverColor:AppThemes.appBlueColor,
                                          borderRadius: 4.0,
                                          isIconSvg: false,
                                          svgIconLeft: Padding(
                                            padding: const EdgeInsets.only(left:5.0),
                                            child: RSVGIcon(
                                              imageName: "contact_plus",
                                              imagePath: "svg",
                                              color:AppThemes.notificationCountColor,
                                              height: 15,
                                              width: 15,
                                            ),
                                          ),
                                          textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                              fontWeight: FontWeight.w400,
                                            color:AppThemes.notificationCountColor,
                                          ),
                                          onPressed: () {
                                            if(_formatController.text.toLowerCase()=="sql"){
                                              homeBloc.add(ExportTableEvent(
                                                  params: {
                                                    "inputData": {
                                                      "db_name": Constants.dbName,
                                                      "tableName": Constants.tableName,
                                                      "format": _formatController.text.toLowerCase(),
                                                      "compress": false
                                                    }

                                                  }
                                              ));
                                            }
                                            else{
                                              showToastMessage(context, false, "Only SQL format is supported");
                                            }

                                          },
                                        );
                                      }
                                    );
                                  }
                                ),
                                SizedBox(width: 16,),
                              ],
                            ),
                          ),
                        ),
                      )

                    ],
                  )
              ),
            )
        );
      }
    );
  }
  Widget fileToExportView() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppThemes.color5,
        borderRadius: BorderRadius.circular(0),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left:16,right:16.0,top:15.0),
              child: RText(
                text: "Export Method:",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    color: AppThemes.color9,
                ),
              ),
            ),
            ValueListenableBuilder<String>(
                valueListenable: _exportMethodOption,
                builder: (context,selectedOptions,child){
                  return Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16.0, top: 15.0),
                      child: RRadio(title: "Quick - display only the minimal options",
                          selectedOption: _exportMethodOption,
                          textStyle: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w400),
                          checkColor: AppThemes.appBlueColor,
                          selectedBorderColor:AppThemes.color9,
                          unSelectedBorderColor: AppThemes.color8,
                          width: 16,
                          height: 16,
                          radioBorderWidth: 2,
                          titleGap: 10,
                          boxShape: BoxShape.circle,
                          borderRadius: BorderRadius.circular(4),
                          textColor: selectedOptions=="Quick - display only the minimal options"?AppThemes.color9:AppThemes.color8,
                      )
                  );
                }
            ),
            /*ValueListenableBuilder<String>(
                valueListenable: _exportMethodOption,
                builder: (context,selectedOptions,child){
                  return Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16.0, top: 14.0,bottom: 15.0),
                      child: IgnorePointer( // disables interaction
                        ignoring: true,
                        child: RRadio(title: "Custom - display all possible options",
                          selectedOption: _exportMethodOption,
                          textStyle: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w400),
                          checkColor: AppThemes.appBlueColor,
                          selectedBorderColor:AppThemes.color9,
                          unSelectedBorderColor: AppThemes.color8,
                          width: 16,
                          height: 16,
                          radioBorderWidth: 2,
                          titleGap: 10,
                          boxShape: BoxShape.circle,
                          borderRadius: BorderRadius.circular(4),
                          textColor: selectedOptions=="Custom - display all possible options"?AppThemes.color9:AppThemes.color8,
                        ),
                      )
                  );
                }
            ),*/
          ],
        ),
      ),
    );
  }
  Widget formatView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:22.0,bottom: 10.0),
                child: RText(
                  text: "Format:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-32)/2,
          padding: const EdgeInsets.only(left: 16.0,bottom: 15.0),
          child: RPopupMenuButton(
            tooltip: "",
            constraints: BoxConstraints.tightFor(width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-64)/2),
            padding: EdgeInsets.zero,
            backgroundColor: AppThemes.canvasBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.0),
              side: BorderSide(
                color: AppThemes.color4, width: 0.8,
              ),
            ),
            children: List.generate(formatSets.length, (idx) {
              final item = formatSets[idx];
              return ValueListenableBuilder<String>(
                  valueListenable: selectedFormatSetsList,
                  builder: (context, _selectedFormatSetsList, child) {
                    final isSelected = item == _selectedFormatSetsList;
                    return Container(
                      width: double.infinity,
                      color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      child: ScrollConfiguration(
                        behavior: MyCustomScrollBehavior(),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              Text(
                                item,
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
              );
            }),
            onTap: List.generate(formatSets.length, (selectedIndex) {
              final item = formatSets[selectedIndex];
              return () {
                _formatController.text=item;
                selectedFormatSetsList.value= item;
              };
            }),
            child: HoverBuilder(
                builder: (isHovered) {
                  return IgnorePointer(
                      ignoring: true,
                      child: RInputText(
                        readOnly: true,
                        maxLines: 1,
                        isDense: true,
                        controller:_formatController,
                        labelText: '',
                        isEndContainerShow: true,
                        height: 30,
                        width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                        isValidationRequired: false,
                        contentPadding: const EdgeInsets.only(
                            left: 10.0, top: 4.0, right: 0, bottom: 4),
                        enabled: true,
                        color: AppThemes.color9,
                        cursorColor: AppThemes.color9,
                        bgColor: AppThemes.canvasBg,
                        textFieldDecorationFilled:true,
                        hintTextColor: AppThemes.color8,
                        borderColor:  isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                        focusColor: AppThemes.color4,
                        borderType: BorderType.Default,
                        isSetting: true,
                        fontSize: 14,
                        verticalGap: 14,
                        cornerRadius: 4,
                        hintTextString: "",
                        borderWidth: 1,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Text,
                        isDropDownShow: true,
                        inputTextSuffixShow: false,
                        suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(left: 0.0, right: 10.0),
                          child: InkWell(
                            onTap:(){

                            },
                            child: RSVGIcon(
                              imageName: "arrow_down",
                              imagePath: "svg",
                              height: 16.0,
                              width: 16.0,
                              color:AppThemes.color9,
                            ),
                          ),
                        ),
                        onChange: (val) {

                        },
                        onTab: (){

                        },
                      )
                  );
                }
            ),
          ),
        ),

      ],
    );
  }

  Widget rowView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:22.0,bottom: 10.0),
                child: RText(
                  text: "Rows:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppThemes.color5,
            borderRadius: BorderRadius.circular(0),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ValueListenableBuilder<String>(
                    valueListenable: _selectedRowOption,
                    builder: (context,selectedOptions,child){
                    return Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16.0, top: 15.0),
                      child: RRadio(title: "Dump all rows",
                        selectedOption: _selectedRowOption,
                        textStyle: TextStyleTypography.typoNormalStyle14
                            .copyWith(fontWeight: FontWeight.w400),
                          checkColor: AppThemes.appBlueColor,
                          selectedBorderColor:AppThemes.color9,
                          unSelectedBorderColor: AppThemes.color8,
                          width: 16,
                          height: 16,
                          radioBorderWidth: 2,
                          titleGap: 10,
                          boxShape: BoxShape.circle,
                          borderRadius: BorderRadius.circular(4),
                        textColor: selectedOptions=="Dump all rows"?AppThemes.color9:AppThemes.color8
                      )
                    );
                  }
                ),
                /*ValueListenableBuilder<String>(
                  valueListenable: _selectedRowOption,
                  builder: (context,selectedOptions,child){
                    return Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16.0, top: 14.0,bottom: 15.0),
                      child: IgnorePointer( // disables interaction
                        ignoring: true,
                        child: RRadio(title: "Dump Some row(s)",
                          selectedOption: _selectedRowOption,
                          textStyle: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w400),
                          checkColor: AppThemes.appBlueColor,
                          selectedBorderColor:AppThemes.color9,
                          unSelectedBorderColor: AppThemes.color8,
                          width: 16,
                          height: 16,
                          radioBorderWidth: 2,
                          titleGap: 10,
                          boxShape: BoxShape.circle,
                          borderRadius: BorderRadius.circular(4),
                          textColor: selectedOptions=="Dump Some row(s)"?AppThemes.color9:AppThemes.color8,
                        ),
                      )
                    );
                  }
                ),*/
                SizedBox(height: 20,),
                Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left:16,right:16.0),
                                child: RText(
                                  text: "Number of Rows",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color: AppThemes.color9
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ValueListenableBuilder<String>(
                            valueListenable: _selectedRowOption,
                            builder: (context,selectedOptions,child){
                              return  Container(
                                width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-32)/2,
                                padding: const EdgeInsets.only(left:16.0,top:10.0,bottom:0.0),
                                child: HoverBuilder(
                                    builder: (isHovered) {
                                      return RInputText(
                                        controller: _noOfRowsController,
                                        labelText: '',
                                        maxLines: 1,
                                        isDense: false,
                                        isEndContainerShow: true,
                                        readOnly: selectedOptions=="Dump all rows"?true:false,
                                        height: 30,
                                        contentPadding: const EdgeInsets.only(
                                            left: 10.0, top: 4.0, right: 10, bottom: 4),
                                        enabled: true,
                                        textColor: AppThemes.color9,
                                        cursorColor: AppThemes.color9,
                                        bgColor: selectedOptions=="Dump all rows"?AppThemes.color6:AppThemes.canvasBg,
                                        textFieldDecorationFilled:true,
                                        hintTextColor: AppThemes.color8,
                                        borderColor: isHovered?AppThemes.blueHoverColor:ColorConstants.transparent,
                                        borderType: BorderType.Default,
                                        isSetting: true,
                                        fontSize: 14,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "",
                                        borderWidth: 1,
                                        maxLength: 200,
                                        fontWeight: FontWeight.w400,
                                        inputType: InputType.Number,
                                        isDropDownShow: true,
                                        inputTextSuffixShow: false,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        onChange: (String value) async {},
                                      );
                                    }
                                ),
                              );
                            }
                        ),
                      ],
                    ),
                    SizedBox(width: 16,),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left:16,right:16.0),
                                child: RText(
                                  text: "Row to begin at:",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color: AppThemes.color9
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ValueListenableBuilder<String>(
                            valueListenable: _selectedRowOption,
                            builder: (context,selectedOptions,child){
                              return  Container(
                                width: (MediaQuery.sizeOf(context).width-leftPanelWidth.value-32)/2,
                                padding: const EdgeInsets.only(left:16.0,top:10.0,bottom:0.0),
                                child: HoverBuilder(
                                    builder: (isHovered) {
                                      return RInputText(
                                        controller: _rowBeginAtController,
                                        labelText: '',
                                        maxLines: 1,
                                        isDense: false,
                                        readOnly: selectedOptions=="Dump all rows"?true:false,
                                        isEndContainerShow: true,
                                        height: 30,
                                        contentPadding: const EdgeInsets.only(
                                            left: 10.0, top: 4.0, right: 10, bottom: 4),
                                        enabled: true,
                                        textColor: AppThemes.color9,
                                        cursorColor: AppThemes.color9,
                                        bgColor: selectedOptions=="Dump all rows"?AppThemes.color6:AppThemes.canvasBg,
                                        textFieldDecorationFilled:true,
                                        hintTextColor: AppThemes.color8,
                                        borderColor: isHovered?AppThemes.blueHoverColor:ColorConstants.transparent,
                                        borderType: BorderType.Default,
                                        isSetting: true,
                                        fontSize: 14,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "",
                                        borderWidth: 1,
                                        fontWeight: FontWeight.w400,
                                        inputType: InputType.Number,
                                        maxLength: 200,
                                        isDropDownShow: true,
                                        inputTextSuffixShow: false,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        onChange: (String value) async {},
                                      );
                                    }
                                ),
                              );
                            }
                        )
                      ],
                    ),

                  ],
                ),

              ],
            ),
          ),
        )
      ],
    );
  }
  Widget outputView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:22.0,bottom: 10.0),
                child: RText(
                  text: "Output:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppThemes.color5,
            borderRadius: BorderRadius.circular(0),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:14.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: renameExportSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                renameExportSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<bool>(
                              valueListenable: renameExportSwitch,
                              builder: (context, value, child) {
                              return RText(
                                text: "Rename Exported databases/tables/columns",
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                    color: value?AppThemes.color9:AppThemes.color8
                                ),
                              );
                            }
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: useLockSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                useLockSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<bool>(
                              valueListenable: useLockSwitch,
                              builder: (context, value, child) {
                                return RText(
                                  text: "Use LOCK TABLES statement",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: value?AppThemes.color9:AppThemes.color8
                                  ),
                                );
                              }
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                ValueListenableBuilder<String>(
                    valueListenable: _selectedOutputOption,
                    builder: (context,selectedOptions,child){
                      return Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16.0, top: 15.0),
                          child: RRadio(title: "View output as text",
                              selectedOption: _selectedOutputOption,
                              textStyle: TextStyleTypography.typoNormalStyle14
                                  .copyWith(fontWeight: FontWeight.w400),
                              checkColor: AppThemes.appBlueColor,
                              selectedBorderColor:AppThemes.color9,
                              unSelectedBorderColor: AppThemes.color8,
                              width: 16,
                              height: 16,
                              radioBorderWidth: 2,
                              titleGap: 10,
                              boxShape: BoxShape.circle,
                              borderRadius: BorderRadius.circular(4),
                              textColor: selectedOptions=="View output as text"?AppThemes.color9:AppThemes.color8
                          )
                      );
                    }
                ),
                ValueListenableBuilder<String>(
                    valueListenable: _selectedOutputOption,
                    builder: (context,selectedOptions,child){
                      return Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16.0, top: 15.0),
                          child: RRadio(title: "Save Output to a file",
                            selectedOption: _selectedOutputOption,
                            textStyle: TextStyleTypography.typoNormalStyle14
                                .copyWith(fontWeight: FontWeight.w400),
                            checkColor: AppThemes.appBlueColor,
                            selectedBorderColor:AppThemes.color9,
                            unSelectedBorderColor: AppThemes.color8,
                            width: 16,
                            height: 16,
                            radioBorderWidth: 2,
                            titleGap: 10,
                            boxShape: BoxShape.circle,
                            borderRadius: BorderRadius.circular(4),
                            textColor: selectedOptions=="Save Output to a file"?AppThemes.color9:AppThemes.color8,
                          )
                      );
                    }
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16.0, top: 23.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      RText(
                        text: "File name template",
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppThemes.color9
                        ),
                      ),
                      Padding(
                          padding: const EdgeInsets.only(left: 8.0, right: 14.0),
                          child: InkWell(
                            onHover: (hovered) {
                            },
                            child: RSVGIcon(
                                imageName: "information",
                                imagePath: "svg",
                                width: 12,
                                height: 12,
                                color: AppThemes.color9
                            ),
                          )
                      ),
                      HoverBuilder(
                        builder: (isHovered) {
                          return RInputText(
                            readOnly: false,
                            maxLines: 1,
                            isDense: false,
                            labelText: '',
                            isEndContainerShow: true,
                            height: 25,
                            width: 228,
                            isValidationRequired: false,
                            contentPadding: const EdgeInsets.only(
                                left: 10.0, top: 4.0, right: 10, bottom: 4),
                            enabled: true,
                            textColor: AppThemes.color9,
                            cursorColor: AppThemes.color9,
                            bgColor: AppThemes.canvasBg,
                            textFieldDecorationFilled:true,
                            hintTextColor: AppThemes.color8,
                            borderColor: isHovered?AppThemes.blueHoverColor:ColorConstants.transparent,
                            borderType: BorderType.Default,
                            isSetting: true,
                            fontSize: 12,
                            verticalGap: 14,
                            cornerRadius: 4,
                            borderWidth: 1,
                            fontWeight: FontWeight.w400,
                            inputType: InputType.Text,
                            isDropDownShow: true,
                            inputTextSuffixShow: false,
                            hintTextString: "@TABLE@",
                            onChange: (val) {

                            },
                            onTab: (){

                            },
                          );
                        }
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left:14,right:16.0,),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top:2.0),
                              child: ValueListenableBuilder<bool>(
                                valueListenable: futureExportSwitch,
                                builder: (context, value, child) {
                                  return RSwitch(
                                    height: 15,
                                    width: 29,
                                    value: value,
                                    activeTrackColor: AppThemes.appBlueColor,
                                    inactiveTrackColor: AppThemes.color4,
                                    activeColor: AppThemes.notificationCountColor,
                                    inactiveThumbColor: AppThemes.notificationCountColor,
                                    onChanged: (bool newValue) {
                                      futureExportSwitch.value = newValue;
                                    },
                                  );
                                },
                              ),
                            ),
                            SizedBox(width: 10.0,),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ValueListenableBuilder<bool>(
                                    valueListenable: futureExportSwitch,
                                    builder: (context, value, child) {
                                      return RText(
                                        text: "Use this for future exports",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: value?AppThemes.color9:AppThemes.color8
                                        ),
                                      );
                                    }
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16.0, top: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      RText(
                        text: "Character set of the file:",
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppThemes.color9
                        ),
                      ),
                      SizedBox(width: 10,),
                      RPopupMenuButton(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 158),
                        padding: EdgeInsets.zero,
                        backgroundColor: AppThemes.canvasBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: BorderSide(
                            color: AppThemes.color4, width: 0.8,
                          ),
                        ),
                        children: List.generate(charSetOfFile.length, (idx) {
                          final item = charSetOfFile[idx];
                          //final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

                          return Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    Text(
                                      item,
                                      style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: AppThemes.color9
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        onTap: List.generate(charSetOfFile.length, (selectedIndex) {
                          final item = charSetOfFile[selectedIndex];
                          return () {
                            _charSetFileController.text = item;

                          };
                        }),
                        child: HoverBuilder(
                          builder: (isHovered) {
                            return IgnorePointer(
                                ignoring: true,
                                child: RInputText(
                                  readOnly: true,
                                  maxLines: 1,
                                  isDense: false,
                                  controller: _charSetFileController,
                                  labelText: '',
                                  isEndContainerShow: true,
                                  height: 25,
                                  width: 153,
                                  isValidationRequired: false,
                                  contentPadding: const EdgeInsets.only(
                                      left: 10.0, top: 4.0, right: 0, bottom: 4),
                                  enabled: true,
                                  textColor: AppThemes.color9,
                                  cursorColor: AppThemes.color9,
                                  bgColor: AppThemes.canvasBg,
                                  textFieldDecorationFilled:true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered?AppThemes.blueHoverColor:ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  isSetting: true,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "",
                                  borderWidth: 1,
                                  fontWeight: FontWeight.w400,
                                  inputType: InputType.Text,
                                  isDropDownShow: true,
                                  inputTextSuffixShow: false,
                                  suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                  suffixIcon: Padding(
                                    padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                    child: InkWell(
                                      onTap:(){

                                      },
                                      child: RSVGIcon(
                                        imageName: "arrow_down",
                                        imagePath: "svg",
                                        height: 16.0,
                                        width: 16.0,
                                        color: AppThemes.color9,
                                      ),
                                    ),
                                  ),
                                  onChange: (val) {

                                  },
                                  onTab: (){

                                  },
                                )
                            );
                          }
                        ),
                      )

                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16.0, top: 16.0, bottom: 14.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      RText(
                        text: "Compression",
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppThemes.color9
                        ),
                      ),
                      SizedBox(width: 10,),
                      RPopupMenuButton(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 132),
                        padding: EdgeInsets.zero,
                        backgroundColor: AppThemes.canvasBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                          side: BorderSide(
                            color: AppThemes.color4, width: 0.8,
                          ),
                        ),
                        children: List.generate(compressionData.length, (idx) {
                          final item = compressionData[idx];
                          //final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

                          return Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [

                                    Text(
                                      item,
                                      style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: AppThemes.color9
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        onTap: List.generate(compressionData.length, (selectedIndex) {
                          final item = compressionData[selectedIndex];
                          return () {
                            _compressionController.text = item;

                          };
                        }),
                        child: HoverBuilder(
                          builder: (isHovered) {
                            return IgnorePointer(
                                ignoring: true,
                                child: RInputText(
                                  readOnly: true,
                                  maxLines: 100,
                                  isDense: false,
                                  controller: _compressionController,
                                  labelText: '',
                                  isEndContainerShow: true,
                                  height: 25,
                                  width: 127,
                                  isValidationRequired: false,
                                  contentPadding: const EdgeInsets.only(
                                      left: 10.0, top: 4.0, right: 0, bottom: 4),
                                  enabled: true,
                                  textColor: AppThemes.color9,
                                  cursorColor: AppThemes.color9,
                                  bgColor: AppThemes.canvasBg,
                                  textFieldDecorationFilled:true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered?AppThemes.blueHoverColor:ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  isSetting: true,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "",
                                  borderWidth: 1,
                                  fontWeight: FontWeight.w400,
                                  inputType: InputType.Text,
                                  isDropDownShow: true,
                                  inputTextSuffixShow: false,
                                  suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                  suffixIcon: Padding(
                                    padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                    child: InkWell(
                                      onTap:(){

                                      },
                                      child: RSVGIcon(
                                        imageName: "arrow_down",
                                        imagePath: "svg",
                                        height: 16.0,
                                        width: 16.0,
                                        color: AppThemes.color9,
                                      ),
                                    ),
                                  ),
                                  onChange: (val) {

                                  },
                                  onTab: (){

                                  },
                                )
                            );
                          }
                        ),
                      )

                    ],
                  ),
                )

              ],
            ),
          ),
        )
      ],
    );
  }
  Widget formatSpecificOptionView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:22.0,bottom: 10.0),
                child: RText(
                  text: "Format-Specific options:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppThemes.color5,
            borderRadius: BorderRadius.circular(0),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:14.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: displayCommentSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                displayCommentSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<bool>(
                              valueListenable: displayCommentSwitch,
                              builder: (context, value, child) {
                                return RText(
                                  text: "Display Comments ( includes info such as export timestamp, PHP version, and server version)",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: value?AppThemes.color9:AppThemes.color8
                                  ),
                                );
                              }
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top:14.0,bottom: 14.0),
                  child: Container(
                    width: (MediaQuery.of(context).size.width-leftPanelWidth.value-32.5),
                    decoration: BoxDecoration(
                      color: AppThemes.color6,
                      borderRadius: BorderRadius.circular(4),
                     /* border: Border.all(
                          color: AppThemes.color4,
                          width: 1
                      ),*/
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left:14,right:14.0,top:10.0,bottom: 16.0),
                          child: RText(
                            text: "Additional custom header comment (splits lines):",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color:AppThemes.color8
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left:14.0,bottom:16.0),
                          child: HoverBuilder(
                            builder: (isHovered) {
                              return RInputText(
                                labelText: '',
                                maxLines: 1,
                                isDense: false,
                                isEndContainerShow: true,
                                height: 30,
                                width: (MediaQuery.of(context).size.width-leftPanelWidth.value-68)/2,
                                contentPadding: const EdgeInsets.only(
                                    left: 10.0, top: 4.0, right: 10, bottom: 4),
                                enabled: true,
                                textColor: AppThemes.color9,
                                cursorColor: AppThemes.color9,
                                bgColor: AppThemes.canvasBg,
                                textFieldDecorationFilled:true,
                                hintTextColor: AppThemes.color8,
                                borderColor: isHovered?AppThemes.blueHoverColor:ColorConstants.transparent,
                                borderType: BorderType.Default,
                                isSetting: true,
                                fontSize: 14,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "Comment",
                                borderWidth: 1,
                                fontWeight: FontWeight.w400,
                                inputType: InputType.Text,
                                isDropDownShow: true,
                                inputTextSuffixShow: false,
                                onEditingComplete: () {},
                                onValued: (val) {},
                                onChange: (String value) async {},
                              );
                            }
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left:14.0,bottom:14.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top:2.0),
                                child: ValueListenableBuilder<bool>(
                                  valueListenable: timeStampSwitch,
                                  builder: (context, value, child) {
                                    return RSwitch(
                                      height: 15,
                                      width: 29,
                                      value: value,
                                      activeTrackColor: AppThemes.appBlueColor,
                                      inactiveTrackColor: AppThemes.color4,
                                      activeColor: AppThemes.notificationCountColor,
                                      inactiveThumbColor: AppThemes.notificationCountColor,
                                      onChanged: (bool newValue) {
                                        timeStampSwitch.value = newValue;
                                      },
                                    );
                                  },
                                ),
                              ),
                              SizedBox(width: 10.0,),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ValueListenableBuilder<bool>(
                                      valueListenable: timeStampSwitch,
                                      builder: (context, value, child) {
                                        return RText(
                                          text: "Include a timestamp of when databases were created, last updated, and last checked",
                                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14,
                                              color: value?AppThemes.color9:AppThemes.color8
                                          ),
                                        );
                                      }
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),


                    ]),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: encloseExportSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                encloseExportSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<bool>(
                              valueListenable: encloseExportSwitch,
                              builder: (context, value, child) {
                                return RText(
                                  text: "Enclose export in a transaction",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: value?AppThemes.color9:AppThemes.color8
                                  ),
                                );
                              }
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: disableForeignSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                disableForeignSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<bool>(
                              valueListenable: disableForeignSwitch,
                              builder: (context, value, child) {
                                return RText(
                                  text: "Disable foreign key checks",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: value?AppThemes.color9:AppThemes.color8
                                  ),
                                );
                              }
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: exportViewSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                exportViewSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<bool>(
                              valueListenable: exportViewSwitch,
                              builder: (context, value, child) {
                                return RText(
                                  text: "Export views as tables",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: value?AppThemes.color9:AppThemes.color8
                                  ),
                                );
                              }
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: exportMetadataSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeTrackColor: AppThemes.appBlueColor,
                              inactiveTrackColor: AppThemes.color4,
                              activeColor: AppThemes.notificationCountColor,
                              inactiveThumbColor: AppThemes.notificationCountColor,
                              onChanged: (bool newValue) {
                                exportMetadataSwitch.value = newValue;
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.0,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<bool>(
                              valueListenable: exportMetadataSwitch,
                              builder: (context, value, child) {
                                return RText(
                                  text: "Export metadata",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: value?AppThemes.color9:AppThemes.color8
                                  ),
                                );
                              }
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left:16,right:16.0,top:20.0),
                        child: RText(
                          text: "Database system or order MySQL server to maximize output compatibility with:",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: AppThemes.color9
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16.0,top:10.0),
                  child: RPopupMenuButton(
                    tooltip: "",
                    constraints: BoxConstraints.tightFor(width: (MediaQuery.of(context).size.width-leftPanelWidth.value-32)/2+5,),
                    padding: EdgeInsets.zero,
                    backgroundColor: AppThemes.canvasBg,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.0),
                      side: BorderSide(
                        color: AppThemes.color4, width: 0.8,
                      ),
                    ),
                    children: List.generate(outputCompatibilityData.length, (idx) {
                      final item = outputCompatibilityData[idx];
                      //final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        child: ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Text(
                                  item,
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: AppThemes.color9
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    onTap: List.generate(outputCompatibilityData.length, (selectedIndex) {
                      final item = outputCompatibilityData[selectedIndex];
                      return () {
                        _outputCompatibilityController.text = item;

                      };
                    }),
                    child: HoverBuilder(
                        builder: (isHovered) {
                          return IgnorePointer(
                              ignoring: true,
                              child: RInputText(
                                readOnly: true,
                                isDense: false,
                                maxLines: 1,
                                controller: _outputCompatibilityController,
                                labelText: '',
                                isEndContainerShow: true,
                                height: 30,
                                width: (MediaQuery.of(context).size.width-leftPanelWidth.value-32)/2,
                                isValidationRequired: false,
                                contentPadding: const EdgeInsets.only(
                                    left: 10.0, top: 4.0, right: 0, bottom: 4),
                                enabled: true,
                                textColor: AppThemes.color9,
                                cursorColor: AppThemes.color9,
                                bgColor: AppThemes.canvasBg,
                                textFieldDecorationFilled:true,
                                hintTextColor: AppThemes.color8,
                                borderColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                borderType: BorderType.Default,
                                isSetting: true,
                                fontSize: 14,
                                verticalGap: 14,
                                cornerRadius: 4,
                                hintTextString: "",
                                borderWidth: 1,
                                fontWeight: FontWeight.w400,
                                inputType: InputType.Text,
                                isDropDownShow: true,
                                inputTextSuffixShow: false,
                                suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                                suffixIcon: Padding(
                                  padding: EdgeInsets.only(left: 0.0, right: 10.0),
                                  child: InkWell(
                                    onTap:(){

                                    },
                                    child: RSVGIcon(
                                      imageName: "arrow_down",
                                      imagePath: "svg",
                                      height: 16.0,
                                      width: 16.0,
                                      color: AppThemes.color9,
                                    ),
                                  ),
                                ),
                                onChange: (val) {

                                },
                                onTab: (){

                                },
                              )
                          );
                        }
                    ),
                  ),
                ),
                ValueListenableBuilder<String>(
                    valueListenable: _selectedStructureData,
                    builder: (context,selectedOptions,child){
                      return Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16.0, top: 15.0),
                          child: RRadio(title: "Structure",
                              selectedOption: _selectedStructureData,
                              textStyle: TextStyleTypography.typoNormalStyle14
                                  .copyWith(fontWeight: FontWeight.w400),
                              checkColor: AppThemes.appBlueColor,
                              selectedBorderColor:AppThemes.color9,
                              unSelectedBorderColor: AppThemes.color8,
                              width: 16,
                              height: 16,
                              radioBorderWidth: 2,
                              titleGap: 10,
                              boxShape: BoxShape.circle,
                              borderRadius: BorderRadius.circular(4),
                              textColor: selectedOptions=="Structure"?AppThemes.color9:AppThemes.color8
                          )
                      );
                    }
                ),
                ValueListenableBuilder<String>(
                    valueListenable: _selectedStructureData,
                    builder: (context,selectedOptions,child){
                      return Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16.0, top: 15.0),
                          child: RRadio(title: "Data",
                            selectedOption: _selectedStructureData,
                            textStyle: TextStyleTypography.typoNormalStyle14
                                .copyWith(fontWeight: FontWeight.w400),
                            checkColor: AppThemes.appBlueColor,
                            selectedBorderColor:AppThemes.color9,
                            unSelectedBorderColor: AppThemes.color8,
                            width: 16,
                            height: 16,
                            radioBorderWidth: 2,
                            titleGap: 10,
                            boxShape: BoxShape.circle,
                            borderRadius: BorderRadius.circular(4),
                            textColor: selectedOptions=="Data"?AppThemes.color9:AppThemes.color8,
                          )
                      );
                    }
                ),
                ValueListenableBuilder<String>(
                    valueListenable: _selectedStructureData,
                    builder: (context,selectedOptions,child){
                      return Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16.0, top: 15.0),
                          child: RRadio(title: "Structure and data",
                            selectedOption: _selectedStructureData,
                            textStyle: TextStyleTypography.typoNormalStyle14
                                .copyWith(fontWeight: FontWeight.w400),
                            checkColor: AppThemes.appBlueColor,
                            selectedBorderColor:AppThemes.color9,
                            unSelectedBorderColor: AppThemes.color8,
                            width: 16,
                            height: 16,
                            radioBorderWidth: 2,
                            titleGap: 10,
                            boxShape: BoxShape.circle,
                            borderRadius: BorderRadius.circular(4),
                            textColor: selectedOptions=="Structure and data"?AppThemes.color9:AppThemes.color8,
                          )
                      );
                    }
                ),


                ValueListenableBuilder<String>(
                    valueListenable: _selectedStructureData,
                    builder: (context, selectionOptions, child) {
                      return Visibility(
                          visible: selectionOptions=="Structure",
                          child: structureView()
                      );
                    }
                ),

                ValueListenableBuilder<String>(
                    valueListenable: _selectedStructureData,
                    builder: (context, selectionOptions, child) {
                      return Visibility(
                          visible: selectionOptions=="Data",
                          child: dataView()
                      );
                    }
                ),

                ValueListenableBuilder<String>(
                    valueListenable: _selectedStructureData,
                    builder: (context, selectionOptions, child) {
                      return Visibility(
                          visible: selectionOptions=="Structure and data",
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              structureView(),
                              dataView(),
                            ],
                          )
                      );
                    }
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget structureView(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:25.0),
                child: RText(
                  text: "Object Creation options",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
                child: RText(
                  text: "Add Statements:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: addDropSwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        addDropSwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: addDropSwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Add DROP TABLE/TRIGGER statement",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: addCreateSwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        addCreateSwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: addCreateSwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Add CREATE TABLE statement",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
          child: Container(
            width: MediaQuery.of(context).size.width-leftPanelWidth.value-32.5,
            decoration: BoxDecoration(
              color: AppThemes.color6,
              borderRadius: BorderRadius.circular(4),
              /*border: Border.all(
                  color: AppThemes.color4,
                  width: 1
              ),*/
            ),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left:10,right:10.0,top:14.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top:2.0),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: notExistsSwitch,
                            builder: (context, value, child) {
                              return RSwitch(
                                height: 15,
                                width: 29,
                                value: value,
                                activeTrackColor: AppThemes.appBlueColor,
                                inactiveTrackColor: AppThemes.color4,
                                activeColor: AppThemes.notificationCountColor,
                                inactiveThumbColor: AppThemes.notificationCountColor,
                                onChanged: (bool newValue) {
                                  notExistsSwitch.value = newValue;
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 10.0,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ValueListenableBuilder<bool>(
                                valueListenable: notExistsSwitch,
                                builder: (context, value, child) {
                                  return RText(
                                    text: "IF NOT EXISTS (less efficient as indexes will be generated during table creation)",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: value?AppThemes.color9:AppThemes.color8
                                    ),
                                  );
                                }
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left:10,right:10.0,top:14.0, bottom: 14.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top:2.0),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: autoIncrementSwitch,
                            builder: (context, value, child) {
                              return RSwitch(
                                height: 15,
                                width: 29,
                                value: value,
                                activeTrackColor: AppThemes.appBlueColor,
                                inactiveTrackColor: AppThemes.color4,
                                activeColor: AppThemes.notificationCountColor,
                                inactiveThumbColor: AppThemes.notificationCountColor,
                                onChanged: (bool newValue) {
                                  autoIncrementSwitch.value = newValue;
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 10.0,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ValueListenableBuilder<bool>(
                                valueListenable: autoIncrementSwitch,
                                builder: (context, value, child) {
                                  return RText(
                                    text: "AUTO_INCREMENT value)",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: value?AppThemes.color9:AppThemes.color8
                                    ),
                                  );
                                }
                            ),
                          ],
                        )
                      ],
                    ),
                  ),

                ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: addCreateViewSwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        addCreateViewSwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: addCreateViewSwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Add CREATE VIEW statement",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
          child: Container(
            width: MediaQuery.of(context).size.width-leftPanelWidth.value-32.5,
            decoration: BoxDecoration(
              color: AppThemes.color6,
              borderRadius: BorderRadius.circular(4),
              /*border: Border.all(
                  color: AppThemes.color4,
                  width: 1
              ),*/
            ),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left:10,right:16.0,top:14.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top:2.0),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: simpleViewSwitch,
                            builder: (context, value, child) {
                              return RSwitch(
                                height: 15,
                                width: 29,
                                value: value,
                                activeTrackColor: AppThemes.appBlueColor,
                                inactiveTrackColor: AppThemes.color4,
                                activeColor: AppThemes.notificationCountColor,
                                inactiveThumbColor: AppThemes.notificationCountColor,
                                onChanged: (bool newValue) {
                                  simpleViewSwitch.value = newValue;
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 10.0,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ValueListenableBuilder<bool>(
                                valueListenable: simpleViewSwitch,
                                builder: (context, value, child) {
                                  return RText(
                                    text: "Use simple view export",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: value?AppThemes.color9:AppThemes.color8
                                    ),
                                  );
                                }
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left:10,right:10.0,top:14.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top:2.0),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: currentUserSwitch,
                            builder: (context, value, child) {
                              return RSwitch(
                                height: 15,
                                width: 29,
                                value: value,
                                activeTrackColor: AppThemes.appBlueColor,
                                inactiveTrackColor: AppThemes.color4,
                                activeColor: AppThemes.notificationCountColor,
                                inactiveThumbColor: AppThemes.notificationCountColor,
                                onChanged: (bool newValue) {
                                  currentUserSwitch.value = newValue;
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 10.0,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ValueListenableBuilder<bool>(
                                valueListenable: currentUserSwitch,
                                builder: (context, value, child) {
                                  return RText(
                                    text: "Exclude definition of current user",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: value?AppThemes.color9:AppThemes.color8
                                    ),
                                  );
                                }
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left:10,right:10.0,top:14.0, bottom: 14.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top:2.0),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: replaceViewSwitch,
                            builder: (context, value, child) {
                              return RSwitch(
                                height: 15,
                                width: 29,
                                value: value,
                                activeTrackColor: AppThemes.appBlueColor,
                                inactiveTrackColor: AppThemes.color4,
                                activeColor: AppThemes.notificationCountColor,
                                inactiveThumbColor: AppThemes.notificationCountColor,
                                onChanged: (bool newValue) {
                                  replaceViewSwitch.value = newValue;
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 10.0,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ValueListenableBuilder<bool>(
                                valueListenable: replaceViewSwitch,
                                builder: (context, value, child) {
                                  return RText(
                                    text: "OR REPLACE view",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: value?AppThemes.color9:AppThemes.color8
                                    ),
                                  );
                                }
                            ),
                          ],
                        )
                      ],
                    ),
                  ),

                ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: createProcedureSwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        createProcedureSwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: createProcedureSwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Add CREATE PROCEDURE/ FUNCTION/ EVENT statement",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: createTriggerSwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        createTriggerSwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: createTriggerSwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Add CREATE TRIGGER statement",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:10.0, bottom: 16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: encloseTableSwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        encloseTableSwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: encloseTableSwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Enclose table and column names with backquotes ( Protects column and table names formed with special characters or keywords)",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
  Widget dataView(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
                child: RText(
                  text: "Data Creation options",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.color9
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: truncateTableSwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        truncateTableSwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: truncateTableSwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Truncate table before insert",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
          child: Container(
            width: MediaQuery.of(context).size.width-leftPanelWidth.value-32.5,
            decoration: BoxDecoration(
              color: AppThemes.color6,
              borderRadius: BorderRadius.circular(4),
              /*border: Border.all(
                  color: AppThemes.color4,
                  width: 1
              ),*/
            ),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left:10,right:10.0,top:14.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top:2.0),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: insertDelaySwitch,
                            builder: (context, value, child) {
                              return RSwitch(
                                height: 15,
                                width: 29,
                                value: value,
                                activeTrackColor: AppThemes.appBlueColor,
                                inactiveTrackColor: AppThemes.color4,
                                activeColor: AppThemes.notificationCountColor,
                                inactiveThumbColor: AppThemes.notificationCountColor,
                                onChanged: (bool newValue) {
                                  insertDelaySwitch.value = newValue;
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 10.0,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ValueListenableBuilder<bool>(
                                valueListenable: insertDelaySwitch,
                                builder: (context, value, child) {
                                  return RText(
                                    text: "INSERT DELAYED statements",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: value?AppThemes.color9:AppThemes.color8
                                    ),
                                  );
                                }
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left:10,right:10.0,top:14.0,bottom:14.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top:2.0),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: insertIgnoreSwitch,
                            builder: (context, value, child) {
                              return RSwitch(
                                height: 15,
                                width: 29,
                                value: value,
                                activeTrackColor: AppThemes.appBlueColor,
                                inactiveTrackColor: AppThemes.color4,
                                activeColor: AppThemes.notificationCountColor,
                                inactiveThumbColor: AppThemes.notificationCountColor,
                                onChanged: (bool newValue) {
                                  insertIgnoreSwitch.value = newValue;
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 10.0,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ValueListenableBuilder<bool>(
                                valueListenable: insertIgnoreSwitch,
                                builder: (context, value, child) {
                                  return RText(
                                    text: "INSERT IGNORE statements",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: value?AppThemes.color9:AppThemes.color8
                                    ),
                                  );
                                }
                            ),
                          ],
                        )
                      ],
                    ),
                  ),


                ]),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:20.0),
                child: RText(
                  text: "Function to use when dumping data:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.color8
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16.0,top:10.0),
          child: RPopupMenuButton(
            tooltip: "",
            constraints: BoxConstraints.tightFor(width: (MediaQuery.of(context).size.width-leftPanelWidth.value-32)/2+5),
            padding: EdgeInsets.zero,
            backgroundColor: AppThemes.canvasBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.0),
              side: BorderSide(
                color: AppThemes.color4, width: 0.8,
              ),
            ),
            children: List.generate(functionDumpingData.length, (idx) {
              final item = functionDumpingData[idx];
              //final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

              return Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                child: ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Text(
                          item,
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: AppThemes.color9
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            onTap: List.generate(functionDumpingData.length, (selectedIndex) {
              final item = functionDumpingData[selectedIndex];
              return () {
                _functionDumpingDataController.text = item;

              };
            }),
            child: HoverBuilder(
                builder: (isHovered) {
                  return IgnorePointer(
                      ignoring: true,
                      child: RInputText(
                        readOnly: true,
                        isDense: false,
                        maxLines: 1,
                        controller: _functionDumpingDataController,
                        labelText: '',
                        isEndContainerShow: true,
                        height: 30,
                        width: (MediaQuery.of(context).size.width-leftPanelWidth.value-32)/2,
                        isValidationRequired: false,
                        contentPadding: const EdgeInsets.only(
                            left: 10.0, top: 4.0, right: 0, bottom: 4),
                        enabled: true,
                        textColor: AppThemes.color9,
                        cursorColor: AppThemes.color9,
                        bgColor: AppThemes.canvasBg,
                        textFieldDecorationFilled:true,
                        hintTextColor: AppThemes.color8,
                        borderColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                        borderType: BorderType.Default,
                        isSetting: true,
                        fontSize: 14,
                        verticalGap: 14,
                        cornerRadius: 4,
                        hintTextString: "",
                        borderWidth: 1,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Text,
                        isDropDownShow: true,
                        inputTextSuffixShow: false,
                        suffixBoxContraints: const BoxConstraints(minWidth: 16, minHeight: 30),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(left: 0.0, right: 8.0),
                          child: InkWell(
                            onTap:(){

                            },
                            child: RSVGIcon(
                              imageName: "arrow_down",
                              imagePath: "svg",
                              height: 16.0,
                              width: 16.0,
                              color: AppThemes.color9,
                            ),
                          ),
                        ),
                        onChange: (val) {

                        },
                        onTab: (){

                        },
                      )
                  );
                }
            ),
          )
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:12.0),
                child: RText(
                  text: "Syntax to use when inserting data:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.color8
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
          child: Container(
            width: MediaQuery.of(context).size.width-leftPanelWidth.value-32.5,
            decoration: BoxDecoration(
              color: AppThemes.color6,
              borderRadius: BorderRadius.circular(4),
              /*border: Border.all(
                  color: AppThemes.color4,
                  width: 1
              ),*/
            ),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<String>(
                      valueListenable: _selectedSyntaxData,
                      builder: (context,selectedOptions,child){
                        return Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10.0, top: 14.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RRadio(title: "include column names in every INSERT statement",
                                    selectedOption: _selectedSyntaxData,
                                    textStyle: TextStyleTypography.typoNormalStyle14
                                        .copyWith(fontWeight: FontWeight.w400),
                                    checkColor: AppThemes.appBlueColor,
                                    selectedBorderColor:AppThemes.color9,
                                    unSelectedBorderColor: AppThemes.color8,
                                    width: 16,
                                    height: 16,
                                    radioBorderWidth: 2,
                                    titleGap: 10,
                                    boxShape: BoxShape.circle,
                                    borderRadius: BorderRadius.circular(4),
                                    textColor: selectedOptions=="include column names in every INSERT statement"?AppThemes.color9:AppThemes.color8
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:40,right:10.0,top:12.0),
                                  child: RText(
                                    text: "Example: INSERT INTO tb1_name (col_A, col_B, col_C) VALUES (1,2,3)",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                        color: AppThemes.color8
                                    ),
                                  ),
                                ),
                              ],
                            )
                        );
                      }
                  ),
                  ValueListenableBuilder<String>(
                      valueListenable: _selectedSyntaxData,
                      builder: (context,selectedOptions,child){
                        return Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10.0, top: 14.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RRadio(title: "include multiple rows in every INSERT statement",
                                    selectedOption: _selectedSyntaxData,
                                    textStyle: TextStyleTypography.typoNormalStyle14
                                        .copyWith(fontWeight: FontWeight.w400),
                                    checkColor: AppThemes.appBlueColor,
                                    selectedBorderColor:AppThemes.color9,
                                    unSelectedBorderColor: AppThemes.color8,
                                    width: 16,
                                    height: 16,
                                    radioBorderWidth: 2,
                                    titleGap: 10,
                                    boxShape: BoxShape.circle,
                                    borderRadius: BorderRadius.circular(4),
                                    textColor: selectedOptions=="include multiple rows in every INSERT statement"?AppThemes.color9:AppThemes.color8
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:40,right:10.0,top:12.0),
                                  child: RText(
                                    text: "Example: INSERT INTO tb1_name VALUES ( 1,2,3 ) , ( 4,5,6), (7,8,9)",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                        color: AppThemes.color8
                                    ),
                                  ),
                                ),
                              ],
                            )
                        );
                      }
                  ),
                  ValueListenableBuilder<String>(
                      valueListenable: _selectedSyntaxData,
                      builder: (context,selectedOptions,child){
                        return Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10.0, top: 14.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RRadio(title: "both of the above",
                                    selectedOption: _selectedSyntaxData,
                                    textStyle: TextStyleTypography.typoNormalStyle14
                                        .copyWith(fontWeight: FontWeight.w400),
                                    checkColor: AppThemes.appBlueColor,
                                    selectedBorderColor:AppThemes.color9,
                                    unSelectedBorderColor: AppThemes.color8,
                                    width: 16,
                                    height: 16,
                                    radioBorderWidth: 2,
                                    titleGap: 10,
                                    boxShape: BoxShape.circle,
                                    borderRadius: BorderRadius.circular(4),
                                    textColor: selectedOptions=="both of the above"?AppThemes.color9:AppThemes.color8
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:40,right:10.0,top:12.0),
                                  child: RText(
                                    text: "Example: INSERT INTO tb1_name ( col_A, col_B, col_C) VALUES (1, 2, 3), (4,5,6), (7,8,9)",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                        color: AppThemes.color8
                                    ),
                                  ),
                                ),
                              ],
                            )
                        );
                      }
                  ),
                  ValueListenableBuilder<String>(
                      valueListenable: _selectedSyntaxData,
                      builder: (context,selectedOptions,child){
                        return Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10.0, top: 14.0, bottom: 14.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RRadio(title: "neither of the above",
                                    selectedOption: _selectedSyntaxData,
                                    textStyle: TextStyleTypography.typoNormalStyle14
                                        .copyWith(fontWeight: FontWeight.w400),
                                    checkColor: AppThemes.appBlueColor,
                                    selectedBorderColor:AppThemes.color9,
                                    unSelectedBorderColor: AppThemes.color8,
                                    width: 16,
                                    height: 16,
                                    radioBorderWidth: 2,
                                    titleGap: 10,
                                    boxShape: BoxShape.circle,
                                    borderRadius: BorderRadius.circular(4),
                                    textColor: selectedOptions=="neither of the above"?AppThemes.color9:AppThemes.color8
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:40,right:10.0,top:12.0),
                                  child: RText(
                                    text: "Example: INSERT INTO tb1_name VALUES ( 1,2,3 )",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                        color: AppThemes.color8
                                    ),
                                  ),
                                ),
                              ],
                            )
                        );
                      }
                  ),
                ]),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:16,right:16.0,top:20.0),
                child: RText(
                  text: "Maximal length of created query",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.color8
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:16.0,top:10.0),
          child: HoverBuilder(
            builder: (isHovered) {
              return Container(
                height: 30,
                width: (MediaQuery.of(context).size.width-leftPanelWidth.value-32)/2,
                decoration: BoxDecoration(
                  color: AppThemes.canvasBg,
                  border: Border.all(color: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10.0,right: 10.0),
                        child: ValueListenableBuilder<int>(
                            valueListenable: _maxLengthQuery,
                            builder: (context,maxLengthQuery,child) {
                              return Container(
                                child:  RText(
                                  text: "$maxLengthQuery",
                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9,
                                  ),
                                ),
                              );
                            }
                        ),
                      ),
                    ),
                    Container(
                      height: 30,
                      width: 17,
                      decoration: BoxDecoration(
                        color: AppThemes.color4,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(4),
                          bottomRight: Radius.circular(4),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          InkWell(
                              onTap: _increment,
                              child: Icon(
                                Icons.keyboard_arrow_up ,
                                color: AppThemes.color9,
                                size: 12.0, // Custom arrow size
                              )
                          ),
                          InkWell(
                              onTap: _decrement,
                              child: Icon(
                                Icons.keyboard_arrow_down,
                                color: AppThemes.color9,
                                size: 12.0, // Custom arrow size
                              )
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            }
          ),
        ),


        Padding(
          padding: const EdgeInsets.only(left:16,right:16.0,top:18.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: dumpBinarySwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        dumpBinarySwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: dumpBinarySwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Dump binary columns in hexadecimal notation ( for example, “ abc” becomes 0x616263)",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left:18,right:16.0,top:10.0, bottom:26),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top:2.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: dumpTimeStampSwitch,
                  builder: (context, value, child) {
                    return RSwitch(
                      height: 15,
                      width: 29,
                      value: value,
                      activeTrackColor: AppThemes.appBlueColor,
                      inactiveTrackColor: AppThemes.color4,
                      activeColor: AppThemes.notificationCountColor,
                      inactiveThumbColor: AppThemes.notificationCountColor,
                      onChanged: (bool newValue) {
                        dumpTimeStampSwitch.value = newValue;
                      },
                    );
                  },
                ),
              ),
              SizedBox(width: 10.0,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<bool>(
                      valueListenable: dumpTimeStampSwitch,
                      builder: (context, value, child) {
                        return RText(
                          text: "Dump TIMESTAMP columns in UTC ( enbies TIMESTAMP columns to be dumped and reloaded between servers in different time zones)",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: value?AppThemes.color9:AppThemes.color8
                          ),
                        );
                      }
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }


}








