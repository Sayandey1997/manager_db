import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/core/common/constants/constants.dart';
import 'package:website_builder/core/r_widgets/r_common_dialog.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_dropdown.dart';
import 'package:website_builder/core/r_widgets/r_input_text.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/core/r_widgets/r_text.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectState.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_bloc/project_head_info_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_bloc/project_head_info_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_bloc/project_head_info_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:website_builder/features/theme/data.dart';
import 'package:website_builder/hive_db_provider.dart';
import 'package:website_builder/features/editor/view/mobile_responsive/mobile_responsive_right_panel.dart';

import '../../../../../../common/helper/navigation_helper.dart';
import '../../../../../../core/r_widgets/r_row.dart';
import '../../../../utils/title_utils.dart';
import '../../file_upload/bloc/file_upload_bloc.dart';
import '../../file_upload/bloc/file_upload_event.dart';

class SetUpProjectDialog extends StatefulWidget {
  final bool isWelcomePopup;

  const SetUpProjectDialog({super.key, this.isWelcomePopup = false});

  @override
  State<SetUpProjectDialog> createState() => _SetUpProjectDialogState();
}

class _SetUpProjectDialogState extends State<SetUpProjectDialog> {
  final ValueNotifier<String> _projectGolType = ValueNotifier("Select Gol Type");
  final ValueNotifier<List<String>> choosePlatformType = ValueNotifier([]);
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  List<String> projectGolType = ["Select Gol Type"];
  List<String>? prfLangList = [];
  final ValueNotifier<List<String>> selectedPrfLang = ValueNotifier([]);
  FocusNode focusNode = FocusNode();
  final TextEditingController _prfLangController = TextEditingController();
  ProjectSetupBloc? projectSetupBloc;
  bool? isWelcomePopup;
  String? projectId;
  String? projectSettingId;
  String projectSetupType = "setup_project";

  @override
  void initState() {
    projectSetupBloc = BlocProvider.of<ProjectSetupBloc>(context);
    projectSetupBloc?.add(FetchProjectSetupType());
    projectSetupBloc?.add(FetchPrfLang());
    projectSetupBloc?.add(FetchPlatformType());

    ProjectInfoData? data = ProjectInfoDataStore().getProjectInfoData();
    isWelcomePopup = data?.isWelcomePopup ?? widget.isWelcomePopup;
    _controller.text = data?.projectName ?? "";
    choosePlatformType.value = data?.choosePlatformType ?? [];
    selectedPrfLang.value = data?.prfLang ?? [];
    _projectGolType.value = data?.projectGoal ?? "";
    projectId = data?.projectId;
    projectSettingId = data?.projectSettingId ?? "";
    checkEmpty(_projectGolType) ?  context.read<FileUploadBloc>().add(FileUploadResetEvent()) : null; 
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double middleGap = 30;
    return BlocBuilder<ProjectSetupBloc, ProjectSetupState>(
      builder: (context, state) {
        prfLangList = state.projectPrefLang;
        return buildStepProjectHeader(
            onClose: isWelcomePopup == true
                ? null
                : () {
                    ProjectInfoDataStore().closePopUp(needClearData: false);
                  },
            middleGap: middleGap,
            context: context,
            title: 'Set Up Your Project',
            subtitle: 'Identify key goals and deliverables for successful completion',
            children: [
              _projectName(),
              _onChoosePlatform(middleGap),
              _selectLang(prfLangList ?? [], middleGap),

              _projectGoal(),
              SizedBox(height: middleGap),
              RRow(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: HoverBuilder(
                      builder: (isHover) {
                        return CommonButton(
                          // width: 270,
                          color: Colors.transparent,
                          textColor: isHover? AppThemes.color9: AppThemes.color8,
                          text: 'Back',
                          borderColor: isHover? AppThemes.color9: AppThemes.color8,
                          buttonType: ButtonType.outline,
                          onTap: () async {
                             CustomNavigationHelper.router.go(CustomNavigationHelper.dashboardPath);
                            // await Future.delayed(Duration(milliseconds: 300));
                            Navigator.pop(context);
                            // 
                          },
                       );
                     }
                                    ),
                  ),
                SizedBox(width: 10),
                 
                  Expanded(
                    child: HoverBuilder(
                      builder: (isHover) {
                        return CommonButton(
                            color: isHover? AppThemes.blueHoverColor: AppThemes.fixColor3,
                            textColor: AppThemes.fixColor1,
                            text: 'Continue',
                            // width: 270,
                            onTap: () async {
                              int currentWorkspaceId = int.tryParse(await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0') ?? 0;
                              ProjectInfoDataStore().setProjectInfoData(ProjectInfoData(
                                isWelcomePopup: isWelcomePopup,
                                projectName: _controller.text,
                                workspaceId: currentWorkspaceId.toString(),
                                choosePlatformType: choosePlatformType.value,
                                prfLang: selectedPrfLang.value,
                                projectGoal: _projectGolType.value,
                                projectId: projectId,
                                projectSettingId: projectSettingId,
                              ));
                              projectSetupBloc?.add(AddSetupProjects(
                                  projectId: projectId,
                                  projectSettingId: projectSettingId,
                                  projectSetupType: projectSetupType,
                                  projectType: _projectGolType.value,
                                  projectPlatform: choosePlatformType.value,
                                  projectLang: selectedPrfLang.value,
                                  isWelcomePopup: isWelcomePopup));
                            });
                      }
                    ),
                  ),
                ],
              )
            ],
            whichStep: 1);
      },
    );
  }

  Widget _projectName() {
    return HoverBuilder(
      builder: (isHover) {
        return Form(
          key: _formKey,
          child: BlocBuilder<GetProjectBloc, ProjectState>(
            builder: (context, state) {
              return authTextField(
                context: context,
                labelText: "Project Name*",
                fillColor: AppThemes.color3,
                borderColor: isHover? AppThemes.blueHoverColor: AppThemes.color5,
                controller: _controller,
                height: 95,
                width: double.infinity,
                readOnly: true,
                hintTextString: 'Enter project name',
                inputType: InputType.Text,
                isValidationRequired: true,
                errorMessage: 'Please enter the project name',
              );
            },
          ),
        );
      }
    );
  }

  Widget _onChoosePlatform(double middleGap) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: choosePlatformType,
      builder: (context, selected, _) {
        ProjectSetupState state = projectSetupBloc!.state;
        final platformTypes = state.projectPlatformType;
        if (checkEmpty(platformTypes)) {
          return const SizedBox();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: middleGap - 20),
            CommonTemplateText(
              text: 'Choose Platform*',
              style: AppThemes.frontStyle14(),
            ),
            SizedBox(height:5),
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
    }
  }

  _projectGoal() {
    ProjectSetupState state = projectSetupBloc!.state;
    if (!checkEmpty(state.projectSetupType)) {
      projectGolType = state.projectSetupType!;
    }
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
      RText(text: 'Type of Project/Goal*', style: TextStyleTypography.typoNormalStyle14, color: AppThemes.color9, marginBottom: 6),
      HoverBuilder(
        builder: (isHover) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: isHover? AppThemes.appColor: AppThemes.color5, width: 1),
              color: AppThemes.color4,
            ),
            child: RDropdown<String>(
              itemHoverColor: AppThemes.color7,
              menuItemColor: AppThemes.color5,
              itemBorderColor: AppThemes.color4,
              itemBorderWidth: 1,
              dropdownBorderRadius: 4,
              hasBorder: true,
              dropdownPadding:  EdgeInsets.only(top:5, bottom: 5,left: 1,right: 1),
              isDashboard: true,
              showCheckIcon:false,
              height: 44,
              width: double.infinity,
              bgColor: AppThemes.color3,
              cornerRadius: 4,
              iconWidth: 17,
              padding: const EdgeInsets.only(left: 14.0),
              margin: 0.0,
              hintPadding: const EdgeInsets.only(left: 14.0),
              alignment: Alignment.centerLeft,
              iconWidths: 35,
              dropdownMargin: EdgeInsets.only(top: 18),
              expandIcon: Container(
                margin: const EdgeInsets.only(right: 5),
                child: RSVGIcon(
                  imageName: "direction_up",
                  imagePath: "svg",
                  width: 30,
                  height: 20,
                  color: AppThemes.color8,
                 ),
              ),
              icon: Container(
                margin: const EdgeInsets.only(right: 5),
                child: RSVGIcon(
                  imageName: "down_arrow",
                  imagePath: "svg",
                  width: 30,
                  height: 20,
                  color: AppThemes.color8,),
              ),
              borderColor: AppThemes.color4,
              activeColor: AppThemes.color4,
              items: projectGolType,
              selectedValue: !checkEmpty(_projectGolType.value) ? _projectGolType.value : "",
              itemAsString: (item) => item,
              onChanged: (value) {
                _projectGolType.value = value;
              },
              style: AppThemes.frontStyle12(color:AppThemes.color8 ),
              hintStyle: AppThemes.frontStyle12(color:AppThemes.color8),
              itemTextStyle: AppThemes.frontStyle12(color:AppThemes.color9 ),
              defaultTextColor: AppThemes.color9,
              hint: !checkEmpty(_projectGolType.value) ? _projectGolType.value : "Please Select Project Goal",
            ),
          );
        }
      ),
    ]);
  }
  Widget _selectLang(List<String> langList, double middleGap) {
    return ValueListenableBuilder(
      valueListenable: selectedPrfLang,
      builder: (context, value, c) {
        List<String> temLangList = langList.where((lang) => !value.contains(lang)).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: middleGap),
            RawAutocomplete<String>(
              focusNode: focusNode,
              textEditingController: _prfLangController,
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text == '') return [];
                return temLangList.where((String option) {
                  return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                });
              },
              fieldViewBuilder:
                  (BuildContext context, TextEditingController textEditingController, FocusNode focusNode, VoidCallback onFieldSubmitted)
              {
                return _buildAutoFieldView(focusNode, textEditingController);
                /*return Column(
                  children: [
                    _buildAutoFieldView(focusNode, textEditingController),
                    //const SizedBox(height: 1),
                  ],
                );*/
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
                children: value.map((item) => prfLangItem(
                  onTap: () {
                    value.remove(item);
                    selectedPrfLang.notifyListeners();
                  },
                  name: item,
                )).toList(),
              ),
              SizedBox(height: middleGap - 1),
            ] else ...[
              SizedBox(height: middleGap - 1),
            ],
          ],
        );
      },
    );
  }

  Widget _buildAutoFieldView(FocusNode focusNode, TextEditingController controller) {
    return HoverBuilder(
      builder: (isHover) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Preferred Language*',
              style: AppThemes.frontStyle14(color: AppThemes.color9),
            ),
            const SizedBox(height: 11),
            TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: 'Search Technology',
                hintStyle: AppThemes.frontStyle12(color:AppThemes.color8),
                filled: true,
                fillColor: AppThemes.color3,
                suffixIcon: Icon(Icons.search),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: isHover ? AppThemes.appColor : AppThemes.color5),
                  borderRadius: BorderRadius.circular(4),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppThemes.appColor, width: 1.5),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 5),
          ],
        );
      }
    );
  }

  Widget _buildAutoFillView(
      Iterable<String> options,
      AutocompleteOnSelected<String> onSelected,
      ) {
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        decoration: BoxDecoration(
          color: AppThemes.color5,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppThemes.color4, width: 1),
        ),
        constraints: const BoxConstraints(maxHeight: 150, maxWidth: 700),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: options.length,
            itemBuilder: (context, index) {
              final item = options.elementAt(index);
              return HoverBuilder(
                builder: (isHover) {
                  return InkWell(
                    onTap: () {
                      onSelected(item);
                    },
                    child: Container(
                      color: isHover ? AppThemes.color7 : Colors.transparent,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6, // reduced vertical padding
                      ),
                      child: RText(
                        text: item,
                        style: AppThemes.frontStyle12().copyWith(
                          fontWeight: FontWeight.w400,
                          height: 1.3,
                        ),
                        color: AppThemes.color9,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }


  Widget getDivider() {
    return RContainer(
      height: 1,
      bgColor: AppThemes.color2,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  Widget platformItem({double? itemWidth, String name = "", String? iconName, String? iconPath, bool isSelected = false, VoidCallback? onTap}) {
    return HoverBuilder(
      builder: (isHover) {
        return InkWell(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                width: 1,
                color:AppThemes.color5,
              ),
              color: isSelected? AppThemes.appColor:
              isHover ? AppThemes.color5 : AppThemes.color3,

            ),
            height: 44,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (iconName != null&&!checkEmpty(iconName)) ...[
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
      }
    );
  }

  Widget prfLangItem({double? itemWidth, String name = "", VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),

         decoration: BoxDecoration(
           //border: Border.all(color: AppThemes.color5, width: 1),
           borderRadius: BorderRadius.circular(4),
           color: AppThemes.color4,
        ),
         width: itemWidth,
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
}
