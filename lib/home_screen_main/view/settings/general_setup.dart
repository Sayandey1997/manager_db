// import 'package:dineordercc_flutter_2/modules/common_all/common_widgets/dialogues/toast_functions.dart';
// ignore_for_file: use_build_context_synchronously, invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/models/platform_type_data_model.dart';
import 'package:kuick_diagram/home_screen_main/utils/Textfield_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/button_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/resizable_text_field.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_dropdown.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import '../../../r_widget/r_input_text.dart';
import '../../shimmer/general_setup_shimmer.dart';
import '../create_project/bloc/gen_setup_page_bloc.dart';
import '../create_project/bloc/projectEvent.dart';
import '../file_upload/bloc/file_upload_bloc.dart';
import '../file_upload/bloc/file_upload_event.dart';
import '../file_upload/pic_file.dart';
import '../workspace/workspace_widgets/upload_image_container.dart';
import 'bloc/commonheader_bloc.dart';
import 'seo.dart';

class GeneralSetup extends StatefulWidget {
  final String? leftItemClickIndex;
  final int? projectId;
  final Project project;
  final String appName;
  const GeneralSetup({super.key, required this.leftItemClickIndex, this.projectId, required this.project, required this.appName});

  @override
  State<GeneralSetup> createState() => _GeneralSetupState();
}

class _GeneralSetupState extends State<GeneralSetup> with TickerProviderStateMixin, WidgetsBindingObserver {
  final ValueNotifier<List<String>> _choosePlatformType = ValueNotifier([]);
  final ValueNotifier<bool> _isLogoUpload = ValueNotifier(true);
  // final ValueNotifier<bool> _isFavUpload = ValueNotifier(true);
  final ValueNotifier<List<String>> _selectedPrfLang = ValueNotifier([]);

  Set<String> selectedPlatforms = {};

  FocusNode focusNode = FocusNode();
  List<String> _langList = [];

  // String _appName = '';
  String _logoImageUrl = '';
  String _favIconImageUrl = '';
  String? _logoUrl;
  String? _favUrl;
  bool _editorButtonLoading = true;

  /// controllers used in this screen
  final TextEditingController _prfLangController = TextEditingController();
  TextEditingController projectNameController = TextEditingController();
  TextEditingController choosePlatformController = TextEditingController();
  TextEditingController preferredLangController = TextEditingController();
  // TextEditingController typeProjectController = TextEditingController();
  TextEditingController typeGoalController = TextEditingController();
  TextEditingController projectDescController = TextEditingController();
  TextEditingController socialIconUrlController1 = TextEditingController();
  TextEditingController socialIconUrlController2 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _selectedValue;
  final List<String> listItems = ['Portfolio', 'E-commerce', 'CRM'];

  @override
  void initState() {
    super.initState();
    context.read<FileUploadBloc>().add(FileUploadResetEvent());
    context.read<GenSetupPageBloc>().add(FetchGenSetUpDataEvent(projectId: widget.projectId ?? 0));
  }

  @override
  void dispose() {
    super.dispose();
    projectNameController.dispose();
    choosePlatformController.dispose();
    preferredLangController.dispose();
    // typeProjectController.dispose();
    typeGoalController.dispose();
    projectDescController.dispose();
    socialIconUrlController1.dispose();
    socialIconUrlController2.dispose();
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    EasyLoading.show();
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    PicFileResult result = await pickFiles(
        context: context, projectId: widget.projectId.toString(), workspaceId: workSpaceId, uploadType: "branding", isLogo: isLogoUpload);

    if (result.url != null) {
      showToastMessage(context, result.status ?? false, result.msg);
    } else {
      showToastMessage(context, result.status ?? false, result.msg);
    }
    EasyLoading.dismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RContainer(
        color: AppThemes.color2,
        height: double.infinity,
        width: double.infinity,
        child: Form(
          key: _formKey,
          child: RColumn(
            children: [
              Expanded(
                child: RContainer(
                    bgColor: AppThemes.color2,
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // CommonHeader(text: getProjectBloc?.state.items.where((e) => e.cmsProjectId == widget.projectId).firstOrNull ?.cmsProjectName ?? "Untitled Project", onSave: () {}, projectId: widget.projectId ?? 0,),
                            // CommonHeader(onSave: () {}, projectId: widget.projectId ?? 0),
                            CommonHeader(appName: widget.appName, project: widget.project, isLoading: _editorButtonLoading),
                            SizedBox(height: 30),
                            Divider(color: AppThemes.color7, height: 1),
                            SizedBox(height: 30.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CommonTemplateText(
                                        text: "General Setup",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(height: 10.0),
                                      CommonTemplateText(
                                        text:
                                            "Start by entering key details like your website’s name, type, and purpose to set the foundation for your site.",
                                        textType: TextType.headingSubTitle,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30.0),

                            /* ----------------------- Shimmer Loading Starts here ---------------------- */
                            BlocConsumer<GenSetupPageBloc, GenSetupPageState>(
                              listener: (context, state) async {
                                if (state is GenSetupPageLoaded) {
                                  setState(() {
                                    _editorButtonLoading = false;
                                    print('1. ${state.generalSetupData?.cmsProjectName}');
                                    projectNameController.text = checkEmpty(state.generalSetupData?.cmsProjectName)
                                        ? widget.appName
                                        : state.generalSetupData?.cmsProjectName ?? '';
                                  });
                                  if (checkEmpty(state.generalSetupData?.cmsProjectName)) {
                                    debugPrint('No Data');
                                    _langList = state.prefLang;
                                  } else {
                                    // projectNameController.text = checkEmpty(state.generalSetupData?.cmsProjectName) ? widget.appName : state.generalSetupData?.cmsProjectName ?? '';

                                    _selectedValue = (state.generalSetupData?.cmsProjectSettingType == "Null")
                                        ? "Personal"
                                        : state.generalSetupData?.cmsProjectSettingType;
                                    typeGoalController.text = ((state.generalSetupData?.cmsProjectSettingType == "Null")
                                        ? "Personal"
                                        : state.generalSetupData?.cmsProjectSettingType)!;
                                    projectDescController.text = state.generalSetupData?.cmsProjectDescription ?? '';
                                    _langList = state.prefLang;

                                    if (state.generalSetupData!.cmsProjectSettingPreferredLanguage?[0] != '[]') {
                                      _selectedPrfLang.value = state.generalSetupData?.cmsProjectSettingPreferredLanguage ?? [];
                                    }

                                    _choosePlatformType.value = state.generalSetupData?.cmsProjectSettingPlatform ?? [];
                                    _logoUrl = state.generalSetupData?.cmsProjectLogo;
                                    _logoImageUrl = state.generalSetupData?.cmsProjectLogo ?? '';
                                    _favUrl = state.generalSetupData?.cmsProjectFavicon;
                                    _favIconImageUrl = state.generalSetupData?.cmsProjectFavicon ?? '';

                                  }

                                  await Future.delayed(Duration(seconds: 1));
                                   print('2. ${state.generalSetupData?.cmsProjectName}');
                                  context.read<CommonheaderBloc>().add(UpdateHeaderText(state.generalSetupData?.cmsProjectName ?? ''));
                                   print('3. ${state.generalSetupData?.cmsProjectName}');
                                }
                                if (state is GeneSetupLoading) {
                                  setState(() {
                                    _editorButtonLoading = true;
                                  });
                                }
                                if (state is GeneralSetupError) {
                                  setState(() {
                                    _editorButtonLoading = false;
                                  });
                                }
                              },
                              builder: (context, state) {
                                if (state is GeneSetupLoading) {
                                  return
                                    GeneralSetupShimmer();
                                } else if (state is GenSetupPageLoaded) {
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: projectNameController,
                                                  labelText: "Project Name",
                                                  hintText: 'e.g. E-commerce Store',
                                                  errorMessage: "Please enter primary goal of your website",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateProjectName(projectNameController.text),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 20),
                                          Expanded(
                                            flex: 1,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateText(
                                                  text: 'Type of Project or Goal',
                                                  textType: TextType.headingSubTitle,
                                                ),
                                                HoverBuilder(builder: (isHover) {
                                                  return RDropdown<String>(
                                                    dropdownMargin: const EdgeInsets.only(top: 5),
                                                    itemHoverColor: AppThemes.color7,
                                                    menuItemColor: AppThemes.color5,
                                                    itemBorderColor: AppThemes.color4,
                                                    marginTop: 5,
                                                    dropdownPadding: EdgeInsets.only(top: 5, bottom: 5),
                                                    isDashboard: true,
                                                    showCheckIcon: false,
                                                    height: 32,
                                                    width: double.infinity,
                                                    bgColor: AppThemes.color3,
                                                    cornerRadius: 4,
                                                    isSelectedEnable: true,
                                                    iconWidth: 17,
                                                    padding: const EdgeInsets.only(left: 14.0),
                                                    margin: 0.0,
                                                    hintPadding: const EdgeInsets.only(left: 14.0),
                                                    alignment: Alignment.centerLeft,
                                                    expandIcon: RSVGIcon(
                                                        imageName: "direction_up", imagePath: "svg", width: 20, height: 20, color: AppThemes.color8),
                                                    icon: RSVGIcon(
                                                        imageName: "down_arrow", imagePath: "svg", width: 20, height: 20, color: AppThemes.color8),
                                                    borderColor: AppThemes.color5,
                                                    activeColor: AppThemes.color4,
                                                    items: listItems,
                                                    hint: 'Select project type',
                                                    selectedValue: _selectedValue,
                                                    itemAsString: (item) => item,
                                                    onChanged: (value) {
                                                      _selectedValue = value;
                                                      typeGoalController.text = value;
                                                    },
                                                    style: AppThemes.frontStyle12(color: AppThemes.color8),
                                                    hintStyle: AppThemes.frontStyle12(color: AppThemes.color8),
                                                    itemTextStyle: AppThemes.frontStyle12(color: AppThemes.color9),
                                                    defaultTextColor: AppThemes.color9,
                                                    textValue: typeGoalController.text,
                                                  );
                                                }),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: 30.0),
                                      // _selectLang(prfLangList ?? [], 30),

                                      _selectLang(_langList, 30),

                                      SizedBox(height: 30),

                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _onChoosePlatform(20, state.platformData),
                                        ],
                                      ),

                                      SizedBox(height: 30),

                                      ResizableTextArea(
                                        text: 'Project Description',
                                        hintText: 'Please Enter Your Project Description.',
                                        controller: projectDescController,
                                        minHeight: 70.0,
                                        initialHeight: 70.0,
                                        isValidationRequired: false,
                                        // validator: (value) => validateField(value, projectDescController.text),
                                      ),

                                      SizedBox(height: 30),

                                      Divider(
                                        color: AppThemes.color7,
                                        height: 1,
                                      ),

                                      SizedBox(height: 30),

                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateText(
                                                  text: "Site Images",
                                                  textType: TextType.headingTitle,
                                                ),
                                                //SizedBox(height: 10.0,),
                                                CommonTemplateText(
                                                  text: "Please provide the links for the favicon and social media images.",
                                                  textType: TextType.headingSubTitle,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: 30),

                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateText(
                                                  text: "Logo",
                                                  textType: TextType.title,
                                                ),
                                                SizedBox(height: 10),
                                                //SizedBox(width: 10.0),
                                                CommonTemplateText(
                                                  text: "Displayed next to the title in your browser tab,\n recommended size is 32 x 32 px.",
                                                  textType: TextType.headingSubTitle,
                                                ),
                                                SizedBox(height: 30),
                                                getFileUploadUI(
                                                    label: "Logo",
                                                    logo: _logoUrl,
                                                    labelText: 'Upload your logo here',
                                                    onUpdateUrls: (logoUrl, favUrl) {
                                                      setState(() {
                                                        _logoImageUrl = logoUrl ?? '';
                                                        _favIconImageUrl = favUrl ?? '';
                                                      });
                                                    },
                                                    onDeleteTap: () {
                                                      context.read<FileUploadBloc>().add(FileUploadResetEvent());
                                                      setState(() {
                                                        _logoUrl = null;
                                                        _logoImageUrl = '';
                                                        _favIconImageUrl = '';
                                                      });
                                                    },
                                                    onTap: () {
                                                      _isLogoUpload.value = true;
                                                      // state.copyWith(
                                                      //     uploadCompleteData: null);
                                                      _onFileUpload.call(isLogoUpload: true);
                                                    }),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 20.0),
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateText(
                                                  text: "Favicon",
                                                  textType: TextType.title,
                                                ),
                                                SizedBox(height: 10),
                                                CommonTemplateText(
                                                  text: "Displayed next to the title in your browser tab,\n" "recommended size is 32 x 32 px.",
                                                  textType: TextType.headingSubTitle,
                                                ),
                                                SizedBox(height: 30),
                                                getFileUploadUI(
                                                    label: "favicon",
                                                    // logo: _favUrl,
                                                    fav: _favUrl,
                                                    labelText: !checkEmpty(_favUrl) ? 'Replace your favicon here' : 'Upload your favicon here',
                                                    onUpdateUrls: (logoUrl, favUrl) {
                                                      setState(() {
                                                        _logoImageUrl = logoUrl ?? '';
                                                        _favIconImageUrl = favUrl ?? '';
                                                      });
                                                    },
                                                    onDeleteTap: () {
                                                      context.read<FileUploadBloc>().add(FileUploadResetEvent());
                                                      setState(() {
                                                        _logoImageUrl = '';
                                                        _favIconImageUrl = '';
                                                        _favUrl = null;
                                                      });
                                                    },
                                                    onTap: () {
                                                      _isLogoUpload.value = false;
                                                      // state.copyWith(
                                                      //     uploadCompleteData: null);
                                                      _onFileUpload.call(isLogoUpload: false);
                                                    }),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      SizedBox(
                                        height: 30,
                                      ),

                                      CommonTemplateButton(
                                          onPressed: () {
                                            _onSaveChanges();
                                          },
                                          text: 'Save Changes',
                                          buttonType: ButtonType.fillButton,
                                          backgroundColor: AppThemes.appColor),
                                    ],
                                  );
                                } else {
                                  return Text('Error Page');
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /* --------------------------------- Widgets -------------------------------- */

  Widget uploadedImageCard({
    required String imageUrl,
    required String fileName,
    required String fileSize,
    VoidCallback? onDelete,
  }) {
    // bool isSelected = false;

    return StatefulBuilder(
      builder: (context, setState) {
        return MouseRegion(
          /* onEnter: (_) => setState(() => _isHovering = true),
          onExit: (_) => setState(() => _isHovering = false),*/
          child: HoverBuilder(builder: (isHover) {
            return Container(
              height: 53,
              width: 551,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                /* color: isSelected? AppThemes.appColor:
                  isHover ? AppThemes.color5 : AppThemes.color3,*/
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Image.network(
                      imageUrl,
                      height: 21.95,
                      width: 22,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                    ),
                    const SizedBox(width: 10),
                    CommonTemplateText(
                      text: fileName,
                      textType: TextType.subtitle,
                    ),
                    const SizedBox(width: 10),
                    CommonTemplateText(
                      text: fileSize,
                      textType: TextType.subtitle,
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: onDelete,
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Center(
                          child: RSVGIcon(
                            imageName: "delete2",
                            imagePath: "svg",
                            height: 29.0,
                            width: 29.0,
                            removeImageColor: true,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _selectLang(List<String> langList, double middleGap) {
    return ValueListenableBuilder(
      valueListenable: _selectedPrfLang,
      builder: (context, value, c) {
        List<String> temLangList = langList.where((lang) => !value.contains(lang)).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(height: middleGap),
            RawAutocomplete<String>(
              focusNode: focusNode,
              textEditingController: _prfLangController,
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text == '') return [];
                final searchQuery = textEditingValue.text.toLowerCase();
                return temLangList.where((String option) {
                  return option.toLowerCase().contains(searchQuery);
                });
              },
              fieldViewBuilder: (BuildContext context, textEditingController, FocusNode focusNode, VoidCallback onFieldSubmitted) {
                /* return Column(
                  children: [
                    _buildAutoFieldView(focusNode, textEditingController),
                    const SizedBox(height: 0),
                  ],
                ); */
                return _buildAutoFieldView(focusNode, textEditingController);
              },
              optionsViewBuilder: (context, onSelected, options) => _buildAutoFillView(options, onSelected),
              onSelected: (String selection) {
                if (!value.contains(selection)) {
                  value.add(selection);
                  _selectedPrfLang.notifyListeners();
                }
                _prfLangController.clear();
              },
            ),
            SizedBox(height: 4),
            if (!checkEmpty(value)) ...[
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: value
                    .map((item) => prfLangItem(
                          onTap: () {
                            value.remove(item);
                            _selectedPrfLang.notifyListeners();
                          },
                          name: item,
                        ))
                    .toList(),
              ),
              // SizedBox(height: middleGap),
            ] else ...[
              SizedBox(height: middleGap - 10),
            ],
          ],
        );
      },
    );
  }

  Widget _buildAutoFieldView(FocusNode focusNode, TextEditingController controller) {
    return HoverBuilder(builder: (isHover) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTemplateTextField(
            height: 50,
            helperTextString: '',
            controller: controller,
            labelText: "Preferred Language",
            hintText: 'Search Technology',
            errorMessage: "Please enter primary goal of your website",
            inputType: InputType.Text,
            focusNode: focusNode,
            isValidationRequired: false,
            suffixIcon: Icon(Icons.search),

            // onEditingComplete: () {},
            // onValued: (val) {},
            // validator: (value) => validateField(value, projectNameController.text),
          ),
        ],
      );
    });
  }

  Widget _buildAutoFillView(
    Iterable<String> options,
    AutocompleteOnSelected<String> onSelected,
  ) {
    return Align(
      alignment: Alignment.topLeft,
      child: Builder(builder: (isHover) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Container(
            // padding: EdgeInsets.only(right: 30),
            decoration: BoxDecoration(
              // borderRadius: BorderRadius.circular(4),
              color: AppThemes.color5,
            ),
            constraints: const BoxConstraints(maxHeight: 150, maxWidth: 700),
            child: ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: options.length,
              itemBuilder: (context, index) {
                final item = options.elementAt(index);
                return HoverBuilder(builder: (isHover) {
                  return InkWell(
                    onTap: () {
                      onSelected(item);
                    },
                    child: Container(
                      color: isHover ? AppThemes.color7 : Colors.transparent,
                      child: RText(
                        marginLeft: 16,
                        marginRight: 16,
                        marginTop: 5,
                        marginBottom: 12,
                        text: item,
                        style: AppThemes.frontStyle16(),
                        color: AppThemes.color9,
                      ),
                    ),
                  );
                });
              },
            ),
          ),
        );
      }),
    );
  }

  Widget getDivider() {
    return RContainer(
      marginTop: 12,
      marginBottom: 12,
      height: 1,
      bgColor: AppThemes.color4,
    );
  }

  Widget prfLangItem({double? itemWidth, String name = "", VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        color: AppThemes.color7,
        // decoration: BoxDecoration(
        //   borderRadius: BorderRadius.circular(4),
        //   border: Border.all(
        //     width: 0.5,
        //     color: AppThemes.getTabTextColor(),
        //   ),
        //   color:AppThemes.getDividerColor(),
        // ),
        // width: itemWidth,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RText(
              marginRight: 8,
              text: name,
              style: AppThemes.frontStyle12(),
            ),
            SizedBox(
              height: 12,
              width: 12,
              child: RSVGIcon(
                iconType: IconType.asset,
                imageName: 'cross',
                imagePath: 'svg',
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onSaveChanges() {
    if (_formKey.currentState?.validate() ?? false) {
      if (typeGoalController.text.isEmpty) {
        showToastMessage(context, false, 'Please enter type of project or goal');
        return;
      }

      if (_selectedPrfLang.value.isEmpty) {
        showToastMessage(context, false, 'Please select preferred language(s)');
        return;
      }

      if (choosePlatformController.text.isEmpty) {
        showToastMessage(context, false, 'Please choose a platform');
        return;
      }

      String settingLogo;
      String settingFavIcon;
      settingLogo = (checkEmpty(_logoImageUrl) ? (checkEmpty(_logoUrl) ? '' : _logoUrl) : _logoImageUrl)!;
      settingFavIcon = (checkEmpty(_favIconImageUrl) ? (checkEmpty(_favUrl) ? '' : _favUrl) : _favIconImageUrl)!;

      context.read<GetProjectBloc>().add(GeneralSettings(
            projectId: widget.projectId.toString(),
            projectName: projectNameController.text,
            projectDesc: projectDescController.text,
            projectSettingPlatform: choosePlatformController.text,
            projectSettingsPrefLang: _selectedPrfLang.value.join(', '),
            projectSettingsType: typeGoalController.text,
            projectLogo: settingLogo,
            projectFavIcon: settingFavIcon,
          ));
      context.read<GenSetupPageBloc>().add(FetchGenSetUpDataEvent(projectId: widget.projectId ?? 0));
      // context.read<CommonheaderBloc>().add(UpdateHeaderText('dddd'));
    } else {
      showToastMessage(context, false, 'Form contains invalid data');
    }
  }

  Widget _onChoosePlatform(double middleGap, List<PlatformTypeData>? platformTypesList) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: _choosePlatformType,
      builder: (context, selected, _) {
        choosePlatformController.text = selected.join(', ');

        // ProjectSetupState state = projectSetupBloc!.state;
        final platformTypes = platformTypesList;
        if (checkEmpty(platformTypes)) {
          return const SizedBox();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: middleGap - 20),
            CommonTemplateText(text: 'Choose Platform', textType: TextType.headingSubTitle),
            SizedBox(height: 5),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.start,
              spacing: 10,
              runSpacing: 20,
              children: platformTypes!.map((platform) {
                final isSelected = selected.contains(platform.type);
                List<String> platformType = platformTypes.map((e) => e.type ?? '').toList();
                return platformItem(
                  iconName: platform.icon,
                  name: platform.type ?? "",
                  iconPath: "",
                  itemWidth: 100,
                  isSelected: isSelected,
                  onTap: () => _onPlatformTap(platform.type ?? "", platformType),
                );
              }).toList(),
            ),
            // SizedBox(height: 30),
          ],
        );
      },
    );
  }

  void _onPlatformTap(String tappedType, List<String> platformTypes) {
    final allTypes = List<String>.from(platformTypes);
    final individualTypes = allTypes.where((e) => e.toLowerCase() != "all").toList();

    final currentSelection = List<String>.from(_choosePlatformType.value);
    final tappedLower = tappedType.toLowerCase();

    if (tappedLower == "all") {
      final isAllSelected = allTypes.every((type) => currentSelection.contains(type));
      _choosePlatformType.value = isAllSelected ? [] : allTypes;
    } else {
      currentSelection.removeWhere((e) => e.toLowerCase() == "all");
      if (currentSelection.contains(tappedType)) {
        currentSelection.remove(tappedType);
      } else {
        currentSelection.add(tappedType);
      }
      final allIndividualsSelected = individualTypes.every((type) => currentSelection.contains(type));
      if (allIndividualsSelected && !currentSelection.contains("All")) {
        currentSelection.add("All");
      }
      _choosePlatformType.value = currentSelection;

      print('Updated choosePlatformType: $currentSelection');
    }
  }

  Widget platformItem({double? itemWidth, String name = "", String? iconName, String? iconPath, bool isSelected = false, VoidCallback? onTap}) {
    return HoverBuilder(builder: (isHover) {
      return InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              width: 1,
              color: AppThemes.color5,
            ),
            color: isSelected
                ? AppThemes.appColor
                : isHover
                    ? AppThemes.color5
                    : AppThemes.color3,
          ),
          // width: 85,
          height: 35,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (iconName != null && !checkEmpty(iconName)) ...[
                SizedBox(
                  height: 16,
                  width: 16,
                  child: RSVGIcon(
                    iconType: IconType.network,
                    imageName: iconName,
                    imagePath: iconPath,
                    color: isSelected ? AppThemes.fixColor1 : AppThemes.color8,
                  ),
                ),
                SizedBox(width: 8),
              ],
              RText(
                text: name,
                style: AppThemes.frontStyle12(),
                color: isSelected ? AppThemes.fixColor1 : AppThemes.color8,
              ),
            ],
          ),
        ),
      );
    });
  }
}

String? validateField(String? value, String? projectName) {
  if (value == null || value.isEmpty) {
    return "This Field is Empty";
  }
  return null; // valid
}

String? validateProjectName(String? value) {
  final trimmed = value?.trim() ?? '';

  final RegExp projectNameRegex = RegExp(r'^[a-zA-Z0-9](?!.* {2})[a-zA-Z0-9 ._-]{1,48}[a-zA-Z0-9]$');

  if (trimmed.isEmpty) {
    return '3–50 chars. Start with A–Z/0–9. Only space, -, _ allowed';
  }

  if (trimmed.length < 3 || trimmed.length > 50) {
    return '3–50 chars. Start with A–Z/0–9. Only space, -, _ allowed';
  }

  if (!projectNameRegex.hasMatch(trimmed)) {
    return '3–50 chars. Start with A–Z/0–9. Only space, -, _ allowed';
  }

  return null; // Valid
}

/*
final trimmed = value?.trim() ?? '';

                  final RegExp projectNameRegex = RegExp(r'^[a-zA-Z0-9](?!.* {2})[a-zA-Z0-9 ._-]{1,48}[a-zA-Z0-9]$');

                  if (trimmed.isEmpty) {
                    return '3–50 chars. Start with A–Z/0–9. Only space, -, _ allowed';
                  }

                  if (trimmed.length < 3 || trimmed.length > 50) {
                    return '3–50 chars. Start with A–Z/0–9. Only space, -, _ allowed';
                  }

                  if (!projectNameRegex.hasMatch(trimmed)) {
                    return '3–50 chars. Start with A–Z/0–9. Only space, -, _ allowed';
                  }

                  return null; // Valid
*/


/* -------------------------------------------------------------------------- */
/*                                Previous Code                               */
/* -------------------------------------------------------------------------- */

/*
class GeneralSetup extends StatefulWidget {
  final String? leftItemClickIndex;
  final int? projectId;
  const GeneralSetup({super.key, required this.leftItemClickIndex, this.projectId});

  @override
  State<GeneralSetup> createState() => _GeneralSetupState();
}

class _GeneralSetupState extends State<GeneralSetup> with TickerProviderStateMixin, WidgetsBindingObserver {
  ValueNotifier<List<String>> choosePlatformType = ValueNotifier([]);
  ValueNotifier<bool> isLogoUpload = ValueNotifier(true);
  ValueNotifier<bool> isFavUpload = ValueNotifier(true);
  GetProjectBloc? getProjectBloc;
  Set<String> selectedPlatforms = {};

  ValueNotifier<List<String>> selectedPrfLang = ValueNotifier([]);
  FocusNode focusNode = FocusNode();
  final TextEditingController _prfLangController = TextEditingController();
  List<String> langListc = [];

  String appName = '';
  String logoImageUrl = '';
  String favIconImageUrl = '';
  String? logoUrl;
  String? favUrl;

  bool _hasInitialized = false;

  /// controllers used in this screen
  TextEditingController projectNameController = TextEditingController();
  TextEditingController choosePlatformController = TextEditingController();
  TextEditingController preferredLangController = TextEditingController();
  TextEditingController typeProjectController = TextEditingController();
  TextEditingController typeGoalController = TextEditingController();
  TextEditingController projectDescController = TextEditingController();
  TextEditingController socialIconUrlController1 = TextEditingController();
  TextEditingController socialIconUrlController2 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  // String? _selectedValue;

  // final ValueNotifier<String> _selectedValue = ValueNotifier("");
  String? _selectedValue;
  final List<String> listItems = ['Personal', 'E-commerce Website', 'Portfolio'];
  // ProjectSetupBloc? projectSetupBloc;

  @override
  void initState() {
    super.initState();

    // projectSetupBloc = BlocProvider.of<ProjectSetupBloc>(context);
    // projectSetupBloc?.add(FetchProjectSetupType());
    // // projectSetupBloc?.add(FetchPrfLang());
    // projectSetupBloc?.add(FetchPlatformType());

    getProjectBloc = context.read<GetProjectBloc>();

    context.read<FileUploadBloc>().add(FileUploadResetEvent());
    // // getProjectBloc!.add(GeneralSettings());
    // getProjectBloc!.add(FetchGeneralSetupData(projectId: widget.projectId));
    context.read<GetProjectBloc>().add(FetchGeneralSetupData(projectId: widget.projectId));
    // context.read<GenSetupPageBloc>().add(FetchGenSetUpDataEvent(projectId: widget.projectId ?? 0));
  }

  @override
  void dispose() {
    super.dispose();
    projectNameController.dispose();
    choosePlatformController.dispose();
    preferredLangController.dispose();
    typeProjectController.dispose();
    typeGoalController.dispose();
    projectDescController.dispose();
    socialIconUrlController1.dispose();
    socialIconUrlController2.dispose();
  }

  Future<void> _onFileUpload({required bool isLogoUpload}) async {
    EasyLoading.show();
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    PicFileResult result = await pickFiles(context: context, projectId: widget.projectId.toString(), workspaceId: workSpaceId, uploadType: "branding", isLogo: isLogoUpload);

    if (result.url != null) {
      showToastMessage(context, result.status ?? false, result.msg);
    } else {
      showToastMessage(context, result.status ?? false, result.msg);
    }
    EasyLoading.dismiss();
  }
/*
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GenSetupPageBloc, GenSetupPageState>(
      listener: (context, state) {


        if(state is GenSetupPageLoaded){
          projectNameController.text = state.generalSetupData?.cmsProjectName ?? '';
          /* if (checkEmpty(projectNameController.text))
          {
            projectNameController.text = getProjectBloc?.state.items.where((e) => e.cmsProjectId == widget.projectId).firstOrNull ?.cmsProjectName ?? "";
          } */
          projectDescController.text = state.generalSetupData?.cmsProjectDescription ?? '';
          // langListc = getProjectBloc?.state.langList ?? [];
          projectNameController.text = state.generalSetupData?.cmsProjectName ?? '';
          appName = state.generalSetupData?.cmsProjectName ?? '';
          langListc = state.prefLang ?? [];
          final selectedLangsString = state.generalSetupData?.cmsProjectSettingPerferredLanguage ?? '';
          if (!_hasInitialized) {
          final selectedLangsString = state.generalSetupData?.cmsProjectSettingPerferredLanguage ??'';
          // if (selectedLangsString.isNotEmpty) {
            selectedPrfLang.value = selectedLangsString.split(',').map((lang) => lang.trim()).where((lang) => lang.isNotEmpty).toList();
          // }
          _hasInitialized = true;
        }
        selectedPrfLang.value = selectedLangsString.split(',').map((lang) => lang.trim()).where((lang) => lang.isNotEmpty).toList();
        _selectedValue = 'Portfolio';
        typeGoalController.text = 'Portfolio';
        // choosePlatformType.value = getProjectBloc?.state.generalSetupData?.cmsProjectSettingPlatform ?? [];
        choosePlatformType.value = state.generalSetupData?.cmsProjectSettingPlatform ?? [];
        }
    
        
      },
      builder: (context, state) {
        return Scaffold(
          body: RContainer(
            color: AppThemes.color2,
            height: double.infinity,
            width: double.infinity,
            child: Form(
              key: _formKey,
              child: RColumn(
                children: [
                  Expanded(
                    child: RContainer(
                        bgColor: AppThemes.color2,
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // CommonHeader(text: getProjectBloc?.state.items.where((e) => e.cmsProjectId == widget.projectId).firstOrNull ?.cmsProjectName ?? "Untitled Project", onSave: () {}, projectId: widget.projectId ?? 0,),
                                // CommonHeader(text: 'ddddddd', onSave: () {}, projectId:  0,),
                                SizedBox(height: 30),
                                Divider(color: AppThemes.color7, height: 1),
                                SizedBox(height: 30.0),
                                Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(mainAxisAlignment:MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "General Setup",
                                            textType: TextType.headingTitle,
                                          ),
                                          SizedBox(height: 10.0),
                                          CommonTemplateText(
                                            text: "Start by entering key details like your website’s name, type, and purpose to set the foundation for your site.",
                                            textType: TextType.headingSubTitle,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 30.0),
                                Row(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateTextField(
                                            height: 50,
                                            helperTextString: '',
                                            controller: projectNameController,
                                            labelText: "Project Name",
                                            hintText: 'e.g. E-commerce Store',
                                            errorMessage: "Please enter primary goal of your website",
                                            inputType: InputType.Text,
                                            isValidationRequired: true,
                                            onEditingComplete: () {},
                                            onValued: (val) {},
                                            validator: (value) => validateProjectName(projectNameController.text),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 20),
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: 'Type of Project or Goal',
                                            textType: TextType.headingSubTitle,
                                          ),
                                          HoverBuilder(builder: (isHover) {
                                            return RDropdown<String>(
                                              dropdownMargin: const EdgeInsets.only(top: 5),
                                              itemHoverColor: AppThemes.color7,
                                              menuItemColor: AppThemes.color5,
                                              itemBorderColor: AppThemes.color4,
                                              marginTop: 5,
                                              dropdownPadding: EdgeInsets.only(top: 5, bottom: 5),
                                              isDashboard: true,
                                              showCheckIcon: false,
                                              height: 32,
                                              width: double.infinity,
                                              bgColor: AppThemes.color3,
                                              cornerRadius: 4,
                                              isSelectedEnable: true,
                                              iconWidth: 17,
                                              padding: const EdgeInsets.only(left: 14.0),
                                              margin: 0.0,
                                              hintPadding: const EdgeInsets.only(left: 14.0),
                                              alignment: Alignment.centerLeft,
                                              expandIcon: RSVGIcon(
                                                  imageName: "direction_up",
                                                  imagePath: "svg",
                                                  width: 20,
                                                  height: 20,
                                                  color: AppThemes.color8),
                                              icon: RSVGIcon(
                                                  imageName: "down_arrow",
                                                  imagePath: "svg",
                                                  width: 20,
                                                  height: 20,
                                                  color: AppThemes.color8),
                                              borderColor: AppThemes.color5,
                                              activeColor: AppThemes.color4,
                                              items: listItems,
                                              hint: listItems.first,
                                              selectedValue: _selectedValue,
                                              itemAsString: (item) => item,
                                              onChanged: (value) {
                                                _selectedValue = value;
                                                typeGoalController.text = value;
                                              },
                                              style: AppThemes.frontStyle12(color: AppThemes.color8),
                                              hintStyle: AppThemes.frontStyle12(color: AppThemes.color8),
                                              itemTextStyle: AppThemes.frontStyle12(color: AppThemes.color9),
                                              defaultTextColor: AppThemes.color9,
                                              textValue: typeGoalController.text,
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 30.0),
                                // _selectLang(prfLangList ?? [], 30),
                                _selectLang(langListc, 30),
                                SizedBox(height: 30),

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [_onChoosePlatform(20),
                                  ],
                                ),
                                SizedBox(height: 30),
                                ResizableTextArea(
                                  text: 'Project Description',
                                  hintText: 'Please Enter Your Project Description.',
                                  controller: projectDescController,
                                  minHeight: 70.0,
                                  initialHeight: 70.0,
                                  validator: (value) => validateField(value, projectDescController.text),
                                ),
                                SizedBox(height: 30),
                                Divider(
                                  color: AppThemes.color7,
                                  height: 1,
                                ),
                                SizedBox(height: 30),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "Site Images",
                                            textType: TextType.headingTitle,
                                          ),
                                          //SizedBox(height: 10.0,),
                                          CommonTemplateText(
                                            text: "Please provide the links for the favicon and social media images.",
                                            textType: TextType.headingSubTitle,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 30),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "Logo",
                                            textType: TextType.title,
                                          ),
                                          SizedBox(height: 10),
                                          //SizedBox(width: 10.0),
                                          CommonTemplateText(
                                            text: "Displayed next to the title in your browser tab,\n recommended size is 32 x 32 px.",
                                            textType: TextType.headingSubTitle,
                                          ),
                                          SizedBox(height: 30),
                                          getFileUploadUI(
                                              label: "Logo",
                                              logo: logoUrl,
                                              labelText: 'Upload your logo here',
                                              onUpdateUrls: (logoUrl, favUrl) {
                                                setState(() {
                                                  logoImageUrl = logoUrl ?? '';
                                                  favIconImageUrl =
                                                      favUrl ?? '';
                                                });
                                              },
                                              onTap: () {
                                                isLogoUpload.value = true;
                                                // state.copyWith(
                                                //     uploadCompleteData: null);
                                                _onFileUpload.call(
                                                    isLogoUpload: true);
                                              }),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 20.0),
                                    Expanded(
                                      child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "Favicon",
                                            textType: TextType.title,
                                          ),
                                          SizedBox(height: 10),
                                          CommonTemplateText(
                                            text: "Displayed next to the title in your browser tab,\n" "recommended size is 32 x 32 px.",
                                            textType: TextType.headingSubTitle,
                                          ),
                                          SizedBox(height: 30),
                                          getFileUploadUI(
                                              label: "favicon",
                                              logo: favUrl,
                                              labelText: !checkEmpty(favUrl)
                                                  ? 'Replace your favicon here'
                                                  : 'Upload your favicon here',
                                              onUpdateUrls: (logoUrl, favUrl) {
                                                setState(() {
                                                  logoImageUrl = logoUrl ?? '';
                                                  favIconImageUrl =
                                                      favUrl ?? '';
                                                });
                                              },
                                              onTap: () {
                                                isLogoUpload.value = false;
                                                // state.copyWith(
                                                //     uploadCompleteData: null);
                                                _onFileUpload.call(isLogoUpload: false);
                                              }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                CommonTemplateButton(
                                    onPressed: () {
                                      _onSaveChanges();
                                    },
                                    text: 'Save Changes',
                                    buttonType: ButtonType.fillButton,
                                    backgroundColor: AppThemes.appColor),
                              ],
                            ),
                          ),
                        )),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
 */

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetProjectBloc, ProjectState>(
      listener: (context, state) {},
      builder: (context, state) {
        if(state is GeneralSetupLoading){
        return Scaffold(
          body: Text('General Settings Shimmer effect here'),
        );
        }
        else if(state is GeneralSetupLoaded){
          print('::::::::::::::::::::::::::::::');
          projectNameController.text = state.generalSetupData?.cmsProjectName ?? '';
          projectDescController.text = state.generalSetupData?.cmsProjectDescription ?? '';
          langListc = state.langList;
          choosePlatformType.value = state.generalSetupData?.cmsProjectSettingPlatform ?? [];


          // selectedLangsStringz 


            // if(state is GenSetupPageLoaded){
      /*     projectNameController.text = state.generalSetupData?.cmsProjectName ?? '';
          /* if (checkEmpty(projectNameController.text))
          {
            projectNameController.text = getProjectBloc?.state.items.where((e) => e.cmsProjectId == widget.projectId).firstOrNull ?.cmsProjectName ?? "";
          } */
          projectDescController.text = state.generalSetupData?.cmsProjectDescription ?? '';
          // langListc = getProjectBloc?.state.langList ?? [];
          projectNameController.text = state.generalSetupData?.cmsProjectName ?? '';
          appName = state.generalSetupData?.cmsProjectName ?? '';
          langListc = state.prefLang ?? [];
          final selectedLangsString = state.generalSetupData?.cmsProjectSettingPerferredLanguage ?? '';
          if (!_hasInitialized) {
          final selectedLangsString = state.generalSetupData?.cmsProjectSettingPerferredLanguage ??'';
          // if (selectedLangsString.isNotEmpty) {
            selectedPrfLang.value = selectedLangsString.split(',').map((lang) => lang.trim()).where((lang) => lang.isNotEmpty).toList();
          // }
          _hasInitialized = true;
        }
        selectedPrfLang.value = selectedLangsString.split(',').map((lang) => lang.trim()).where((lang) => lang.isNotEmpty).toList();
        _selectedValue = 'Portfolio';
        typeGoalController.text = 'Portfolio';
        // choosePlatformType.value = getProjectBloc?.state.generalSetupData?.cmsProjectSettingPlatform ?? [];
        choosePlatformType.value = state.generalSetupData?.cmsProjectSettingPlatform ?? [];
        }
    
        
      }, */


        return Scaffold(
          body: RContainer(
            color: AppThemes.color2,
            height: double.infinity,
            width: double.infinity,
            child: Form(
              key: _formKey,
              child: RColumn(
                children: [
                  Expanded(
                    child: RContainer(
                        bgColor: AppThemes.color2,
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // CommonHeader(text: getProjectBloc?.state.items.where((e) => e.cmsProjectId == widget.projectId).firstOrNull ?.cmsProjectName ?? "Untitled Project", onSave: () {}, projectId: widget.projectId ?? 0,),
                                // CommonHeader(text: 'ddddddd', onSave: () {}, projectId:  0,),
                                SizedBox(height: 30),
                                Divider(color: AppThemes.color7, height: 1),
                                SizedBox(height: 30.0),
                                Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(mainAxisAlignment:MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "General Setup",
                                            textType: TextType.headingTitle,
                                          ),
                                          SizedBox(height: 10.0),
                                          CommonTemplateText(
                                            text: "Start by entering key details like your website’s name, type, and purpose to set the foundation for your site.",
                                            textType: TextType.headingSubTitle,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 30.0),
                                Row(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateTextField(
                                            height: 50,
                                            helperTextString: '',
                                            controller: projectNameController,
                                            labelText: "Project Name",
                                            hintText: 'e.g. E-commerce Store',
                                            errorMessage: "Please enter primary goal of your website",
                                            inputType: InputType.Text,
                                            isValidationRequired: true,
                                            onEditingComplete: () {},
                                            onValued: (val) {},
                                            validator: (value) => validateProjectName(projectNameController.text),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 20),
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: 'Type of Project or Goal',
                                            textType: TextType.headingSubTitle,
                                          ),
                                          HoverBuilder(builder: (isHover) {
                                            return RDropdown<String>(
                                              dropdownMargin: const EdgeInsets.only(top: 5),
                                              itemHoverColor: AppThemes.color7,
                                              menuItemColor: AppThemes.color5,
                                              itemBorderColor: AppThemes.color4,
                                              marginTop: 5,
                                              dropdownPadding: EdgeInsets.only(top: 5, bottom: 5),
                                              isDashboard: true,
                                              showCheckIcon: false,
                                              height: 32,
                                              width: double.infinity,
                                              bgColor: AppThemes.color3,
                                              cornerRadius: 4,
                                              isSelectedEnable: true,
                                              iconWidth: 17,
                                              padding: const EdgeInsets.only(left: 14.0),
                                              margin: 0.0,
                                              hintPadding: const EdgeInsets.only(left: 14.0),
                                              alignment: Alignment.centerLeft,
                                              expandIcon: RSVGIcon(
                                                  imageName: "direction_up",
                                                  imagePath: "svg",
                                                  width: 20,
                                                  height: 20,
                                                  color: AppThemes.color8),
                                              icon: RSVGIcon(
                                                  imageName: "down_arrow",
                                                  imagePath: "svg",
                                                  width: 20,
                                                  height: 20,
                                                  color: AppThemes.color8),
                                              borderColor: AppThemes.color5,
                                              activeColor: AppThemes.color4,
                                              items: listItems,
                                              hint: listItems.first,
                                              selectedValue: _selectedValue,
                                              itemAsString: (item) => item,
                                              onChanged: (value) {
                                                _selectedValue = value;
                                                typeGoalController.text = value;
                                              },
                                              style: AppThemes.frontStyle12(color: AppThemes.color8),
                                              hintStyle: AppThemes.frontStyle12(color: AppThemes.color8),
                                              itemTextStyle: AppThemes.frontStyle12(color: AppThemes.color9),
                                              defaultTextColor: AppThemes.color9,
                                              textValue: typeGoalController.text,
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 30.0),
                                // _selectLang(prfLangList ?? [], 30),
                                _selectLang(langListc, 30),
                                SizedBox(height: 30),

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [_onChoosePlatform(20, state.platformData),
                                  ],
                                ),
                                SizedBox(height: 30),
                                ResizableTextArea(
                                  text: 'Project Description',
                                  hintText: 'Please Enter Your Project Description.',
                                  controller: projectDescController,
                                  minHeight: 70.0,
                                  initialHeight: 70.0,
                                  validator: (value) => validateField(value, projectDescController.text),
                                ),
                                SizedBox(height: 30),
                                Divider(
                                  color: AppThemes.color7,
                                  height: 1,
                                ),
                                SizedBox(height: 30),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "Site Images",
                                            textType: TextType.headingTitle,
                                          ),
                                          //SizedBox(height: 10.0,),
                                          CommonTemplateText(
                                            text: "Please provide the links for the favicon and social media images.",
                                            textType: TextType.headingSubTitle,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 30),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "Logo",
                                            textType: TextType.title,
                                          ),
                                          SizedBox(height: 10),
                                          //SizedBox(width: 10.0),
                                          CommonTemplateText(
                                            text: "Displayed next to the title in your browser tab,\n recommended size is 32 x 32 px.",
                                            textType: TextType.headingSubTitle,
                                          ),
                                          SizedBox(height: 30),
                                          getFileUploadUI(
                                              label: "Logo",
                                              logo: logoUrl,
                                              labelText: 'Upload your logo here',
                                              onUpdateUrls: (logoUrl, favUrl) {
                                                setState(() {
                                                  logoImageUrl = logoUrl ?? '';
                                                  favIconImageUrl =
                                                      favUrl ?? '';
                                                });
                                              },
                                              onTap: () {
                                                isLogoUpload.value = true;
                                                // state.copyWith(
                                                //     uploadCompleteData: null);
                                                _onFileUpload.call(
                                                    isLogoUpload: true);
                                              }),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 20.0),
                                    Expanded(
                                      child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonTemplateText(
                                            text: "Favicon",
                                            textType: TextType.title,
                                          ),
                                          SizedBox(height: 10),
                                          CommonTemplateText(
                                            text: "Displayed next to the title in your browser tab,\n" "recommended size is 32 x 32 px.",
                                            textType: TextType.headingSubTitle,
                                          ),
                                          SizedBox(height: 30),
                                          getFileUploadUI(
                                              label: "favicon",
                                              logo: favUrl,
                                              labelText: !checkEmpty(favUrl)
                                                  ? 'Replace your favicon here'
                                                  : 'Upload your favicon here',
                                              onUpdateUrls: (logoUrl, favUrl) {
                                                setState(() {
                                                  logoImageUrl = logoUrl ?? '';
                                                  favIconImageUrl =
                                                      favUrl ?? '';
                                                });
                                              },
                                              onTap: () {
                                                isLogoUpload.value = false;
                                                // state.copyWith(
                                                //     uploadCompleteData: null);
                                                _onFileUpload.call(isLogoUpload: false);
                                              }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                CommonTemplateButton(
                                    onPressed: () {
                                      _onSaveChanges();
                                    },
                                    text: 'Save Changes',
                                    buttonType: ButtonType.fillButton,
                                    backgroundColor: AppThemes.appColor),
                              ],
                            ),
                          ),
                        )),
                  ),
                ],
              ),
            ),
          ),
        );
        }
        
      else{
          return Scaffold(body: Text('Error page'),);
        }
      }
      
    );
  }

  Widget uploadedImageCard({
    required String imageUrl,
    required String fileName,
    required String fileSize,
    VoidCallback? onDelete,
  }) {
    bool isSelected = false;

    return StatefulBuilder(
      builder: (context, setState) {
        return MouseRegion(
          /* onEnter: (_) => setState(() => _isHovering = true),
          onExit: (_) => setState(() => _isHovering = false),*/
          child: HoverBuilder(builder: (isHover) {
            return Container(
              height: 53,
              width: 551,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                /* color: isSelected? AppThemes.appColor:
                  isHover ? AppThemes.color5 : AppThemes.color3,*/
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Image.network(
                      imageUrl,
                      height: 21.95,
                      width: 22,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                    ),
                    const SizedBox(width: 10),
                    CommonTemplateText(
                      text: fileName,
                      textType: TextType.subtitle,
                    ),
                    const SizedBox(width: 10),
                    CommonTemplateText(
                      text: fileSize,
                      textType: TextType.subtitle,
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: onDelete,
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Center(
                          child: RSVGIcon(
                            imageName: "delete2",
                            imagePath: "svg",
                            height: 29.0,
                            width: 29.0,
                            removeImageColor: true,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _selectLang(List<String> langList, double middleGap) {
    return ValueListenableBuilder(
      valueListenable: selectedPrfLang,
      builder: (context, value, c) {
        List<String> temLangList = langList.where((lang) => !value.contains(lang)).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(height: middleGap),
            RawAutocomplete<String>(
              focusNode: focusNode,
              textEditingController: _prfLangController,
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text == '') return [];
                final searchQuery = textEditingValue.text.toLowerCase();
                return temLangList.where((String option) {
                  return option.toLowerCase().contains(searchQuery);
                });
              },
              fieldViewBuilder: (BuildContext context, textEditingController, FocusNode focusNode, VoidCallback onFieldSubmitted) {
                /* return Column(
                  children: [
                    _buildAutoFieldView(focusNode, textEditingController),
                    const SizedBox(height: 0),
                  ],
                ); */
                return _buildAutoFieldView(focusNode, textEditingController);
              },
              optionsViewBuilder: (context, onSelected, options) => _buildAutoFillView(options, onSelected),
              onSelected: (String selection) {
                if (!value.contains(selection)) {
                  value.add(selection);
                  selectedPrfLang.notifyListeners();
                }
                _prfLangController.clear();
              },
            ),
            if (!checkEmpty(value)) ...[
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: value
                    .map((item) => prfLangItem(
                          onTap: () {
                            value.remove(item);
                            selectedPrfLang.notifyListeners();
                          },
                          name: item,
                        ))
                    .toList(),
              ),
              // SizedBox(height: middleGap),
            ] else ...[
              SizedBox(height: middleGap - 10),
            ],
          ],
        );
      },
    );
  }

  Widget _buildAutoFieldView(FocusNode focusNode, TextEditingController controller) {
    return HoverBuilder(builder: (isHover) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTemplateTextField(
            height: 50,
            helperTextString: '',
            controller: controller,
            labelText: "Preferred Language",
            hintText: 'Search Technology',
            errorMessage: "Please enter primary goal of your website",
            inputType: InputType.Text,
            focusNode: focusNode,
            isValidationRequired: false,
            suffixIcon: Icon(Icons.search),

            // onEditingComplete: () {},
            // onValued: (val) {},
            // validator: (value) => validateField(value, projectNameController.text),
          ),
        ],
      );
    });
  }

  Widget _buildAutoFillView(
    Iterable<String> options,
    AutocompleteOnSelected<String> onSelected,
  ) {
    return Align(
      alignment: Alignment.topLeft,
      child: Builder(builder: (isHover) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Container(
            // padding: EdgeInsets.only(right: 30),
            decoration: BoxDecoration(
              // borderRadius: BorderRadius.circular(4),
              color: AppThemes.color5,
            ),
            constraints: const BoxConstraints(maxHeight: 150, maxWidth: 700),
            child: ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: options.length,
              itemBuilder: (context, index) {
                final item = options.elementAt(index);
                return HoverBuilder(builder: (isHover) {
                  return InkWell(
                    onTap: () {
                      onSelected(item);
                    },
                    child: Container(
                      color: isHover ? AppThemes.color7 : Colors.transparent,
                      child: RText(
                        marginLeft: 16,
                        marginRight: 16,
                        marginTop: 5,
                        marginBottom: 12,
                        text: item,
                        style: AppThemes.frontStyle16(),
                        color: AppThemes.color9,
                      ),
                    ),
                  );
                });
              },
            ),
          ),
        );
      }),
    );
  }

  Widget getDivider() {
    return RContainer(
      marginTop: 12,
      marginBottom: 12,
      height: 1,
      bgColor: AppThemes.color4,
    );
  }

  Widget prfLangItem({double? itemWidth, String name = "", VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        color: AppThemes.color7,
        // decoration: BoxDecoration(
        //   borderRadius: BorderRadius.circular(4),
        //   border: Border.all(
        //     width: 0.5,
        //     color: AppThemes.getTabTextColor(),
        //   ),
        //   color:AppThemes.getDividerColor(),
        // ),
        // width: itemWidth,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RText(
              marginRight: 8,
              text: name,
              style: AppThemes.frontStyle12(),
            ),
            SizedBox(
              height: 12,
              width: 12,
              child: RSVGIcon(
                iconType: IconType.asset,
                imageName: 'cross',
                imagePath: 'svg',
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onSaveChanges() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<GetProjectBloc>().add(GeneralSettings(
            projectId: widget.projectId.toString(),
            projectName: projectNameController.text,
            projectDesc: projectDescController.text,
            projectSettingPlatform: choosePlatformController.text,
            projectSettingsPrefLang: selectedPrfLang.value.join(', '),
            projectSettingsType: typeProjectController.text,
            projectLogo: logoImageUrl,
            projectFavIcon: favIconImageUrl,
          ));
    } else {
      showToastMessage(context, false, 'Fields missing or invalid data');
    }
  }

  Widget _onChoosePlatform(double middleGap, List<PlatformTypeData>? platformTypesList) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: choosePlatformType,
      builder: (context, selected, _) {
        choosePlatformController.text = selected.join(', ');

        // ProjectSetupState state = projectSetupBloc!.state;
        final platformTypes = platformTypesList;
        if (checkEmpty(platformTypes)) {
          return const SizedBox();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: middleGap - 20),
            CommonTemplateText(text: 'Choose Platform', textType: TextType.headingSubTitle),
            SizedBox(height: 5),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.start,
              spacing: 10,
              runSpacing: 20,
              children: platformTypes!.map((platform) {
                final isSelected = selected.contains(platform.type);
                List<String> platformType = platformTypes.map((e) => e.type ?? '').toList();
                return platformItem(
                  iconName: platform.icon,
                  name: platform.type ?? "",
                  iconPath: "",
                  itemWidth: 100,
                  isSelected: isSelected,
                  onTap: () => _onPlatformTap(platform.type ?? "", platformType),
                );
              }).toList(),
            ),
            // SizedBox(height: 30),
          ],
        );
      },
    );
  }

  void _onPlatformTap(String tappedType, List<String> platformTypes) {
    final allTypes = List<String>.from(platformTypes);
    final individualTypes = allTypes.where((e) => e.toLowerCase() != "all").toList();

    final currentSelection = List<String>.from(choosePlatformType.value);
    final tappedLower = tappedType.toLowerCase();

    if (tappedLower == "all") {
      final isAllSelected = allTypes.every((type) => currentSelection.contains(type));
      choosePlatformType.value = isAllSelected ? [] : allTypes;
    } else {
      currentSelection.removeWhere((e) => e.toLowerCase() == "all");
      if (currentSelection.contains(tappedType)) {
        currentSelection.remove(tappedType);
      } else {
        currentSelection.add(tappedType);
      }
      final allIndividualsSelected = individualTypes.every((type) => currentSelection.contains(type));
      if (allIndividualsSelected && !currentSelection.contains("All")) {
        currentSelection.add("All");
      }
      choosePlatformType.value = currentSelection;

      print('Updated choosePlatformType: $currentSelection');
    }
  }

  Widget platformItem({double? itemWidth, String name = "", String? iconName, String? iconPath, bool isSelected = false, VoidCallback? onTap}) {
    return HoverBuilder(builder: (isHover) {
      return InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              width: 1,
              color: AppThemes.color5,
            ),
            color: isSelected
                ? AppThemes.appColor
                : isHover
                    ? AppThemes.color5
                    : AppThemes.color3,
          ),
          // width: 85,
          height: 35,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (iconName != null && !checkEmpty(iconName)) ...[
                SizedBox(
                  height: 16,
                  width: 16,
                  child: RSVGIcon(
                    iconType: IconType.network,
                    imageName: iconName,
                    imagePath: iconPath,
                    color: isSelected ? AppThemes.fixColor1 : AppThemes.color8,
                  ),
                ),
                SizedBox(width: 8),
              ],
              RText(
                text: name,
                style: AppThemes.frontStyle12(),
                color: isSelected ? AppThemes.fixColor1 : AppThemes.color8,
              ),
            ],
          ),
        ),
      );
    });
  }

}

*/
