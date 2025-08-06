import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_switch.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

class CreateNewConnection extends StatefulWidget{
  final void Function()? onPageRemoveTap;
  const CreateNewConnection({super.key,this.onPageRemoveTap});

  @override
  State<CreateNewConnection> createState() => _CreateNewConnectionState();
}

class _CreateNewConnectionState extends State<CreateNewConnection> {
  final TextEditingController _formatController = TextEditingController();
  ValueNotifier<String> selectedFormatSetsList = ValueNotifier<String>("Standard (TCP/IP)");
  List<String> formatSets = [
    'Standard (TCP/IP)',
    'Standard TCP/IP over SSH',
  ];
  ValueNotifier<bool> _isConnectionNameErrorShow = ValueNotifier<bool>(false);
  TextEditingController connectionNameController = TextEditingController();
  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: AppThemes.color2,
        ),
        height: double.infinity,
        width: double.infinity,
        child: ScrollConfiguration(
          behavior: MyCustomScrollBehavior(),
          child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Padding(
                padding: EdgeInsets.only(
                    left: (MediaQuery.sizeOf(context).width) / (30),
                    right: (MediaQuery.sizeOf(context).width) / (30),
                    top: 30
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: RText(
                            text: "Setup New Connections",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 18,
                                color: AppThemes.color9
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: ColorConstants.transparent,
                          hoverColor: ColorConstants.transparent,
                          highlightColor: ColorConstants.transparent,
                          onTap: (){
                            if(widget.onPageRemoveTap!=null){
                              widget.onPageRemoveTap!();
                            }

                          },
                          child: RSVGIcon(
                            imageName: "remove",
                            imagePath: "svg",
                            height: 28.0,
                            width: 28.0,
                            color: AppThemes.color9, // Custom icon color
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height:45,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RText(
                                text: "Connection Name",
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9
                                ),
                              ),
                              const SizedBox(height: 10),
                              ValueListenableBuilder<bool>(
                                  valueListenable: _isConnectionNameErrorShow,
                                  builder: (context,isConnectionNameErrorShow,child) {
                                    return HoverBuilder(
                                        builder: (isHovered) {
                                          return RInputText(
                                            labelText: '',
                                            controller: connectionNameController,
                                            //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                            maxLines: 1,
                                            isEndContainerShow: true,
                                            height: isConnectionNameErrorShow?50:30,
                                            enabled: true,
                                            cursorColor: AppThemes.color9,
                                            textColor: AppThemes.color9,
                                            bgColor: isConnectionNameErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                            isSetting: true,
                                            textFieldDecorationFilled: true,
                                            hintTextColor: AppThemes.color8,
                                            borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                            focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                            borderType: BorderType.Default,
                                            contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                            errorMessage: "Enter Connection Name",
                                            isValidationRequired: true,
                                            fontSize: 12,
                                            verticalGap: 14,
                                            cornerRadius: 4,
                                            hintTextString: "Connection Name",
                                            borderWidth: 1,
                                            fontWeight: FontWeight.w400,
                                            inputType: InputType.Text,
                                            isDropDownShow: false,
                                            inputTextSuffixShow: false,
                                            onEditingComplete: () {},
                                            onValued: (val) {},
                                            onChange: (String value) async {
                                            },
                                          );
                                        }
                                    );
                                  }
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RText(
                                text: "Connection Method",
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: AppThemes.color9
                                ),
                              ),
                              const SizedBox(height: 10),
                              RPopupMenuButton(
                                tooltip: "",
                                padding: EdgeInsets.zero,
                                backgroundColor: AppThemes.color5,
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
                                    _formatController.text = item;
                                    selectedFormatSetsList.value = item;

                                  };
                                }),
                                child: HoverBuilder(
                                    builder: (isHovered) {
                                      return IgnorePointer(
                                          ignoring: true,
                                          child: RInputText(
                                            readOnly: true,
                                            isDense: true,
                                            maxLines: 1,
                                            controller: _formatController,
                                            labelText: '',
                                            isEndContainerShow: true,
                                            height: 30,
                                            width: MediaQuery.of(context).size.width-leftPanelWidth.value-37.5,
                                            isValidationRequired: false,
                                            contentPadding: const EdgeInsets.only(
                                                left: 10.0, top: 4.0, right: 0, bottom: 4),
                                            enabled: true,
                                            textColor: AppThemes.color9,
                                            cursorColor: AppThemes.color9,
                                            bgColor: AppThemes.color2,
                                            textFieldDecorationFilled:true,
                                            hintTextColor: AppThemes.color8,
                                            borderColor: isHovered? AppThemes.blueHoverColor : AppThemes.color4,
                                            focusColor: AppThemes.color4,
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
                      ],
                    )
                  ],
                ),
              )
          ),
        )
    );
  }


}





