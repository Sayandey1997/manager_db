import 'package:flutter/material.dart';
import 'package:website_builder/core/r_widgets/r_column.dart';
import 'package:website_builder/core/r_widgets/r_container.dart';
import 'package:website_builder/core/r_widgets/r_input_text.dart';
import 'package:website_builder/core/r_widgets/r_row.dart';
import 'package:website_builder/core/r_widgets/r_svgicon.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/settings/seo.dart';
import 'package:website_builder/features/select_template/models/get_project_response.dart';
import 'package:website_builder/features/select_template/utils/top_aligned_textarea.dart';
import 'package:website_builder/features/theme/data.dart';
import '../../../utils/Textfield_utils.dart';
import '../../../utils/button_utils.dart';
import '../../../utils/title_utils.dart';
import '../../shimmer/domain_shimmer.dart';

class Domain extends StatefulWidget {
  final int? projectId;
  final Project project;
  final String appName;
  const Domain({super.key, this.projectId, required this.project, required this.appName});

  @override
  State<Domain> createState() => _DomainState();
}

class _DomainState extends State<Domain> with TickerProviderStateMixin, WidgetsBindingObserver {
  int activeIndex = 0;
  // ValueNotifier<int> _selectedValue = ValueNotifier(1);
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  ValueNotifier<bool> isDomainTest = ValueNotifier(false);
  bool _isLoading= true;

  /// controllers
  TextEditingController domainController = TextEditingController();
  TextEditingController ipAddressController = TextEditingController();
  TextEditingController cNameController = TextEditingController();
  TextEditingController sslController = TextEditingController();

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
    domainController.dispose();
    ipAddressController.dispose();
    cNameController.dispose();
    sslController.dispose();
    super.dispose();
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
                        padding: const EdgeInsets.only(left: 30.0, right: 30.0, top: 30, bottom: 30),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //CommonHeader(text: state.items.firstWhere((e) => e.cmsProjectId == widget.projectId).cmsProjectName??"",onSave:(){}),
                            CommonHeader(appName: widget.appName, project: widget.project, isLoading: false,),
                            SizedBox(
                              height: 30,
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
                                        text: "Domain Setup",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(
                                        height: 10.0,
                                      ),
                                      CommonTemplateText(
                                        text: "Add Your Custom Domain",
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

                            _isLoading? DomainShimmer():
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RRow(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: CommonTemplateTextField(
                                          suffixIcon: Padding(
                                            padding: EdgeInsets.symmetric(vertical: 12),
                                            child: RSVGIcon(
                                              imageName: 'Checked_circle_blue',
                                              imagePath: 'svg',
                                              color: AppThemes.appBlueColor,
                                            ),
                                          ),
                                          height: 50,
                                          helperTextString: '',
                                          controller: domainController,
                                          labelText: "Custom Domain",
                                          hintText: 'e.g., yourdomain.com',
                                          errorMessage: "Please Enter your custom Domain",
                                          inputType: InputType.Text,
                                          isValidationRequired: true,
                                          onEditingComplete: () {},
                                          onValued: (val) {},
                                          validator: (value) => validateField(value, domainController.text),
                                        )),
                                    SizedBox(
                                      width: 10.0,
                                    ),
                                    Container(
                                        margin: EdgeInsets.only(top: 5),
                                        child: CommonTemplateButton(
                                          onPressed: () {},
                                          text: 'Add Domain',
                                          buttonType: ButtonType.fillButton,
                                          backgroundColor: AppThemes.appColor,
                                          buttonWidth: 102,
                                        )),
                                  ],
                                ),

                            SizedBox(height: 11.0),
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
                                        text: "DNS Settings",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(
                                        height: 5.0,
                                      ),
                                      CommonTemplateText(
                                        text: "Configure DNS Records",
                                        textType: TextType.headingSubTitle,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30.0),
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
                                        controller: ipAddressController,
                                        labelText: "A Record",
                                        hintText: 'Enter IP Address',
                                        errorMessage: "Please enter IP address",
                                        inputType: InputType.Text,
                                        isValidationRequired: true,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        validator: (value) => validateField(value, ipAddressController.text),
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(width: 20),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CommonTemplateTextField(
                                        height: 50,
                                        helperTextString: '',
                                        controller: cNameController,
                                        labelText: "CNAME Record",
                                        hintText: 'e.g. www.yourdomain.com',
                                        errorMessage: "Please enter the record",
                                        inputType: InputType.Text,
                                        isValidationRequired: true,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        validator: (value) => validateField(value, cNameController.text),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 30.0,
                            ),
                            /*CommonTemplateButton(onPressed: () {
                                  widget.onOpenQuickStudioTap!();
                                }, text:"Save DNS Settings",buttonType: ButtonType.fillButton,backgroundColor: AppThemes.appColor,buttonWidth: 139),
                                SizedBox(height: 30,),*/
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
                                        text: "SSL Setup",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(
                                        height: 5.0,
                                      ),
                                      CommonTemplateText(
                                        text: "Install SSL Certificate",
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
                            TopAlignedTextField(
                              text: "SSL Certificate",
                              hintText: 'Enter or Paste SSL Certificate Here',
                              controller: sslController,
                              isValidationRequired: true,
                              validator: (value) => validateField(
                                value,
                                sslController.text,
                              ),
                            ),
                            SizedBox(
                              height: 30.0,
                            ),
                            CommonTemplateButton(
                                onPressed: () {}, text: "Install SSL", buttonType: ButtonType.fillButton, backgroundColor: AppThemes.appColor),
                            SizedBox(
                              height: 30,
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
                                        text: "Test Domain Setup",
                                        textType: TextType.headingTitle,
                                      ),
                                      SizedBox(
                                        height: 5.0,
                                      ),
                                      CommonTemplateText(
                                        text: "Test Your Domain",
                                        textType: TextType.headingSubTitle,
                                      ),
                                    ],
                                  ),
                                ),
                                CommonTemplateButton(
                                  onPressed: () {
                                    isDomainTest.value = !isDomainTest.value;
                                  },
                                  text: "Test Your Domain",
                                  buttonType: ButtonType.fillButton,
                                  backgroundColor: AppThemes.appColor,
                                  buttonWidth: 132,
                                ),
                              ],
                            ),
                            ValueListenableBuilder<bool>(
                              valueListenable: isDomainTest,
                              builder: (context, value, child) {
                                if (!value) return SizedBox.shrink();
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 30),
                                    CommonTemplateText(
                                      textType: TextType.extraText,
                                      text: 'Domain setup test passed successfully!',
                                      style: AppThemes.frontStyle16().copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AppThemes.lightGreenColor,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),

                            SizedBox(height: 30.0),
                            CommonTemplateButton(
                                onPressed: () {
                                  _saveButton();
                                },
                                text: "Save Changes",
                                buttonType: ButtonType.fillButton,
                                backgroundColor: AppThemes.appColor),
                          ],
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

  void _saveButton() {
    /* if(_formKey.currentState!.validate()){
      print(domainController.text);
      print(ipAddressController.text);
      print(cNameController.text);
      print(sslController.text);
    } */
  }
}

String? validateField(String? value, String? projectName) {
  RegExp validDomain = RegExp(r'^(?!-)([a-zA-Z0-9-]{1,63}\.)+[a-zA-Z]{2,}$');
  if (value == null || value.isEmpty) {
    return "Please Enter Your  Domain";
  } else if (!validDomain.hasMatch(value)) {
    return "Please Enter Valid Domain(e.g. yourdomain.com)";
  }
  return null;
}
