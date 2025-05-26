import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_radio.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_switch.dart';
import 'package:quick_diagram/r_widget/r_text.dart';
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
  List<String> formatSets = [
    'SQL',
    'CSV',
    'JSON'
  ];
  final TextEditingController _formatController = TextEditingController();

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

  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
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
                    child: Padding(
                      padding: const EdgeInsets.only(left:12,right:12.0, top:9),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "Exporting rows from \"${Constants.tableName}\" table",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 12,),
                  fileToExportView(),
                  formatView(),
                  rowView(),
                  outputView(),
                  formatSpecificOptionView(),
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
                            RContainerButton(
                              innerPadding: EdgeInsets.only(left: 10,right: 10),
                              text: "Import",
                              height: 31,
                              width: 78,
                              bgColor:  AppThemes.commonTableButtonColor,
                              borderRadius: 4.0,
                              isIconSvg: false,
                              svgIconLeft: Padding(
                                padding: const EdgeInsets.only(left:5.0),
                                child: RSVGIcon(
                                  imageName: "contact_plus",
                                  imagePath: "svg",
                                  color:Theme.of(context).colorScheme.onPrimary,
                                  height: 15,
                                  width: 15,
                                ),
                              ),
                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: ColorConstants.white
                              ),
                              onPressed: () {},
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
  Widget fileToExportView() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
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
                    color: Theme.of(context).colorScheme.onPrimary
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
                          textStyle: TextStyleTypography.typoNormalStyle14
                              .copyWith(fontWeight: FontWeight.w400),
                          checkColor: AppThemes.commonTableButtonColor,
                          selectedBorderColor:AppThemes.secondaryTextLightColor,
                          unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                          width: 16,
                          height: 16,
                          radioBorderWidth: 1,
                          titleGap: 10,
                          boxShape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(4),
                          textColor: selectedOptions=="Quick - display only the minimal options"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
                      )
                  );
                }
            ),
            ValueListenableBuilder<String>(
                valueListenable: _exportMethodOption,
                builder: (context,selectedOptions,child){
                  return Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16.0, top: 14.0,bottom: 15.0),
                      child: RRadio(title: "Custom - display all possible options",
                        selectedOption: _exportMethodOption,
                        textStyle: TextStyleTypography.typoNormalStyle14
                            .copyWith(fontWeight: FontWeight.w400),
                        checkColor: AppThemes.commonTableButtonColor,
                        selectedBorderColor:AppThemes.secondaryTextLightColor,
                        unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                        width: 16,
                        height: 16,
                        radioBorderWidth: 1,
                        titleGap: 10,
                        boxShape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(4),
                        textColor: selectedOptions=="Custom - display all possible options"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor,
                      )
                  );
                }
            ),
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
                padding: const EdgeInsets.only(left:16,right:16.0,top:25.0,bottom: 10.0),
                child: RText(
                  text: "Format:",
                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onPrimary
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(0),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                    padding: const EdgeInsets.only(left:16.0,top:14.0,bottom:14.0),
                    child: RPopupMenuButton(
                      tooltip: "",
                      constraints: BoxConstraints.tightFor(width: MediaQuery.of(context).size.width-leftPanelWidth.value-32.5,),
                      padding: EdgeInsets.zero,
                      backgroundColor: AppThemes.getCardColor(),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      children: List.generate(formatSets.length, (idx) {
                        final item = formatSets[idx];
                        //final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                          child: ScrollConfiguration(
                            behavior: MyCustomScrollBehavior(),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  /*SizedBox(
                              height: 12.0,
                              width: 12.0,
                              child: isSelected
                                  ? RSVGIcon(
                                imageName: "tick",
                                imagePath: "svg",
                                height: 12.0,
                                width: 12.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                                  : null,
                            ),*/
                                  const SizedBox(width: 8.0),
                                  Text(
                                    item,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Theme.of(context).colorScheme.onPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      onTap: List.generate(formatSets.length, (selectedIndex) {
                        final item = formatSets[selectedIndex];
                        return () {
                          _formatController.text = item;

                        };
                      }),
                      child: IgnorePointer(
                          ignoring: true,
                          child: RInputText(
                            readOnly: true,
                            maxLines: 100,
                            controller: _formatController,
                            labelText: '',
                            isEndContainerShow: true,
                            height: 30,
                            width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                            isValidationRequired: false,
                            contentPadding: const EdgeInsets.only(
                                left: 4.0, top: 4.0, right: 4, bottom: 4),
                            enabled: true,
                            textColor: Theme.of(context).colorScheme.onPrimary,
                            cursorColor: Theme.of(context).colorScheme.onPrimary,
                            bgColor: ColorConstants.transparent,
                            textFieldDecorationFilled:true,
                            fillColor: Theme.of(context).scaffoldBackgroundColor,
                            hintTextColor: Theme.of(context).hintColor,
                            borderColor: Theme.of(context).dividerColor,
                            focusColor: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 13,
                            verticalGap: 14,
                            cornerRadius: 4,
                            hintTextString: "",
                            borderWidth: 0,
                            fontWeight: FontWeight.w500,
                            inputType: InputType.Text,
                            isDropDownShow: true,
                            inputTextSuffixShow: false,
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(left: 14.0, right: 8.0),
                              child: InkWell(
                                onTap:(){

                                },
                                child: RSVGIcon(
                                  imageName: "arrow_down",
                                  imagePath: "svg",
                                  height: 16.0,
                                  width: 16.0,
                                  color: Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                            ),
                            onChange: (val) {

                            },
                            onTab: (){

                            },
                          )
                      ),
                    )
                )
              ],
            ),
          ),
        )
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
                      color: Theme.of(context).colorScheme.onPrimary
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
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
                        checkColor: AppThemes.commonTableButtonColor,
                        selectedBorderColor:AppThemes.secondaryTextLightColor,
                        unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                        width: 16,
                        height: 16,
                        radioBorderWidth: 1,
                        titleGap: 10,
                        boxShape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(4),
                        textColor: selectedOptions=="Dump all rows"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
                      )
                    );
                  }
                ),
                ValueListenableBuilder<String>(
                  valueListenable: _selectedRowOption,
                  builder: (context,selectedOptions,child){
                    return Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16.0, top: 14.0,bottom: 15.0),
                      child: RRadio(title: "Dump Some row(s)",
                        selectedOption: _selectedRowOption,
                        textStyle: TextStyleTypography.typoNormalStyle14
                            .copyWith(fontWeight: FontWeight.w400),
                        checkColor: AppThemes.commonTableButtonColor,
                        selectedBorderColor:AppThemes.secondaryTextLightColor,
                        unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                        width: 16,
                        height: 16,
                        radioBorderWidth: 1,
                        titleGap: 10,
                        boxShape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(4),
                        textColor: selectedOptions=="Dump Some row(s)"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor,
                      )
                    );
                  }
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
                          text: "Number of Rows",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ValueListenableBuilder<String>(
                    valueListenable: _selectedRowOption,
                    builder: (context,selectedOptions,child){
                    return Padding(
                      padding: const EdgeInsets.only(left:16.0,top:10.0,bottom:14.0),
                      child: RInputText(
                        labelText: '',
                        maxLines: 1,
                        isEndContainerShow: true,
                        //readOnly: selectedOptions=="Dump all rows"?true:false,
                        height: 30,
                        width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        contentPadding: const EdgeInsets.only(
                            left: 4.0,
                            top: 4.0,
                            right: 4,
                            bottom: 4),
                        enabled: true,
                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                        bgColor: ColorConstants.transparent,
                        textFieldDecorationFilled:true,
                        fillColor: Theme.of(context).scaffoldBackgroundColor,
                        hintTextColor: Theme.of(context).hintColor,
                        borderColor: Theme.of(context).dividerColor,
                        focusColor: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 13,
                        verticalGap: 14,
                        cornerRadius: 4,
                        hintTextString: "",
                        borderWidth: 0,
                        fontWeight: FontWeight.w500,
                        inputType: InputType.Text,
                        isDropDownShow: false,
                        inputTextSuffixShow: false,
                        onEditingComplete: () {},
                        onValued: (val) {},
                        onChange: (String value) async {},
                      ),
                    );
                  }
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
                          text: "Row to begin at:",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ValueListenableBuilder<String>(
                    valueListenable: _selectedRowOption,
                    builder: (context,selectedOptions,child){
                    return Padding(
                      padding: const EdgeInsets.only(left:16.0,top:10.0,bottom:14.0),
                      child: RInputText(
                        labelText: '',
                        maxLines: 1,
                        //readOnly: selectedOptions=="Dump all rows"?true:false,
                        isEndContainerShow: true,
                        height: 30,
                        width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        contentPadding: const EdgeInsets.only(
                            left: 4.0,
                            top: 4.0,
                            right: 4,
                            bottom: 4),
                        enabled: true,
                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                        bgColor: ColorConstants.transparent,
                        textFieldDecorationFilled:true,
                        fillColor: Theme.of(context).scaffoldBackgroundColor,
                        hintTextColor: Theme.of(context).hintColor,
                        borderColor: Theme.of(context).dividerColor,
                        focusColor: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 13,
                        verticalGap: 14,
                        cornerRadius: 4,
                        hintTextString: "",
                        borderWidth: 0,
                        fontWeight: FontWeight.w500,
                        inputType: InputType.Text,
                        isDropDownShow: false,
                        inputTextSuffixShow: false,
                        onEditingComplete: () {},
                        onValued: (val) {},
                        onChange: (String value) async {},
                      ),
                    );
                  }
                )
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
                      color: Theme.of(context).colorScheme.onPrimary
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                    color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              checkColor: AppThemes.commonTableButtonColor,
                              selectedBorderColor:AppThemes.secondaryTextLightColor,
                              unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                              width: 16,
                              height: 16,
                              radioBorderWidth: 1,
                              titleGap: 10,
                              boxShape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(4),
                              textColor: selectedOptions=="View output as text"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                            checkColor: AppThemes.commonTableButtonColor,
                            selectedBorderColor:AppThemes.secondaryTextLightColor,
                            unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                            width: 16,
                            height: 16,
                            radioBorderWidth: 1,
                            titleGap: 10,
                            boxShape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(4),
                            textColor: selectedOptions=="Save Output to a file"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor,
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
                            color: Theme.of(context).colorScheme.onPrimary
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
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
                          )
                      ),
                      RInputText(
                        readOnly: false,
                        maxLines: 100,
                        labelText: '',
                        isEndContainerShow: true,
                        height: 25,
                        width: 228,
                        isValidationRequired: false,
                        contentPadding: const EdgeInsets.only(left: 4.0, top: 4.0, right: 4, bottom: 4),
                        enabled: true,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                        bgColor: ColorConstants.transparent,
                        textFieldDecorationFilled:true,
                        fillColor: Theme.of(context).scaffoldBackgroundColor,
                        hintTextColor: Theme.of(context).hintColor,
                        borderColor: Theme.of(context).dividerColor,
                        focusColor: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 13,
                        verticalGap: 14,
                        cornerRadius: 4,
                        hintTextString: "@TABLE@",
                        borderWidth: 0,
                        fontWeight: FontWeight.w500,
                        inputType: InputType.Text,
                        isDropDownShow: true,
                        inputTextSuffixShow: false,
                        onChange: (val) {

                        },
                        onTab: (){

                        },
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
                                    activeColor: ColorConstants.white,
                                    inactiveThumbColor: ColorConstants.white,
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
                                            color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                            color: Theme.of(context).colorScheme.onPrimary
                        ),
                      ),
                      SizedBox(width: 10,),
                      RPopupMenuButton(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 158),
                        padding: EdgeInsets.zero,
                        backgroundColor: AppThemes.getCardColor(),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        children: List.generate(formatSets.length, (idx) {
                          final item = formatSets[idx];
                          //final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    /*SizedBox(
                              height: 12.0,
                              width: 12.0,
                              child: isSelected
                                  ? RSVGIcon(
                                imageName: "tick",
                                imagePath: "svg",
                                height: 12.0,
                                width: 12.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                                  : null,
                            ),*/
                                    const SizedBox(width: 8.0),
                                    Text(
                                      item,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Theme.of(context).colorScheme.onPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        onTap: List.generate(formatSets.length, (selectedIndex) {
                          final item = formatSets[selectedIndex];
                          return () {
                            _formatController.text = item;

                          };
                        }),
                        child: IgnorePointer(
                            ignoring: true,
                            child: RInputText(
                              readOnly: true,
                              maxLines: 100,
                              controller: _formatController,
                              labelText: '',
                              isEndContainerShow: true,
                              height: 25,
                              width: 153,
                              isValidationRequired: false,
                              contentPadding: const EdgeInsets.only(
                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                              enabled: true,
                              textColor: Theme.of(context).colorScheme.onPrimary,
                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                              bgColor: ColorConstants.transparent,
                              textFieldDecorationFilled:true,
                              fillColor: Theme.of(context).scaffoldBackgroundColor,
                              hintTextColor: Theme.of(context).hintColor,
                              borderColor: Theme.of(context).dividerColor,
                              focusColor: Theme.of(context).colorScheme.onPrimary,
                              fontSize: 13,
                              verticalGap: 14,
                              cornerRadius: 4,
                              hintTextString: "",
                              borderWidth: 0,
                              fontWeight: FontWeight.w500,
                              inputType: InputType.Text,
                              isDropDownShow: true,
                              inputTextSuffixShow: false,
                              suffixIcon: Padding(
                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                child: InkWell(
                                  onTap:(){

                                  },
                                  child: RSVGIcon(
                                    imageName: "arrow_down",
                                    imagePath: "svg",
                                    height: 16.0,
                                    width: 16.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ),
                              onChange: (val) {

                              },
                              onTab: (){

                              },
                            )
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
                            color: Theme.of(context).colorScheme.onPrimary
                        ),
                      ),
                      SizedBox(width: 10,),
                      RPopupMenuButton(
                        tooltip: "",
                        constraints: BoxConstraints.tightFor(width: 132),
                        padding: EdgeInsets.zero,
                        backgroundColor: AppThemes.getCardColor(),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        children: List.generate(formatSets.length, (idx) {
                          final item = formatSets[idx];
                          //final isSelected = item['label'] == state.editStructureModelClassList[i].columnDefault;

                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                            child: ScrollConfiguration(
                              behavior: MyCustomScrollBehavior(),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    /*SizedBox(
                              height: 12.0,
                              width: 12.0,
                              child: isSelected
                                  ? RSVGIcon(
                                imageName: "tick",
                                imagePath: "svg",
                                height: 12.0,
                                width: 12.0,
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                                  : null,
                            ),*/
                                    const SizedBox(width: 8.0),
                                    Text(
                                      item,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Theme.of(context).colorScheme.onPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        onTap: List.generate(formatSets.length, (selectedIndex) {
                          final item = formatSets[selectedIndex];
                          return () {
                            _formatController.text = item;

                          };
                        }),
                        child: IgnorePointer(
                            ignoring: true,
                            child: RInputText(
                              readOnly: true,
                              maxLines: 100,
                              controller: _formatController,
                              labelText: '',
                              isEndContainerShow: true,
                              height: 25,
                              width: 127,
                              isValidationRequired: false,
                              contentPadding: const EdgeInsets.only(
                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                              enabled: true,
                              textColor: Theme.of(context).colorScheme.onPrimary,
                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                              bgColor: ColorConstants.transparent,
                              textFieldDecorationFilled:true,
                              fillColor: Theme.of(context).scaffoldBackgroundColor,
                              hintTextColor: Theme.of(context).hintColor,
                              borderColor: Theme.of(context).dividerColor,
                              focusColor: Theme.of(context).colorScheme.onPrimary,
                              fontSize: 13,
                              verticalGap: 14,
                              cornerRadius: 4,
                              hintTextString: "",
                              borderWidth: 0,
                              fontWeight: FontWeight.w500,
                              inputType: InputType.Text,
                              isDropDownShow: true,
                              inputTextSuffixShow: false,
                              suffixIcon: Padding(
                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                child: InkWell(
                                  onTap:(){

                                  },
                                  child: RSVGIcon(
                                    imageName: "arrow_down",
                                    imagePath: "svg",
                                    height: 16.0,
                                    width: 16.0,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ),
                              onChange: (val) {

                              },
                              onTab: (){

                              },
                            )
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
                      color: Theme.of(context).colorScheme.onPrimary
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                    width: MediaQuery.of(context).size.width-leftPanelWidth.value-32.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                          color: Theme.of(context).dividerColor,
                          width: 1
                      ),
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
                                color:Theme.of(context).secondaryHeaderColor
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left:14.0,bottom:16.0),
                          child: RInputText(
                            labelText: '',
                            maxLines: 1,
                            isEndContainerShow: true,
                            height: 30,
                            width: MediaQuery.of(context).size.width-leftPanelWidth.value-68,
                            textColor: Theme.of(context).colorScheme.onPrimary,
                            contentPadding: const EdgeInsets.only(
                                left: 4.0,
                                top: 4.0,
                                right: 4,
                                bottom: 4),
                            enabled: true,
                            cursorColor: Theme.of(context).colorScheme.onPrimary,
                            bgColor: ColorConstants.transparent,
                            textFieldDecorationFilled:true,
                            fillColor: Theme.of(context).scaffoldBackgroundColor,
                            hintTextColor: Theme.of(context).hintColor,
                            borderColor: Theme.of(context).dividerColor,
                            focusColor: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 13,
                            verticalGap: 14,
                            cornerRadius: 4,
                            hintTextString: "",
                            borderWidth: 0,
                            fontWeight: FontWeight.w500,
                            inputType: InputType.Text,
                            isDropDownShow: false,
                            inputTextSuffixShow: false,
                            onEditingComplete: () {},
                            onValued: (val) {},
                            onChange: (String value) async {},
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
                                      activeColor: ColorConstants.white,
                                      inactiveThumbColor: ColorConstants.white,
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
                                              color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16.0,top:10.0),
                  child: RInputText(
                    labelText: '',
                    maxLines: 1,
                    isEndContainerShow: true,
                    //readOnly: selectedOptions=="Dump all rows"?true:false,
                    height: 30,
                    width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                    textColor: Theme.of(context).colorScheme.onPrimary,
                    contentPadding: const EdgeInsets.only(
                        left: 4.0,
                        top: 4.0,
                        right: 4,
                        bottom: 4),
                    enabled: true,
                    cursorColor: Theme.of(context).colorScheme.onPrimary,
                    bgColor: ColorConstants.transparent,
                    textFieldDecorationFilled:true,
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    hintTextColor: Theme.of(context).hintColor,
                    borderColor: Theme.of(context).dividerColor,
                    focusColor: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 13,
                    verticalGap: 14,
                    cornerRadius: 4,
                    hintTextString: "",
                    borderWidth: 0,
                    fontWeight: FontWeight.w500,
                    inputType: InputType.Text,
                    isDropDownShow: false,
                    inputTextSuffixShow: false,
                    onEditingComplete: () {},
                    onValued: (val) {},
                    onChange: (String value) async {},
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
                              checkColor: AppThemes.commonTableButtonColor,
                              selectedBorderColor:AppThemes.secondaryTextLightColor,
                              unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                              width: 16,
                              height: 16,
                              radioBorderWidth: 1,
                              titleGap: 10,
                              boxShape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(4),
                              textColor: selectedOptions=="Structure"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                            checkColor: AppThemes.commonTableButtonColor,
                            selectedBorderColor:AppThemes.secondaryTextLightColor,
                            unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                            width: 16,
                            height: 16,
                            radioBorderWidth: 1,
                            titleGap: 10,
                            boxShape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(4),
                            textColor: selectedOptions=="Data"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor,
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
                            checkColor: AppThemes.commonTableButtonColor,
                            selectedBorderColor:AppThemes.secondaryTextLightColor,
                            unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                            width: 16,
                            height: 16,
                            radioBorderWidth: 1,
                            titleGap: 10,
                            boxShape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(4),
                            textColor: selectedOptions=="Structure and data"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor,
                          )
                      );
                    }
                ),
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
                              color: Theme.of(context).colorScheme.onPrimary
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
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:18,right:16.0,top:10.0),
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                  padding: const EdgeInsets.only(left:18,right:16.0,top:10.0),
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                          color: Theme.of(context).dividerColor,
                          width: 1
                      ),
                    ),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left:20,right:16.0,top:14.0),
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
                                        activeColor: ColorConstants.white,
                                        inactiveThumbColor: ColorConstants.white,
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
                                                color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                            padding: const EdgeInsets.only(left:20,right:16.0,top:14.0, bottom: 14.0),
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
                                        activeColor: ColorConstants.white,
                                        inactiveThumbColor: ColorConstants.white,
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
                                                color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                  padding: const EdgeInsets.only(left:18,right:16.0,top:10.0),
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                          color: Theme.of(context).dividerColor,
                          width: 1
                      ),
                    ),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left:20,right:16.0,top:14.0),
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
                                        activeColor: ColorConstants.white,
                                        inactiveThumbColor: ColorConstants.white,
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
                                                color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                            padding: const EdgeInsets.only(left:20,right:16.0,top:14.0),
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
                                        activeColor: ColorConstants.white,
                                        inactiveThumbColor: ColorConstants.white,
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
                                                color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                            padding: const EdgeInsets.only(left:20,right:16.0,top:14.0, bottom: 14.0),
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
                                        activeColor: ColorConstants.white,
                                        inactiveThumbColor: ColorConstants.white,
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
                                                color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                  padding: const EdgeInsets.only(left:26,right:16.0,top:10.0),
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                  padding: const EdgeInsets.only(left:26,right:16.0,top:10.0),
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                  padding: const EdgeInsets.only(left:18,right:16.0,top:10.0),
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                        padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
                        child: RText(
                          text: "Data Creation options",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                              color: Theme.of(context).colorScheme.onPrimary
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:18,right:16.0,top:10.0),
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                          color: Theme.of(context).dividerColor,
                          width: 1
                      ),
                    ),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left:20,right:16.0,top:14.0),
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
                                        activeColor: ColorConstants.white,
                                        inactiveThumbColor: ColorConstants.white,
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
                                                color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                            padding: const EdgeInsets.only(left:20,right:16.0,top:14.0),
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
                                        activeColor: ColorConstants.white,
                                        inactiveThumbColor: ColorConstants.white,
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
                                                color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              color: Theme.of(context).secondaryHeaderColor
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16.0,top:10.0),
                  child: RInputText(
                    labelText: '',
                    maxLines: 1,
                    isEndContainerShow: true,
                    //readOnly: selectedOptions=="Dump all rows"?true:false,
                    height: 30,
                    width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                    textColor: Theme.of(context).colorScheme.onPrimary,
                    contentPadding: const EdgeInsets.only(
                        left: 4.0,
                        top: 4.0,
                        right: 4,
                        bottom: 4),
                    enabled: true,
                    cursorColor: Theme.of(context).colorScheme.onPrimary,
                    bgColor: ColorConstants.transparent,
                    textFieldDecorationFilled:true,
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    hintTextColor: Theme.of(context).hintColor,
                    borderColor: Theme.of(context).dividerColor,
                    focusColor: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 13,
                    verticalGap: 14,
                    cornerRadius: 4,
                    hintTextString: "",
                    borderWidth: 0,
                    fontWeight: FontWeight.w500,
                    inputType: InputType.Text,
                    isDropDownShow: false,
                    inputTextSuffixShow: false,
                    onEditingComplete: () {},
                    onValued: (val) {},
                    onChange: (String value) async {},
                  ),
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
                              color: Theme.of(context).secondaryHeaderColor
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
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                          color: Theme.of(context).dividerColor,
                          width: 1
                      ),
                    ),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<String>(
                              valueListenable: _selectedSyntaxData,
                              builder: (context,selectedOptions,child){
                                return Padding(
                                    padding: const EdgeInsets.only(left: 20, right: 16.0, top: 14.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        RRadio(title: "include column names in every INSERT statement",
                                            selectedOption: _selectedSyntaxData,
                                            textStyle: TextStyleTypography.typoNormalStyle14
                                                .copyWith(fontWeight: FontWeight.w400),
                                            checkColor: AppThemes.commonTableButtonColor,
                                            selectedBorderColor:AppThemes.secondaryTextLightColor,
                                            unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                                            width: 16,
                                            height: 16,
                                            radioBorderWidth: 1,
                                            titleGap: 10,
                                            boxShape: BoxShape.rectangle,
                                            borderRadius: BorderRadius.circular(4),
                                            textColor: selectedOptions=="include column names in every INSERT statement"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left:50,right:16.0,top:12.0),
                                          child: RText(
                                            text: "Example: INSERT INTO tb1_name (col_A, col_B, col_C) VALUES (1,2,3)",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13,
                                                color: Theme.of(context).secondaryHeaderColor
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
                                    padding: const EdgeInsets.only(left: 20, right: 16.0, top: 14.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        RRadio(title: "include multiple rows in every INSERT statement",
                                            selectedOption: _selectedSyntaxData,
                                            textStyle: TextStyleTypography.typoNormalStyle14
                                                .copyWith(fontWeight: FontWeight.w400),
                                            checkColor: AppThemes.commonTableButtonColor,
                                            selectedBorderColor:AppThemes.secondaryTextLightColor,
                                            unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                                            width: 16,
                                            height: 16,
                                            radioBorderWidth: 1,
                                            titleGap: 10,
                                            boxShape: BoxShape.rectangle,
                                            borderRadius: BorderRadius.circular(4),
                                            textColor: selectedOptions=="include multiple rows in every INSERT statement"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left:50,right:16.0,top:12.0),
                                          child: RText(
                                            text: "Example: INSERT INTO tb1_name VALUES ( 1,2,3 ) , ( 4,5,6), (7,8,9)",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13,
                                                color: Theme.of(context).secondaryHeaderColor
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
                                    padding: const EdgeInsets.only(left: 20, right: 16.0, top: 14.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        RRadio(title: "both of the above",
                                            selectedOption: _selectedSyntaxData,
                                            textStyle: TextStyleTypography.typoNormalStyle14
                                                .copyWith(fontWeight: FontWeight.w400),
                                            checkColor: AppThemes.commonTableButtonColor,
                                            selectedBorderColor:AppThemes.secondaryTextLightColor,
                                            unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                                            width: 16,
                                            height: 16,
                                            radioBorderWidth: 1,
                                            titleGap: 10,
                                            boxShape: BoxShape.rectangle,
                                            borderRadius: BorderRadius.circular(4),
                                            textColor: selectedOptions=="both of the above"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left:50,right:16.0,top:12.0),
                                          child: RText(
                                            text: "Example: INSERT INTO tb1_name ( col_A, col_B, col_C) VALUES (1, 2, 3), (4,5,6), (7,8,9)",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13,
                                                color: Theme.of(context).secondaryHeaderColor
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
                                    padding: const EdgeInsets.only(left: 20, right: 16.0, top: 14.0, bottom: 14.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        RRadio(title: "neither of the above",
                                            selectedOption: _selectedSyntaxData,
                                            textStyle: TextStyleTypography.typoNormalStyle14
                                                .copyWith(fontWeight: FontWeight.w400),
                                            checkColor: AppThemes.commonTableButtonColor,
                                            selectedBorderColor:AppThemes.secondaryTextLightColor,
                                            unSelectedBorderColor: Theme.of(context).secondaryHeaderColor,
                                            width: 16,
                                            height: 16,
                                            radioBorderWidth: 1,
                                            titleGap: 10,
                                            boxShape: BoxShape.rectangle,
                                            borderRadius: BorderRadius.circular(4),
                                            textColor: selectedOptions=="both of the above"?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left:50,right:16.0,top:12.0),
                                          child: RText(
                                            text: "Example: INSERT INTO tb1_name VALUES ( 1,2,3 )",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13,
                                                color: Theme.of(context).secondaryHeaderColor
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
                              color: Theme.of(context).secondaryHeaderColor
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16.0,top:10.0),
                  child: RInputText(
                    labelText: '',
                    maxLines: 1,
                    isEndContainerShow: true,
                    //readOnly: selectedOptions=="Dump all rows"?true:false,
                    height: 30,
                    width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                    textColor: Theme.of(context).colorScheme.onPrimary,
                    contentPadding: const EdgeInsets.only(
                        left: 4.0,
                        top: 4.0,
                        right: 4,
                        bottom: 4),
                    enabled: true,
                    cursorColor: Theme.of(context).colorScheme.onPrimary,
                    bgColor: ColorConstants.transparent,
                    textFieldDecorationFilled:true,
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    hintTextColor: Theme.of(context).hintColor,
                    borderColor: Theme.of(context).dividerColor,
                    focusColor: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 13,
                    verticalGap: 14,
                    cornerRadius: 4,
                    hintTextString: "",
                    borderWidth: 0,
                    fontWeight: FontWeight.w500,
                    inputType: InputType.Text,
                    isDropDownShow: false,
                    inputTextSuffixShow: false,
                    onEditingComplete: () {},
                    onValued: (val) {},
                    onChange: (String value) async {},
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left:18,right:16.0,top:18.0),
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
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
                                      color: value?Theme.of(context).colorScheme.onPrimary:Theme.of(context).secondaryHeaderColor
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
        )
      ],
    );
  }


}








