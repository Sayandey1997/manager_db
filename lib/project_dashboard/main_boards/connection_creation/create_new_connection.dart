import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_bloc.dart';
import 'package:kuick_diagram/project_dashboard/bloc/project_state.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/connection_creation/tcp_ip_page.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/connection_creation/tcp_ip_ssh_page.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
ValueNotifier<bool> isConnectionNameErrorShow = ValueNotifier<bool>(false);
class CreateNewConnection extends StatefulWidget{
  final void Function()? onPageRemoveTap;
  final String type;
  final ConnectionData? connectionData;
  const CreateNewConnection({super.key,this.onPageRemoveTap, required this.type, this.connectionData});

  @override
  State<CreateNewConnection> createState() => _CreateNewConnectionState();
}

class _CreateNewConnectionState extends State<CreateNewConnection> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _formatController = TextEditingController();
  ValueNotifier<String> selectedFormatSetsList = ValueNotifier<String>("Standard (TCP/IP)");
  /*List<String> formatSets = [
    'Standard (TCP/IP)',
    'Standard TCP/IP over SSH',
  ];*/
  List<String> formatSets = [
    'Standard (TCP/IP)'
  ];

  TextEditingController connectionNameController = TextEditingController();




  @override
  void initState() {
    super.initState();
    _formatController.text = selectedFormatSetsList.value;
    if(widget.type=="edit" && widget.connectionData!=null){
      connectionNameController.text=widget.connectionData!.connectionName!;
      _formatController.text=widget.connectionData!.connectionMethod!;
    }
  }

  @override
  Widget build(BuildContext context) {
    checkToken();
    return BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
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
                        left: 30,
                        right: 30,
                        top: 30
                    ),
                    child: Form(
                      key: _formKey,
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
                                  text: widget.type=="create"?"Setup New Connections":"Edit Connection",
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
                                    const SizedBox(height: 11),
                                    ValueListenableBuilder<bool>(
                                        valueListenable: isConnectionNameErrorShow,
                                        builder: (context,isConnectionNameErrorShows,child) {
                                          return HoverBuilder(
                                              builder: (isHovered) {
                                                return RInputText(
                                                  labelText: '',
                                                  controller: connectionNameController,
                                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                                  maxLines: 1,
                                                  isEndContainerShow: true,
                                                  height: isConnectionNameErrorShows?50:30,
                                                  enabled: true,
                                                  cursorColor: AppThemes.color9,
                                                  textColor: AppThemes.color9,
                                                  bgColor: isConnectionNameErrorShows? ColorConstants.transparent : ColorConstants.transparent,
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
                                                    if(_formKey.currentState!.validate()) {
                                                      isConnectionNameErrorShow.value=false;
                                                    }else{
                                                      if(value.isEmpty){
                                                        isConnectionNameErrorShow.value=true;
                                                      }else{
                                                        isConnectionNameErrorShow.value=false;
                                                      }
                                                    }
                                                  },
                                                );
                                              }
                                          );
                                        }
                                    ),
                                    const SizedBox(height: 13),
                                    RText(
                                      text: "Type a name for the connection",
                                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: AppThemes.color8
                                      ),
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
                                      constraints: BoxConstraints.tightFor(width: (MediaQuery.of(context).size.width-leftPanelWidth.value-30)/2,),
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
                                    ),
                                    const SizedBox(height: 13),
                                    RText(
                                      text: "Method to use to connect to the RDBMS",
                                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: AppThemes.color8
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height:30,),
                          Container(
                            width: double.infinity,
                            height: 0.5,
                            decoration: BoxDecoration(
                              color: AppThemes.color8,
                            ),
                          ),
                          SizedBox(height:30,),
                          ValueListenableBuilder<String>(
                            valueListenable: selectedFormatSetsList,
                            builder: (context, _selectedFormatSetsList, child) {
                            return _selectedFormatSetsList == "Standard (TCP/IP)" ?
                              TcpIpPage(
                                formKey: _formKey,
                                connectionData: widget.connectionData,
                                type: widget.type,
                                connectionNameController: connectionNameController,
                                formatController: _formatController,
                                onPageRemoveTap:(){
                                  if(widget.onPageRemoveTap != null) {
                                    widget.onPageRemoveTap!();
                                  }
                                }
                              )
                              : TcpIpSSHPage(
                                formKey: _formKey,
                                connectionData: widget.connectionData,
                                type: widget.type,
                                connectionNameController: connectionNameController,
                                formatController: _formatController
                              );
                            }
                          )
                        ],
                      ),
                    ),
                  )
              ),
            )
        );
      }
    );
  }
  Future<void> checkToken() async {
    final loggedInUserId = await HiveDBService().hiveGetString(HiveConstants.userId);
    final workspaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId);

    if (loggedInUserId == null || loggedInUserId.isEmpty || workspaceId == null || workspaceId.isEmpty) {
      doLogout(ctx!, "Invalid Token!", "2");
    }

  }
}

class ValueListenableBuilder2<A, B> extends StatelessWidget {
  final ValueListenable<A> first;
  final ValueListenable<B> second;
  final Widget Function(BuildContext, A, B, Widget?) builder;

  const ValueListenableBuilder2({
    super.key,
    required this.first,
    required this.second,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<A>(
      valueListenable: first,
      builder: (context, valueA, _) {
        return ValueListenableBuilder<B>(
          valueListenable: second,
          builder: (context, valueB, child) {
            return builder(context, valueA, valueB, child);
          },
        );
      },
    );
  }

}





