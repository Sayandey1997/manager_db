import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/connection_creation/create_new_connection.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_radio.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_switch.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';

class TcpIpSSHPage extends StatefulWidget{
  final GlobalKey<FormState> formKey;
  final TextEditingController connectionNameController;
  final TextEditingController formatController;
  final ConnectionData? connectionData;
  final String? type;
  const TcpIpSSHPage({super.key, required this.formKey, required this.connectionNameController, required this.formatController,
     this.connectionData,this.type});

  @override
  State<TcpIpSSHPage> createState() => _TcpIpPageState();
}

class _TcpIpPageState extends State<TcpIpSSHPage> with TickerProviderStateMixin {
  TabController? tabController;
  final List<bool> _isHovered = [false, false,false];
  List<String> tabTitles = ['Parameters','SSL','Advanced'];
  // Controls which tab is active
  final ValueNotifier<int> activeIndexNotifier = ValueNotifier<int>(0);

// Controls hover state for each tab
  late final List<ValueNotifier<bool>> isHoveredList;

  final TextEditingController _useSSlController = TextEditingController();
  ValueNotifier<String> selectedUseSSlList = ValueNotifier<String>("If available");
  List<String> useSSlSets = [
    'No',
    'If available',
    'Require',
    'Require and Verify CA',
    'Require and Verify CA Identity',
  ];

  ValueNotifier<bool> _isSshHostNameErrorShow = ValueNotifier<bool>(false);
  TextEditingController sshHostNameController = TextEditingController();
  ValueNotifier<bool> _isSshUserNameErrorShow = ValueNotifier<bool>(false);
  TextEditingController sshUserNameController = TextEditingController();
  ValueNotifier<bool> _isSshPasswordErrorShow = ValueNotifier<bool>(false);
  TextEditingController sshPasswordController = TextEditingController();
  ValueNotifier<bool> _isSshKeyFileErrorShow = ValueNotifier<bool>(false);
  TextEditingController sshKeyFileController = TextEditingController();
  ValueNotifier<bool> _isMySqlHostNameErrorShow = ValueNotifier<bool>(false);
  TextEditingController mySqlHostNameController = TextEditingController();
  ValueNotifier<bool> _isMySqlHostPortNameErrorShow = ValueNotifier<bool>(false);
  TextEditingController mySqlPortNameController = TextEditingController();
  ValueNotifier<bool> _isUserNameErrorShow = ValueNotifier<bool>(false);
  TextEditingController userNameController = TextEditingController();
  ValueNotifier<bool> _isPasswordErrorShow = ValueNotifier<bool>(false);
  TextEditingController passwordController = TextEditingController();
  ValueNotifier<bool> _isschemaNameErrorShow = ValueNotifier<bool>(false);
  TextEditingController schemaNameController = TextEditingController();

  ValueNotifier<bool> _isSslKeyFileErrorShow = ValueNotifier<bool>(false);
  TextEditingController sslKeyFileController = TextEditingController();
  ValueNotifier<bool> _isSslCertFileErrorShow = ValueNotifier<bool>(false);
  TextEditingController sslCertFileController = TextEditingController();
  ValueNotifier<bool> _isSslCaFileErrorShow = ValueNotifier<bool>(false);
  TextEditingController sslCaFileController = TextEditingController();
  ValueNotifier<bool> _isSslCipherFileErrorShow = ValueNotifier<bool>(false);
  TextEditingController sslCipherFileController = TextEditingController();

  ValueNotifier<bool> _isTimeoutErrorShow = ValueNotifier<bool>(false);
  TextEditingController timeoutController = TextEditingController();
  ValueNotifier<bool> _isSqlModeErrorShow = ValueNotifier<bool>(false);
  TextEditingController sqlModeController = TextEditingController();
  TextEditingController otherController = TextEditingController();
  ValueNotifier<bool> isCompressionProtocol = ValueNotifier<bool>(false);
  ValueNotifier<bool> isAnsiQuotes = ValueNotifier<bool>(false);
  ValueNotifier<bool> isEnableCleartextAuthPlugin = ValueNotifier<bool>(false);

  ScrollController columnHorizontalScrollController = ScrollController();
  ScrollController columnHorizontalScrollController1 = ScrollController();
  ScrollController columnHorizontalScrollController2 = ScrollController();
  ScrollController columnHorizontalScrollController4 = ScrollController();
  ScrollController columnHorizontalScrollController5 = ScrollController();
  ScrollController columnHorizontalScrollController6 = ScrollController();

  @override
  void initState() {
    super.initState();
    isHoveredList = List.generate(3, (_) => ValueNotifier<bool>(false));
    _useSSlController.text = selectedUseSSlList.value;
    tabController = TabController(vsync: this, length: tabTitles.length);
    tabController?.addListener(() {
      _handleTabSelection(tabController);
    });
  }
  void _handleTabSelection(TabController? tabController) {
    activeIndexNotifier.value = tabController!.index;
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _customTabView(context),
        SizedBox(height: 30,),
        getTabBody(),
        Row(
          children: [
            Expanded(
              flex: 7,
              child: Align(
                alignment: Alignment.topLeft,
                child:  ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: Scrollbar(
                    controller: columnHorizontalScrollController5,
                    interactive: true,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      controller: columnHorizontalScrollController5,
                      child: Container(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HoverBuilder(
                                builder: (isHovered) {
                                  return RContainerButton(
                                    isLoading: false,
                                    loadingWidget: const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                      ),
                                    ),
                                    innerPadding: EdgeInsets.only(left: 10,right: 10),
                                    text: "Configure Server Management...",
                                    height: 31,
                                    width: 224,
                                    decoration: BoxDecoration(
                                      color: ColorConstants.transparent,
                                      border: Border.all(
                                        color: isHovered? AppThemes.color9 : AppThemes.color8,
                                        width: 1, // Border width
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    borderRadius: 4.0,
                                    isIconSvg: false,
                                    svgIconLeft: Padding(
                                      padding: const EdgeInsets.only(left:5.0),
                                      child: RSVGIcon(
                                        imageName: "contact_plus",
                                        imagePath: "svg",
                                        color: AppThemes.color8,
                                        height: 15,
                                        width: 15,
                                      ),
                                    ),
                                    textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: isHovered? AppThemes.color9:AppThemes.color8,
                                    ),
                                    onPressed: (){},
                                  );
                                }
                            ),
                            SizedBox(width: 10,),
                            HoverBuilder(
                                builder: (isHovered) {
                                  return RContainerButton(
                                    isLoading: false,
                                    loadingWidget: const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                      ),
                                    ),
                                    innerPadding: EdgeInsets.only(left: 10,right: 10),
                                    text: "Test Connection",
                                    height: 31,
                                    width: 224,
                                    decoration: BoxDecoration(
                                      color: ColorConstants.transparent,
                                      border: Border.all(
                                        color: isHovered? AppThemes.color9 : AppThemes.color8,
                                        width: 1, // Border width
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    borderRadius: 4.0,
                                    isIconSvg: false,
                                    svgIconLeft: Padding(
                                      padding: const EdgeInsets.only(left:5.0),
                                      child: RSVGIcon(
                                        imageName: "contact_plus",
                                        imagePath: "svg",
                                        color: AppThemes.color8,
                                        height: 15,
                                        width: 15,
                                      ),
                                    ),
                                    textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: isHovered? AppThemes.color9:AppThemes.color8,
                                    ),
                                    onPressed: (){},
                                  );
                                }
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 5,),
            Expanded(
              flex: 3,
              child: Align(
                alignment: Alignment.topRight,
                child:  ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: Scrollbar(
                    controller: columnHorizontalScrollController4,
                    interactive: true,
                    child: SingleChildScrollView(
                      controller: columnHorizontalScrollController4,
                      scrollDirection: Axis.horizontal,
                      child: Container(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HoverBuilder(
                                builder: (isHovered) {
                                  return RContainerButton(
                                    isLoading: false,
                                    loadingWidget: const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                      ),
                                    ),
                                    innerPadding: EdgeInsets.only(left: 10,right: 10),
                                    text: "Cancel",
                                    height: 31,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      color: ColorConstants.transparent,
                                      border: Border.all(
                                        color: isHovered? AppThemes.color9 : AppThemes.color8,
                                        width: 1, // Border width
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    borderRadius: 4.0,
                                    isIconSvg: false,
                                    svgIconLeft: Padding(
                                      padding: const EdgeInsets.only(left:5.0),
                                      child: RSVGIcon(
                                        imageName: "contact_plus",
                                        imagePath: "svg",
                                        color: AppThemes.color8,
                                        height: 15,
                                        width: 15,
                                      ),
                                    ),
                                    textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: isHovered? AppThemes.color9:AppThemes.color8,
                                    ),
                                    onPressed: (){

                                    },
                                  );
                                }
                            ),
                            SizedBox(width: 5,),
                            HoverBuilder(
                                builder: (isHovered) {
                                  return RContainerButton(
                                      isLoading: false,
                                      loadingWidget: const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                        ),
                                      ),
                                      innerPadding: EdgeInsets.only(left: 10,right: 10),
                                      text: "Ok",
                                      height: 31,
                                      width: 72,
                                      bgColor:  isHovered ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                                      borderRadius: 4.0,
                                      isIconSvg: false,
                                      svgIconLeft: Padding(
                                        padding: const EdgeInsets.only(left:5.0),
                                        child: RSVGIcon(
                                          imageName: "contact_plus",
                                          imagePath: "svg",
                                          color: AppThemes.fixColor3,
                                          height: 15,
                                          width: 15,
                                        ),
                                      ),
                                      textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: AppThemes.fixColor1,
                                      ),
                                      onPressed: () {}
                                  );
                                }
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height:48,),
      ],
    );
  }
  Widget _customTabView(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return Container(
          width: 388,
          decoration: BoxDecoration(
            color: AppThemes.color3,
            borderRadius: BorderRadius.circular(6),
          ),
          padding: const EdgeInsets.all(3),
          child: Row(
            children: [
              Expanded(child: _buildTabItem(title: "Parameters", index: 0)),
              const SizedBox(width: 3),
              Expanded(child: _buildTabItem(title: "SSL", index: 1)),
              const SizedBox(width: 3),
              Expanded(child: _buildTabItem(title: "Advanced", index: 2)),
            ],
          ),
        );
      },
    );
  }


  Widget _buildTabItem({
    required String title,
    required int index,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => isHoveredList[index].value = true,
      onExit: (_) => isHoveredList[index].value = false,
      child: InkWell(
        onTap: () {
          tabController?.animateTo(index);
          activeIndexNotifier.value = index;
        },
        borderRadius: BorderRadius.circular(6),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: ValueListenableBuilder2<int, bool>(
          first: activeIndexNotifier,
          second: isHoveredList[index],
          builder: (context, activeIndex, isHovered, _) {
            final isActive = activeIndex == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeInOut,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isActive
                    ? (isHovered ? AppThemes.color5 : AppThemes.color7)
                    : (isHovered ? AppThemes.color6 : Colors.transparent),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                title,
                style: AppThemes.frontStyle12().copyWith(
                  fontWeight: FontWeight.w300,
                  color: isActive ? AppThemes.color9 : AppThemes.color8,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget getTabBody() {
    return ValueListenableBuilder<int>(
      valueListenable: activeIndexNotifier,
      builder: (context, index, _) {
        if (index == 0) {
          return _parameterView(context);
        }
        else if (index == 1) {
          return _sslView(context);
        }
        else if (index == 2) {
          return _advancedView(context);
        }
        return const SizedBox();
      },
    );
  }


  Widget _parameterView(BuildContext context) {
    return Column(
        children: [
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
                      text: "SSH Hostname",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isSshHostNameErrorShow,
                        builder: (context,isSshHostNameErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: sshHostNameController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isSshHostNameErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isSshHostNameErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter Connection Name",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "127.0.0.1",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "SSH server hostname, with optional port number.",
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
                      text: "SSH Username",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isSshUserNameErrorShow,
                        builder: (context,isSshUserNameErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: sshUserNameController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isSshUserNameErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isSshUserNameErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter SSH Username",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "User",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "Name of the SSH user to connect with.",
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
                      text: "SSH Password",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isSshPasswordErrorShow,
                        builder: (context,isSshPasswordErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: sshPasswordController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isSshPasswordErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isSshPasswordErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter SSH Password",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "Store in Vault",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "SSH user password to connect to the SSH tunnel.",
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color8
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.color9
                    ),
                  ),
                  const SizedBox(height: 11),
                  HoverBuilder(
                      builder: (isHovered) {
                        return RContainerButton(
                          isLoading: false,
                          loadingWidget: const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                            ),
                          ),
                          innerPadding: EdgeInsets.only(left: 10,right: 10),
                          text: "Clear",
                          height: 31,
                          width: 80,
                          decoration: BoxDecoration(
                            color: ColorConstants.transparent,
                            border: Border.all(
                              color: isHovered? AppThemes.color9 : AppThemes.color4,
                              width: 1, // Border width
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          borderRadius: 4.0,
                          isIconSvg: false,
                          svgIconLeft: Padding(
                            padding: const EdgeInsets.only(left:5.0),
                            child: RSVGIcon(
                              imageName: "contact_plus",
                              imagePath: "svg",
                              color: AppThemes.color8,
                              height: 15,
                              width: 15,
                            ),
                          ),
                          textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                            fontWeight: FontWeight.w400,
                            color: isHovered? AppThemes.color9:AppThemes.color8,
                          ),
                          onPressed: (){},
                        );
                      }
                  )
                ],
              ),
            ],
          ),
          SizedBox(height:30,),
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
                      text: "SSH Key File",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isSshKeyFileErrorShow,
                        builder: (context,isSshKeyFileErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: sshKeyFileController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isSshKeyFileErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isSshKeyFileErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter SSH Key File",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "root",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "Path to SSH private key file.",
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color8
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.color9
                    ),
                  ),
                  const SizedBox(height: 11),
                  HoverBuilder(
                      builder: (isHovered) {
                        return RContainerButton(
                          isLoading: false,
                          loadingWidget: const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                            ),
                          ),
                          innerPadding: EdgeInsets.only(left: 10,right: 10),
                          text: "...",
                          height: 31,
                          width: 80,
                          decoration: BoxDecoration(
                            color: ColorConstants.transparent,
                            border: Border.all(
                              color: isHovered? AppThemes.color9 : AppThemes.color4,
                              width: 1, // Border width
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          borderRadius: 4.0,
                          isIconSvg: false,
                          svgIconLeft: Padding(
                            padding: const EdgeInsets.only(left:5.0),
                            child: RSVGIcon(
                              imageName: "contact_plus",
                              imagePath: "svg",
                              color: AppThemes.color8,
                              height: 15,
                              width: 15,
                            ),
                          ),
                          textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                            fontWeight: FontWeight.w400,
                            color: isHovered? AppThemes.color9:AppThemes.color8,
                          ),
                          onPressed: (){},
                        );
                      }
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height:30,),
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
                      text: "MySQL Hostname",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isMySqlHostNameErrorShow,
                        builder: (context,isMySqlHostNameErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: mySqlHostNameController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isMySqlHostNameErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isMySqlHostNameErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter MySQL Hostname",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "127.0.0.1",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "MySQL server host relative to the SSH server.",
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
                      text: "MySQL Server Port",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isMySqlHostPortNameErrorShow,
                        builder: (context,isMySqlHostPortNameErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: mySqlPortNameController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isMySqlHostPortNameErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isMySqlHostPortNameErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter MySQL Server Port",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "3306",
                                  borderWidth: 1,
                                  fontWeight: FontWeight.w400,
                                  inputType: InputType.Number,
                                  maxLength: 500,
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
                    const SizedBox(height: 13),
                    RText(
                      text: "TCP/IP port of the MySQL server.",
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
                      text: "User Name",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isUserNameErrorShow,
                        builder: (context,isUserNameErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: userNameController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isUserNameErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isUserNameErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter User Name",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "root",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "Name of the user to connect with.",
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
                      text: "Password",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isPasswordErrorShow,
                        builder: (context,isPasswordErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: passwordController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isPasswordErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isPasswordErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter Password",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "Store in Vault",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "The MySQL user's password. Will be requested later if not set.",
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color8
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RText(
                    text: "",
                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppThemes.color9
                    ),
                  ),
                  const SizedBox(height: 11),
                  HoverBuilder(
                      builder: (isHovered) {
                        return RContainerButton(
                          isLoading: false,
                          loadingWidget: const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                            ),
                          ),
                          innerPadding: EdgeInsets.only(left: 10,right: 10),
                          text: "Clear",
                          height: 31,
                          width: 80,
                          decoration: BoxDecoration(
                            color: ColorConstants.transparent,
                            border: Border.all(
                              color: isHovered? AppThemes.color9 : AppThemes.color4,
                              width: 1, // Border width
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          borderRadius: 4.0,
                          isIconSvg: false,
                          svgIconLeft: Padding(
                            padding: const EdgeInsets.only(left:5.0),
                            child: RSVGIcon(
                              imageName: "contact_plus",
                              imagePath: "svg",
                              color: AppThemes.color8,
                              height: 15,
                              width: 15,
                            ),
                          ),
                          textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                            fontWeight: FontWeight.w400,
                            color: isHovered? AppThemes.color9:AppThemes.color8,
                          ),
                          onPressed: (){},
                        );
                      }
                  )
                ],
              ),
            ],
          ),
          SizedBox(height:30,),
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
                      text: "Default Schema",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isschemaNameErrorShow,
                        builder: (context,isSchemaNameErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: schemaNameController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isSchemaNameErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isSchemaNameErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter Default Schema",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "Default Schema",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "The schema to use as default schema. Leave blank to select it later.",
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
          SizedBox(height:48,),
        ]
    );
  }
  Widget _sslView(BuildContext context) {
    return Column(
        children: [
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
                      text: "Use SSL",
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
                      children: List.generate(useSSlSets.length, (idx) {
                        final item = useSSlSets[idx];
                        return ValueListenableBuilder<String>(
                            valueListenable: selectedUseSSlList,
                            builder: (context, _selectedUseSSlList, child) {
                              final isSelected = item == _selectedUseSSlList;
                              return Container(
                                width: double.infinity,
                                color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                child: ScrollConfiguration(
                                  behavior: MyCustomScrollBehavior(),
                                  child: Scrollbar(
                                    controller: columnHorizontalScrollController5,
                                    interactive: true,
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
                                ),
                              );
                            }
                        );
                      }),
                      onTap: List.generate(useSSlSets.length, (selectedIndex) {
                        final item = useSSlSets[selectedIndex];
                        return () {
                          _useSSlController.text = item;
                          selectedUseSSlList.value = item;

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
                                  controller: _useSSlController,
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
                      text: "Turns on SSL encryption. Connection will fail if SSL is not available.",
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "SSL Key File",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color9
                            ),
                          ),
                          const SizedBox(height: 11),
                          ValueListenableBuilder<bool>(
                              valueListenable: _isSslKeyFileErrorShow,
                              builder: (context,isSslKeyFileErrorShow,child) {
                                return HoverBuilder(
                                    builder: (isHovered) {
                                      return RInputText(
                                        labelText: '',
                                        controller: sslKeyFileController,
                                        //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: isSslKeyFileErrorShow?50:30,
                                        enabled: true,
                                        cursorColor: AppThemes.color9,
                                        textColor: AppThemes.color9,
                                        bgColor: isSslKeyFileErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                        isSetting: true,
                                        textFieldDecorationFilled: true,
                                        hintTextColor: AppThemes.color8,
                                        borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                        focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                        borderType: BorderType.Default,
                                        contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                        errorMessage: "Enter SSL Key File",
                                        isValidationRequired: false,
                                        fontSize: 12,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "Enter SSL Key File",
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
                          const SizedBox(height: 13),
                          RText(
                            text: "Path to Client Key file for SSL",
                            style: TextStyleTypography.typoNormalStyle12.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color8
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RText(
                          text: "",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppThemes.color9
                          ),
                        ),
                        const SizedBox(height: 11),
                        HoverBuilder(
                            builder: (isHovered) {
                              return RContainerButton(
                                isLoading: false,
                                loadingWidget: const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                  ),
                                ),
                                innerPadding: EdgeInsets.only(left: 10,right: 10),
                                text: "...",
                                height: 31,
                                width: 80,
                                decoration: BoxDecoration(
                                  color: ColorConstants.transparent,
                                  border: Border.all(
                                    color: isHovered? AppThemes.color9 : AppThemes.color4,
                                    width: 1, // Border width
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                borderRadius: 4.0,
                                isIconSvg: false,
                                svgIconLeft: Padding(
                                  padding: const EdgeInsets.only(left:5.0),
                                  child: RSVGIcon(
                                    imageName: "contact_plus",
                                    imagePath: "svg",
                                    color: AppThemes.color8,
                                    height: 15,
                                    width: 15,
                                  ),
                                ),
                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: isHovered? AppThemes.color9:AppThemes.color8,
                                ),
                                onPressed: (){},
                              );
                            }
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height:30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "SSL CERT File",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color9
                            ),
                          ),
                          const SizedBox(height: 11),
                          ValueListenableBuilder<bool>(
                              valueListenable: _isSslCertFileErrorShow,
                              builder: (context,isSslCertFileErrorShow,child) {
                                return HoverBuilder(
                                    builder: (isHovered) {
                                      return RInputText(
                                        labelText: '',
                                        controller: sslCertFileController,
                                        //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: isSslCertFileErrorShow?50:30,
                                        enabled: true,
                                        cursorColor: AppThemes.color9,
                                        textColor: AppThemes.color9,
                                        bgColor: isSslCertFileErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                        isSetting: true,
                                        textFieldDecorationFilled: true,
                                        hintTextColor: AppThemes.color8,
                                        borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                        focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                        borderType: BorderType.Default,
                                        contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                        errorMessage: "Enter SSL CERT File",
                                        isValidationRequired: false,
                                        fontSize: 12,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "Enter SSL CERT File",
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
                          const SizedBox(height: 13),
                          RText(
                            text: "Path to Client Certificate file for SSL.",
                            style: TextStyleTypography.typoNormalStyle12.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color8
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RText(
                          text: "",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppThemes.color9
                          ),
                        ),
                        const SizedBox(height: 11),
                        HoverBuilder(
                            builder: (isHovered) {
                              return RContainerButton(
                                isLoading: false,
                                loadingWidget: const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                  ),
                                ),
                                innerPadding: EdgeInsets.only(left: 10,right: 10),
                                text: "...",
                                height: 31,
                                width: 80,
                                decoration: BoxDecoration(
                                  color: ColorConstants.transparent,
                                  border: Border.all(
                                    color: isHovered? AppThemes.color9 : AppThemes.color4,
                                    width: 1, // Border width
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                borderRadius: 4.0,
                                isIconSvg: false,
                                svgIconLeft: Padding(
                                  padding: const EdgeInsets.only(left:5.0),
                                  child: RSVGIcon(
                                    imageName: "contact_plus",
                                    imagePath: "svg",
                                    color: AppThemes.color8,
                                    height: 15,
                                    width: 15,
                                  ),
                                ),
                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: isHovered? AppThemes.color9:AppThemes.color8,
                                ),
                                onPressed: (){},
                              );
                            }
                        )
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "SSL CA File",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color9
                            ),
                          ),
                          const SizedBox(height: 11),
                          ValueListenableBuilder<bool>(
                              valueListenable: _isSslCaFileErrorShow,
                              builder: (context,isSslCaFileErrorShow,child) {
                                return HoverBuilder(
                                    builder: (isHovered) {
                                      return RInputText(
                                        labelText: '',
                                        controller: sslCaFileController,
                                        //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: isSslCaFileErrorShow?50:30,
                                        enabled: true,
                                        cursorColor: AppThemes.color9,
                                        textColor: AppThemes.color9,
                                        bgColor: isSslCaFileErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                        isSetting: true,
                                        textFieldDecorationFilled: true,
                                        hintTextColor: AppThemes.color8,
                                        borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                        focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                        borderType: BorderType.Default,
                                        contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                        errorMessage: "Enter SSL CA File",
                                        isValidationRequired: false,
                                        fontSize: 12,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "Enter SSL CA File",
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
                          const SizedBox(height: 13),
                          RText(
                            text: "Path to Certificate Authority file for SSL.",
                            style: TextStyleTypography.typoNormalStyle12.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color8
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RText(
                          text: "",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppThemes.color9
                          ),
                        ),
                        const SizedBox(height: 11),
                        HoverBuilder(
                            builder: (isHovered) {
                              return RContainerButton(
                                isLoading: false,
                                loadingWidget: const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                  ),
                                ),
                                innerPadding: EdgeInsets.only(left: 10,right: 10),
                                text: "...",
                                height: 31,
                                width: 80,
                                decoration: BoxDecoration(
                                  color: ColorConstants.transparent,
                                  border: Border.all(
                                    color: isHovered? AppThemes.color9 : AppThemes.color4,
                                    width: 1, // Border width
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                borderRadius: 4.0,
                                isIconSvg: false,
                                svgIconLeft: Padding(
                                  padding: const EdgeInsets.only(left:5.0),
                                  child: RSVGIcon(
                                    imageName: "contact_plus",
                                    imagePath: "svg",
                                    color: AppThemes.color8,
                                    height: 15,
                                    width: 15,
                                  ),
                                ),
                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: isHovered? AppThemes.color9:AppThemes.color8,
                                ),
                                onPressed: (){},
                              );
                            }
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height:30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "SSL Cipher",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color9
                            ),
                          ),
                          const SizedBox(height: 11),
                          ValueListenableBuilder<bool>(
                              valueListenable: _isSslCipherFileErrorShow,
                              builder: (context,isSslCipherFileErrorShow,child) {
                                return HoverBuilder(
                                    builder: (isHovered) {
                                      return RInputText(
                                        labelText: '',
                                        controller: sslCipherFileController,
                                        //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: isSslCipherFileErrorShow?50:30,
                                        enabled: true,
                                        cursorColor: AppThemes.color9,
                                        textColor: AppThemes.color9,
                                        bgColor: isSslCipherFileErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                        isSetting: true,
                                        textFieldDecorationFilled: true,
                                        hintTextColor: AppThemes.color8,
                                        borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                        focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                        borderType: BorderType.Default,
                                        contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                        errorMessage: "Enter SSL Cipher",
                                        isValidationRequired: false,
                                        fontSize: 12,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "Enter SSL Cipher",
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
                          const SizedBox(height: 13),
                          RText(
                            text: "Optional: separated list of permissible ciphers to use for SSL encryption.",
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
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color9
                            ),
                          ),
                          const SizedBox(height: 11),
                          HoverBuilder(
                              builder: (isHovered) {
                                return RContainerButton(
                                  isLoading: false,
                                  loadingWidget: const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                    ),
                                  ),
                                  innerPadding: EdgeInsets.only(left: 10,right: 10),
                                  text: "SSL Wizard...",
                                  height: 31,
                                  decoration: BoxDecoration(
                                    color: ColorConstants.transparent,
                                    border: Border.all(
                                      color: isHovered? AppThemes.color9 : AppThemes.color4,
                                      width: 1, // Border width
                                    ),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  borderRadius: 4.0,
                                  isIconSvg: false,
                                  alignment: Alignment.centerLeft,
                                  svgIconLeft: Padding(
                                    padding: const EdgeInsets.only(left:5.0),
                                    child: RSVGIcon(
                                      imageName: "contact_plus",
                                      imagePath: "svg",
                                      color: AppThemes.color8,
                                      height: 15,
                                      width: 15,
                                    ),
                                  ),
                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: isHovered? AppThemes.color9:AppThemes.color8,
                                  ),
                                  onPressed: (){},
                                );
                              }
                          )
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: "",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.color9
                            ),
                          ),
                          const SizedBox(height: 11),
                          HoverBuilder(
                              builder: (isHovered) {
                                return RContainerButton(
                                  isLoading: false,
                                  loadingWidget: const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                    ),
                                  ),
                                  innerPadding: EdgeInsets.only(left: 10,right: 10),
                                  text: "Files...",
                                  height: 31,
                                  decoration: BoxDecoration(
                                    color: ColorConstants.transparent,
                                    border: Border.all(
                                      color: isHovered? AppThemes.color9 : AppThemes.color4,
                                      width: 1, // Border width
                                    ),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  borderRadius: 4.0,
                                  isIconSvg: false,
                                  alignment: Alignment.centerLeft,
                                  svgIconLeft: Padding(
                                    padding: const EdgeInsets.only(left:5.0),
                                    child: RSVGIcon(
                                      imageName: "contact_plus",
                                      imagePath: "svg",
                                      color: AppThemes.color8,
                                      height: 15,
                                      width: 15,
                                    ),
                                  ),
                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: isHovered? AppThemes.color9:AppThemes.color8,
                                  ),
                                  onPressed: (){},
                                );
                              }
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height:48,),
        ]
    );
  }
  Widget _advancedView(BuildContext context) {
    return Column(
        children: [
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
                    ValueListenableBuilder<bool>(
                        valueListenable: isCompressionProtocol,
                        builder: (context, isCompressionProtocols, _) {
                        return ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: Scrollbar(
                            controller: columnHorizontalScrollController1,
                            interactive: true,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              controller: columnHorizontalScrollController1,
                              child: Container(
                                height: 25,
                                child: RCheckBox(
                                  value: isCompressionProtocols,
                                  onChanged: (value) {
                                    isCompressionProtocol.value = value;
                                  },
                                  width: 16,
                                  height: 16,
                                  border: true,
                                  selectionColor: AppThemes.appBlueColor,
                                  unSelectionColor: ColorConstants.transparent,
                                  unSelectionBorderColor: AppThemes.color9,
                                  selectionTickColor: AppThemes.notificationCountColor,
                                  label: "Use compression protocol",
                                  labelStyle: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: AppThemes.color9
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    ),
                    const SizedBox(height: 13),
                    RText(
                      text: "Select this option for WAN connections.",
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
                    ValueListenableBuilder<bool>(
                        valueListenable: isAnsiQuotes,
                        builder: (context, isAnsiQuote, _) {
                        return  ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: Scrollbar(
                            controller: columnHorizontalScrollController2,
                            interactive: true,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              controller: columnHorizontalScrollController2,
                              child: Container(
                                height: 25,
                                child: RCheckBox(
                                  value: isAnsiQuote,
                                  onChanged: (value) {
                                    isAnsiQuotes.value=value;
                                  },
                                  width: 16,
                                  height: 16,
                                  border: true,
                                  selectionColor: AppThemes.appBlueColor,
                                  unSelectionColor: ColorConstants.transparent,
                                  unSelectionBorderColor: AppThemes.color9,
                                  selectionTickColor: AppThemes.notificationCountColor,
                                  label: "Use ANSI quotes to quote identifiers",
                                  labelStyle: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: AppThemes.color9
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    ),
                    const SizedBox(height: 13),
                    RText(
                      text: "If enabled this option overwrites the serverside settings.",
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
                    ValueListenableBuilder<bool>(
                        valueListenable: isEnableCleartextAuthPlugin,
                        builder: (context, isEnableCleartextAuthPlugins, _) {
                        return ScrollConfiguration(
                          behavior: MyCustomScrollBehavior(),
                          child: Scrollbar(
                            controller: columnHorizontalScrollController6,
                            interactive: true,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              controller: columnHorizontalScrollController6,
                              child: Container(
                                height: 25,
                                child: RCheckBox(
                                  value: isEnableCleartextAuthPlugins,
                                  onChanged: (value) {
                                    isEnableCleartextAuthPlugin.value=value;
                                  },
                                  width: 16,
                                  height: 16,
                                  border: true,
                                  selectionColor: AppThemes.appBlueColor,
                                  unSelectionColor: ColorConstants.transparent,
                                  unSelectionBorderColor: AppThemes.color9,
                                  selectionTickColor: AppThemes.notificationCountColor,
                                  label: "Enable Cleartext Authentication Plugin",
                                  labelStyle: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: AppThemes.color9
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    ),
                    const SizedBox(height: 13),
                    RText(
                      text: "Send user password in deartext. Required for some authentication methods.",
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
                      text: "SSH Compression Level",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isTimeoutErrorShow,
                        builder: (context,isTimeoutErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: timeoutController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isTimeoutErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isTimeoutErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter SSH Compression level",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "SSH Compression level",
                                  borderWidth: 1,
                                  fontWeight: FontWeight.w400,
                                  inputType: InputType.Tel,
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
                    const SizedBox(height: 13),
                    RText(
                      text: "Use compression for all incoming and outgoing data. Valid range 0-9, use 0 to disable",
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
                      text: "SQL_MODE",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    ValueListenableBuilder<bool>(
                        valueListenable: _isSqlModeErrorShow,
                        builder: (context,isSqlModeErrorShow,child) {
                          return HoverBuilder(
                              builder: (isHovered) {
                                return RInputText(
                                  labelText: '',
                                  controller: sqlModeController,
                                  //controller: TextEditingController(text: state.addTableModelClassList[index??0].tableName)..selection = TextSelection.fromPosition(TextPosition(offset: state.addTableModelClassList[index??0].tableName.length)),
                                  maxLines: 1,
                                  isEndContainerShow: true,
                                  height: isSqlModeErrorShow?50:30,
                                  enabled: true,
                                  cursorColor: AppThemes.color9,
                                  textColor: AppThemes.color9,
                                  bgColor: isSqlModeErrorShow? ColorConstants.transparent : ColorConstants.transparent,
                                  isSetting: true,
                                  textFieldDecorationFilled: true,
                                  hintTextColor: AppThemes.color8,
                                  borderColor: isHovered? AppThemes.blueHoverColor :  AppThemes.color4,
                                  focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                  borderType: BorderType.Default,
                                  contentPadding: const EdgeInsets.only(left: 10.0, top: 4.0, right: 10, bottom: 4),
                                  errorMessage: "Enter SQL_MODE",
                                  isValidationRequired: false,
                                  fontSize: 12,
                                  verticalGap: 14,
                                  cornerRadius: 4,
                                  hintTextString: "SQL_MODE",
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
                    const SizedBox(height: 13),
                    RText(
                      text: "Override the default SQL_MODE used by the server.",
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
                      text: "Others",
                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppThemes.color9
                      ),
                    ),
                    const SizedBox(height: 11),
                    HoverBuilder(
                        builder: (isHovered) {
                          return Container(
                            decoration: BoxDecoration(
                              color: ColorConstants.transparent,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(width: 0.5,color: isHovered? AppThemes.blueHoverColor :  AppThemes.color4)
                            ),
                            child: TextField(
                              controller: otherController,
                              maxLines: null,  // Allow unlimited lines
                              style: TextStyle(
                                  fontSize: 12,
                                  height: 2,
                                  fontWeight: FontWeight.w400
                              ),
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.only(left: 11.0, right: 11.0, top:11, bottom: 11),
                                constraints: BoxConstraints(
                                    minHeight: 110
                                ),

                              ),
                              onChanged: (value) {
                                //_validateQuery(value);
                              },
                              cursorColor: AppThemes.color9,
                            ),
                          );
                        }
                    ),
                    const SizedBox(height: 13),
                    RText(
                      text: "Other options for Connector/C++ as option=value pairs, one per line.",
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
          SizedBox(height:48,),
        ]
    );
  }
}






