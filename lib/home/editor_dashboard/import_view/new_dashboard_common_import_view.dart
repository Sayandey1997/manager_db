import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_switch.dart';
import 'package:quick_diagram/r_widget/r_text.dart';

class NewDashboardCommonImportView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;
  const NewDashboardCommonImportView({super.key, this.onGoTap});

  @override
  State<NewDashboardCommonImportView> createState() => _NewDashboardCommonImportViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonImportViewState extends State<NewDashboardCommonImportView> {
  List<String> characterSets = [
    'iso-8859-6',
    'iso-8859-7',
    'iso-8859-8',
    'iso-8859-9',
    'iso-8859-10',
    'iso-8859-11',
    'iso-8859-13',
    'iso-8859-14',
    'iso-8859-15',
    'iso-8859-16',
    'windows-1250',
    'windows-1251',
    'windows-1252',
    'windows-1256',
    'windows-1257',
    'koi8-r',
    'big5',
    'gb2312',
    'utf-16',
    'utf8',
    'utf-8',
  ];
  List<String> formatSets = [
    'SQL',
    'CSV',
    'JSON'
  ];
  List<String> formatCompatibility = [
    'NONE',
    'ANSI',
    'DB2',
    'MAXDB',
    'MYSQL323',
    'MYSQL40',
    'MSSQL',
    'ORACLE',
    'TRADITIONAL'
  ];
  final ValueNotifier<int> _skipQuery = ValueNotifier<int>(0);
  final ValueNotifier<bool> partialImportSwitch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> otherOptionSwitch = ValueNotifier<bool>(true);
  final ValueNotifier<bool> formalOptionSwitch = ValueNotifier<bool>(true);
  final TextEditingController _charSetController = TextEditingController();
  final TextEditingController _formatController = TextEditingController();
  final TextEditingController _formatCompatibilityController = TextEditingController();


  @override
  void initState() {
    super.initState();

  }
  void _increment() {
    _skipQuery.value++;

  }

  void _decrement() {
    if (_skipQuery.value > 0){
      _skipQuery.value--;

    }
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
                          text: "Importing into the table \"${Constants.tableName}\"",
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
                fileToImportView(),
                partialImportView(),
                otherOptionView(),
                formatView(),
                formalSpecificview(),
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
  Widget fileToImportView(){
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
              padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
              child: RText(
                text: "File to import:",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onPrimary
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left:16,right:16.0,top:16.0),
              child: RText(
                text: "File may be compressed (gzip, bzip2, zip) or uncompressed",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                  color: AppThemes.commonExpansionTileTextColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left:16,right:16.0,top: 12.0),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'A compressed file’s name must end in ', style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.commonExpansionTileTextColor,
                    )),
                    TextSpan(text: '.[format].[compression]. ', style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary
                    )),
                    TextSpan(text: 'Example. ', style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.commonExpansionTileTextColor,
                    )),
                    TextSpan(text: '.sql.zip', style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onPrimary
                    )),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left:16,right:16.0,top: 28),
              child: RText(
                text: "Browse your computer: (Max: 300MB)",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onPrimary
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left:16,top: 12),
              child: Container(
                width: MediaQuery.of(context).size.width-leftPanelWidth.value-32,
                height: 30,
                decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    borderRadius: BorderRadius.circular(4),
                    border:  Border.all(color: Theme.of(context).dividerColor, width: .5,)
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left:18,right:18.0,top:0.0,bottom:0.0),
                      child: RText(
                        text: "Choose file",
                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Theme.of(context).colorScheme.onPrimary
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.only(left:10,right:10.0,top:5.0,bottom:5.0),
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: RText(
                          text: "No file chosen",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: AppThemes.commonExpansionTileTextColor
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left:16,right:16.0,top:28.0),
              child: RText(
                text: "You may also drag and drop a file on any page",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                  color: AppThemes.commonExpansionTileTextColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left:16,right:16.0,top: 25,bottom: 12.0),
              child: RText(
                text: "Character set of the file:",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onPrimary
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0,bottom: 15.0),
              child: RPopupMenuButton(
                tooltip: "",
                constraints: BoxConstraints.tightFor(width: MediaQuery.of(context).size.width-leftPanelWidth.value-32.5,),
                padding: EdgeInsets.zero,
                backgroundColor: AppThemes.getCardColor(),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                children: List.generate(characterSets.length, (idx) {
                  final item = characterSets[idx];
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
                onTap: List.generate(characterSets.length, (selectedIndex) {
                  final item = characterSets[selectedIndex];
                  return () {
                    _charSetController.text=item;

                  };
                }),
                child: IgnorePointer(
                    ignoring: true,
                    child: RInputText(
                      readOnly: true,
                      maxLines: 100,
                      controller:_charSetController,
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
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget partialImportView() {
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
                  text: "Partial import:",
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
                  padding: const EdgeInsets.only(left:14,right:16.0,top:12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: partialImportSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
                              onChanged: (bool newValue) {
                                partialImportSwitch.value = newValue;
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
                          RText(
                            text: "Allow the interruption of an import in case the script detects it is close to the PHP timeout limit",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
                          ),
                          SizedBox(height: 13.5,),
                          RText(
                            text: "This might be a good way to import large files, however it can break trasactions",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: AppThemes.commonExpansionTileTextColor,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,right:16.0,top:25.0),
                  child: RText(
                    text: "Skip this number of queries (for SQL) starting from the first one:",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: AppThemes.commonExpansionTileTextColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16,top:12.0,bottom: 14.0),
                  child: Container(
                    height: 30,
                    width: MediaQuery.of(context).size.width-leftPanelWidth.value-32,
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      border: Border.all(color: Theme.of(context).dividerColor),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                            child: ValueListenableBuilder<int>(
                                valueListenable: _skipQuery,
                                builder: (context,skipQuery,child) {
                                  return Container(
                                    child:  RText(
                                      text: "$skipQuery",
                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: Theme.of(context).colorScheme.onPrimary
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
                            color: Theme.of(context).dividerColor,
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
                                    color: Theme.of(context).colorScheme.onPrimary,
                                    size: 12.0, // Custom arrow size
                                  )
                              ),
                              InkWell(
                                  onTap: _decrement,
                                  child: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Theme.of(context).colorScheme.onPrimary,
                                    size: 12.0, // Custom arrow size
                                  )
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget otherOptionView() {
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
                  text: "Other options",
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
                  padding: const EdgeInsets.only(left:14,right:16.0,top:12.0,bottom: 14.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: otherOptionSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
                              onChanged: (bool newValue) {
                                otherOptionSwitch.value = newValue;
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
                          RText(
                            text: "Enable foreign key checks",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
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

  Widget formalSpecificview() {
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
                  text: "Formal - specific options:",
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
                  padding: const EdgeInsets.only(left:16,right:16.0,top:14.0),
                  child: RText(
                    text: "SQL compatibility mode:",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppThemes.commonExpansionTileTextColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:16.0,top:12.0),
                  child: RPopupMenuButton(
                    tooltip: "",
                    constraints: BoxConstraints.tightFor(width: MediaQuery.of(context).size.width-leftPanelWidth.value-32.5,),
                    padding: EdgeInsets.zero,
                    backgroundColor: AppThemes.getCardColor(),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                    children: List.generate(formatCompatibility.length, (idx) {
                      final item = formatCompatibility[idx];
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
                    onTap: List.generate(formatCompatibility.length, (selectedIndex) {
                      final item = formatCompatibility[selectedIndex];
                      return () {
                        _formatCompatibilityController.text = item;

                      };
                    }),
                    child: IgnorePointer(
                        ignoring: true,
                        child: RInputText(
                          readOnly: true,
                          maxLines: 100,
                          controller: _formatCompatibilityController,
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
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:14,right:16.0,top:18.0, bottom: 14.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ValueListenableBuilder<bool>(
                          valueListenable: formalOptionSwitch,
                          builder: (context, value, child) {
                            return RSwitch(
                              height: 15,
                              width: 29,
                              value: value,
                              activeColor: ColorConstants.white,
                              inactiveThumbColor: ColorConstants.white,
                              onChanged: (bool newValue) {
                                formalOptionSwitch.value = newValue;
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
                          RText(
                            text: "Do not use AUTO_INCREMENT for Zero values",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Theme.of(context).colorScheme.onPrimary
                            ),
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





