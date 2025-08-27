import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/utils/Textfield_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/button_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import '../../../../../common/helper/navigation_helper.dart';
import '../../../home/auth/ui/auth_common.dart';
import '../../../r_widget/r_input_text.dart';
import '../home_screen_main.dart';
import '../main_boards/dashboard_bloc/dashboard_bloc.dart';
import '../main_boards/dashboard_bloc/dashboard_event.dart';
import '../main_boards/dashboard_bloc/dashboard_state.dart';
import '../../shimmer/seo_shimmer.dart';
import '../project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'bloc/commonheader_bloc.dart';

class SEO extends StatefulWidget {
  final int? projectId;
  final Project project;
  final String appName;
  const SEO({super.key, this.projectId, required this.project, required this.appName});

  @override
  State<SEO> createState() => _SEOState();
}

class _SEOState extends State<SEO> with TickerProviderStateMixin, WidgetsBindingObserver {
  int activeIndex = 0;
  double appbarSize = 75.0;
  bool _isLoading = true;
  // ValueNotifier<int> _selectedValue = ValueNotifier(1);
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  /// controllers
  TextEditingController titleTagController = TextEditingController();
  TextEditingController metaDescriptionController = TextEditingController();
  TextEditingController canonicalTagController = TextEditingController();
  TextEditingController urlStructureController = TextEditingController();
  TextEditingController siteDescriptionController = TextEditingController();
  TextEditingController xmlSitemapController = TextEditingController();
  TextEditingController robotsTxtController = TextEditingController();
  TextEditingController blackLinkProfileController = TextEditingController();
  TextEditingController socialSharingController = TextEditingController();
  TextEditingController googleAnalyticsIDController = TextEditingController();
  TextEditingController googleMyBusinessController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    titleTagController.dispose();
    metaDescriptionController.dispose();
    canonicalTagController.dispose();
    urlStructureController.dispose();
    siteDescriptionController.dispose();
    xmlSitemapController.dispose();
    robotsTxtController.dispose();
    blackLinkProfileController.dispose();
    socialSharingController.dispose();
    googleAnalyticsIDController.dispose();
    googleMyBusinessController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RContainer(
        color: AppThemes.color2,
        height: double.infinity,
        width: double.infinity,
        child: RColumn(
          children: [
            Expanded(
              child: Form(
                key: _formKey,
                child: RContainer(
                    bgColor: AppThemes.color2,
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(30),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //CommonHeader(text:state.items.firstWhere((e) => e.cmsProjectId == widget.projectId).cmsProjectName??"",onSave:(){}),
                            CommonHeader(
                              appName: widget.appName,
                              project: widget.project,
                              isLoading: false,
                            ),
                            SizedBox(
                              height: 30.0,
                            ),
                            Divider(
                              color: AppThemes.color7,
                              height: 1,
                            ),
                            SizedBox(
                              height: 30.0,
                            ),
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
                                        text: "On-Page SEO Settings",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(
                                        height: 10.0,
                                      ),
                                      CommonTemplateText(
                                        text: "Adjust content-related settings to improve your website's ranking.",
                                        textType: TextType.headingSubTitle,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            _isLoading
                                ? SeoShimmer()
                                : Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 30),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: titleTagController,
                                                  labelText: "Title Tag",
                                                  hintText: 'Enter your title tag',
                                                  errorMessage: "Please enter your title tag",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateField(value, titleTagController.text),
                                                )
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: 20.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: metaDescriptionController,
                                                  labelText: "Meta Description",
                                                  hintText: 'Enter your meta description',
                                                  errorMessage: "Please enter your meta description",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateField(value, metaDescriptionController.text),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 11.0,
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: canonicalTagController,
                                                  labelText: "Canonical Tags",
                                                  hintText: 'Enter your canonical tags',
                                                  errorMessage: "Please enter your canonical tags",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateField(value, canonicalTagController.text),
                                                )
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: 20.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: urlStructureController,
                                                  labelText: "URL Structure",
                                                  hintText: 'Enter URL Structure',
                                                  errorMessage: "Please enter URL Structure",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateField(value, urlStructureController.text),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 11.0,
                                      ),
                                      CommonTemplateTextField(
                                        height: 50,
                                        helperTextString: '',
                                        controller: siteDescriptionController,
                                        labelText: "Site Description",
                                        hintText: 'Has all permissions and can manage other roles.',
                                        errorMessage: "Please enter site description",
                                        inputType: InputType.Text,
                                        isValidationRequired: true,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        validator: (value) => validateField(value, siteDescriptionController.text),
                                      ),
                                      SizedBox(
                                        height: 11,
                                      ),
                                      Divider(
                                        color: AppThemes.color7,
                                        height: 1,
                                      ),
                                      SizedBox(
                                        height: 30,
                                      ),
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
                                                  text: "Technical SEO Settings",
                                                  textType: TextType.headingTitle,
                                                ),
                                                SizedBox(
                                                  height: 5.0,
                                                ),
                                                CommonTemplateText(
                                                  text: "Configure technical elements to ensure your website is search-engine friendly.",
                                                  textType: TextType.headingSubTitle,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 31.0,
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: xmlSitemapController,
                                                  labelText: "XML Sitemap",
                                                  hintText: 'Enter sitemap URL',
                                                  errorMessage: "Please enter sitemap URL",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateField(value, xmlSitemapController.text),
                                                )
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: 20.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: robotsTxtController,
                                                  labelText: "Robots.txt",
                                                  hintText: 'Enter robots.txt settings',
                                                  errorMessage: "Please enter robots.txt settings",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateField(value, robotsTxtController.text),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 11,
                                      ),
                                      Divider(
                                        color: AppThemes.color7,
                                        height: 1,
                                      ),
                                      SizedBox(
                                        height: 30,
                                      ),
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
                                                  text: "Off-Page SEO Settings",
                                                  textType: TextType.headingTitle,
                                                ),
                                                SizedBox(
                                                  height: 5.0,
                                                ),
                                                CommonTemplateText(
                                                  text: "Manage external factors that influence your website's authority and ranking.",
                                                  textType: TextType.headingSubTitle,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 30.0,
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: blackLinkProfileController,
                                                  labelText: "Backlink Profile",
                                                  hintText: 'Enter backlinks',
                                                  errorMessage: "Please enter backlinks",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateField(value, blackLinkProfileController.text),
                                                )
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: 20.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                CommonTemplateTextField(
                                                  height: 50,
                                                  helperTextString: '',
                                                  controller: socialSharingController,
                                                  labelText: "Social Sharing:",
                                                  hintText: 'Enter social sharing settings',
                                                  errorMessage: "Please enter social sharing settings",
                                                  inputType: InputType.Text,
                                                  isValidationRequired: true,
                                                  onEditingComplete: () {},
                                                  onValued: (val) {},
                                                  validator: (value) => validateField(value, socialSharingController.text),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 11),
                                      Divider(
                                        color: AppThemes.color7,
                                        height: 1,
                                      ),
                                      SizedBox(
                                        height: 30,
                                      ),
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
                                                  text: "Analytics and Monitoring",
                                                  textType: TextType.headingTitle,
                                                ),
                                                SizedBox(
                                                  height: 5.0,
                                                ),
                                                CommonTemplateText(
                                                  text: "Track and analyze your website's performance with the right tools.",
                                                  textType: TextType.headingSubTitle,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 30.0,
                                      ),
                                      CommonTemplateTextField(
                                        height: 50,
                                        helperTextString: '',
                                        controller: googleAnalyticsIDController,
                                        labelText: "Google Analytics",
                                        hintText: 'Enter Google Analytics ID',
                                        errorMessage: "Please enter Google Analytics ID",
                                        inputType: InputType.Text,
                                        isValidationRequired: true,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        validator: (value) => validateField(value, googleAnalyticsIDController.text),
                                      ),
                                      SizedBox(height: 11),
                                      Divider(
                                        color: AppThemes.color7,
                                        height: 1,
                                      ),
                                      SizedBox(
                                        height: 30,
                                      ),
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
                                                  text: "Local SEO Settings",
                                                  textType: TextType.headingTitle,
                                                ),
                                                SizedBox(
                                                  height: 5.0,
                                                ),
                                                CommonTemplateText(
                                                  text: "Enhance your local search presence with these settings.",
                                                  textType: TextType.headingSubTitle,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 30.0,
                                      ),
                                      CommonTemplateTextField(
                                        height: 50,
                                        helperTextString: '',
                                        controller: googleMyBusinessController,
                                        labelText: "Google My Business",
                                        hintText: 'Enter Google My Business Info',
                                        errorMessage: "Please enter Google My Business Info",
                                        inputType: InputType.Text,
                                        isValidationRequired: true,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        validator: (value) => validateField(value, googleMyBusinessController.text),
                                      ),
                                      SizedBox(height: 11),
                                      CommonTemplateButton(
                                          onPressed: () {
                                            _saveButton();
                                          },
                                          text: "Save Changes",
                                          buttonType: ButtonType.fillButton,
                                          backgroundColor: AppThemes.appBlueColor),
                                    ],
                                  ),
                          ],
                        ),
                      ),
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveButton() {
    if (_formKey.currentState!.validate()) {
      /*  print(titleTagController.text);
      print(metaDescriptionController.text);
      print(urlStructureController.text);
      print(siteDescriptionController.text);
      print(xmlSitemapController.text);
      print(robotsTxtController.text);
      print(blackLinkProfileController.text);
      print(socialSharingController.text);
      print(googleAnalyticsIDController.text);
      print(googleMyBusinessController.text); */
    }
  }

  /* void _save() {
    // context.read<SeoSettingsBloc>().add(UpdateSeoSettingsData(
    //   seo:SeoSettingsModel(
    //     titleTag: titleTagController.text,
    //     metaDescription: metaDescriptionController.text,
    //     urlStructure: urlStructureController.text,
    //     siteDescription: siteDescriptionController.text,
    //     xmlSitemapUrl: xmlSitemapController.text,
    //     robotsTxt: robotsTxtController.text,
    //     backlinks: blackLinkProfileController.text,
    //     socialSharing: socialSharingController.text,
    //     googleAnalyticsID: googleAnalyticsIDController.text,
    //     googleMyBusiness: googleMyBusinessController.text,
    //   ) ));
  } */
}

/*
class CommonHeader extends StatefulWidget {
  const CommonHeader({super.key, required this.onSave(), this.text, required this.projectId});
  final VoidCallback onSave;
  final String? text;
  final int projectId;

  @override
  State<CommonHeader> createState() => _CommonHeaderState();
}

class _CommonHeaderState extends State<CommonHeader> {
  Project _project = Project();
  
  @override
  void initState() {
    callBlocFunc();
    super.initState();
  }

  callBlocFunc()async{
    String workSpaceId = await HiveDBService().hiveGetString(HiveConstants.currentWorkspaceId) ?? '0';
    context.read<GetProjectBloc>().add(GetSpecificProject(workSpaceId.toInt ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              HoverBuilder(builder: (isHovered) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: isHovered ? AppThemes.color9 : Colors.transparent, width: 1)),
                  ),
                  child: Row(
                    children: [
                      CommonTemplateText(
                        text: widget.text ?? 'Project Name',
                        textType: TextType.headingTitle,
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      RSVGIcon(
                        imageName: 'maximize',
                        imagePath: 'svg',
                        color: AppThemes.color9,
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        // Spacer(),
        Align(
          alignment: Alignment.topRight,
          child: Row(
            children: [
              /* CommonTemplateButton( onPressed: () {}, text: "Share",buttonWidth: 65, focusedBorderColor: AppThemes.color8,), */
              SizedBox(width: 10),
              BlocConsumer<GetProjectBloc, ProjectState>(
                listener: (context, state) {
                  if(state is FetchProjectsListData)
                  {
                    // print('afasfasd::::::::: ${state.items.firstWhere((project)=> project.cmsProjectId == widget.projectId)}');
                  //  _project = state.projects..firstWhere((project)=> project.cmsProjectId == widget.projectId);
                 _project = state.projects?.firstWhere((project)=> project.cmsProjectId == widget.projectId) ?? Project();
                  }
                },
                builder: (context, state) {
                  // if(state is FetchProjectsListData){
                  return !checkEmpty(_project) ?CommonTemplateButton(
                    onPressed: () {
                      onMyDesignTemplateClick(_project, context);
                    },
                    text: 'Open Editor',
                    buttonType: ButtonType.fillButton,
                    backgroundColor: AppThemes.appColor,
                    buttonWidth: 100,
                  ): CircularProgressIndicator();
                  // }
                  // else if(state is GeneralSetupLoading){
                  //   return CircularProgressIndicator();
                  // }
                  // else{
                  //   return Text('Error page');
                  // }
                  
                },
              ),
              /* BlocBuilder<GetProjectBloc, ProjectState>(
                builder: (context, state) {
                  if(state is FetchProjectsListData){

                  }
                  else{
                    return CircularProgressIndicator();
                  }
                  final project = state.items.firstWhere((project)=> project.cmsProjectId == projectId);
                  return (!checkEmpty(project))? CommonTemplateButton(
                    onPressed: () {
                      EasyLoading.show();
                      onMyDesignTemplateClick(project, context);
                    },
                    text: "Open Editor",
                    buttonType: ButtonType.fillButton,
                    backgroundColor: AppThemes.appColor,
                    buttonWidth: 100,
                  ): SizedBox();                  
                },
              ), */
            ],
          ),
        )
      ],
    );
  }
}
*/
class CommonHeader extends StatelessWidget {
  final String appName;
  final Project project;
  final bool isLoading;
  const CommonHeader({
    super.key,
    required this.appName,
    required this.project,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    if (project.cmsProjectId == null) {
      final dashboardState = context.read<DashboardBloc>().state;
      if (dashboardState is DefaultState && dashboardState.comingFromProjects == true) {
        CustomNavigationHelper.router.go('${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}');
      } else {
        leftItemName.value = "All Projects";
        globalContext.read<DashboardBloc>().add(ShowDefaultEvent(comingFromProjects: false));
      }
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              HoverBuilder(
                builder: (isHovered) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: isHovered ? AppThemes.color9 : Colors.transparent,
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        BlocBuilder<CommonheaderBloc, CommonheaderState>(buildWhen: (previous, current) {
                          return current != previous;
                        }, builder: (context, state) {
                          if (state is CommonheaderUpdated) {
                            return checkEmpty(state.headerText)
                                ? CommonTemplateText(text: appName, textType: TextType.headingTitle)
                                : CommonTemplateText(text: state.headerText, textType: TextType.headingTitle);
                          } else {
                            return CommonTemplateText(text: appName, textType: TextType.headingTitle);
                          }
                        }),
                        const SizedBox(width: 12),
                        RSVGIcon(
                          imageName: 'maximize',
                          imagePath: 'svg',
                          color: AppThemes.color9,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.topRight,
          child: (isLoading)
              ? Text('Loading...')
              : CommonTemplateButton(
                  onPressed: () {
                    onMyDesignTemplateClick(project, context);
                  },
                  text: 'Open Editor',
                  buttonType: ButtonType.fillButton,
                  backgroundColor: AppThemes.appColor,
                  buttonWidth: 100,
                ),
        ),
      ],
    );
    /*  return BlocConsumer<GetProjectBloc, ProjectState>(
      listener: (context, state) {
        if (state is FetchProjectsListData) {
          final foundProject = state.projects?.firstWhere(
            (project) => project.cmsProjectId == widget.projectId,
            orElse: () => Project(), // fallback
          );

          if (!checkEmpty(foundProject)) {
            setState(() {
              _project = foundProject;
              appName = foundProject?.cmsProjectName ?? '';
            });
          }
        }
      },
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  HoverBuilder(
                    builder: (isHovered) {
                      return Container(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: isHovered ? AppThemes.color9 : Colors.transparent,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            CommonTemplateText(
                              text: appName,
                              textType: TextType.headingTitle,
                            ),
                            const SizedBox(width: 12),
                            RSVGIcon(
                              imageName: 'maximize',
                              imagePath: 'svg',
                              color: AppThemes.color9,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: CommonTemplateButton(
                onPressed: () {
                  onMyDesignTemplateClick(_project!, context);
                },
                text: 'Open Editor',
                buttonType: ButtonType.fillButton,
                backgroundColor: AppThemes.appColor,
                buttonWidth: 100,
              ),
              /* 
              child: BlocConsumer<GetProjectBloc, ProjectState>(
                listener: (context, state) {
                  if (state is FetchProjectsListData) {
                    final foundProject = state.projects?.firstWhere(
                      (project) => project.cmsProjectId == widget.projectId,
                      orElse: () => Project(), // fallback
                    );

                    if (!checkEmpty(foundProject)) {
                      setState(() {
                        _project = foundProject;
                      });
                    }
                  }
                },
                builder: (context, state) {
                  if (_project != null && !checkEmpty(_project)) {
                    return CommonTemplateButton(
                      onPressed: () {
                        onMyDesignTemplateClick(_project!, context);
                      },
                      text: 'Open Editor',
                      buttonType: ButtonType.fillButton,
                      backgroundColor: AppThemes.appColor,
                      buttonWidth: 100,
                    );
                  }

                  if (state is GeneralSetupLoading || state is! FetchProjectsListData) {
                    return const CircularProgressIndicator();
                  }

                  return const SizedBox(); // Empty fallback
                },
              ),
           */
            ),
          ],
        );
      }, 
    );*/
  }
}

String? validateField(String? value, String? controller) {
  if (value == null || value.isEmpty) {
    return "This Field is Empty";
  }
  return null; // valid
}

Future<void> onMyDesignTemplateClick(Project project, BuildContext context) async {
  await setHeaderData(project: project);
  String userId = await HiveDBService().hiveGetString(HiveConstants.userId) ?? "";
  ProjectInfoDataStore()
      .setProjectInfoData(ProjectInfoData(projectId: project.cmsProjectId.toString(), projectName: project.cmsProjectName, userId: userId));
  // ProjectInfoData? data = ProjectInfoDataStore().getProjectInfoData();
  Constants.isCameBackFromPreviewSection = false;
  EasyLoading.dismiss();
  print("pageId:${ApiConstants.pageId}");
  print("projectId:${ApiConstants.projectId}");
  CustomNavigationHelper.router.go('${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}',
      extra: {'id': ApiConstants.projectId, 'pageId': ApiConstants.pageId});
}
