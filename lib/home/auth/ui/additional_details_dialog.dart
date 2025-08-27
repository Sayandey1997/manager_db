import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_event.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';
import 'package:kuick_diagram/r_widget/r_common_dialog.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_radios.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';



class AdditionalDetailsDialog extends StatefulWidget {
  const AdditionalDetailsDialog({super.key});
  @override
  State<AdditionalDetailsDialog> createState() => _AdditionalDetailsDialogState();
}

class _AdditionalDetailsDialogState extends State<AdditionalDetailsDialog> {
  List<String> jobRoleList = ['Web Designer', 'Project Manager', 'Web Developer', 'Agency Owner', 'Content Manager', 'Content Writer', 'Others'];

  List<String> teamSizeList = ['1-5', '6-10', '11-20', '21-50', '50+'];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final ValueNotifier<String> _roleNotifier = ValueNotifier('Web Designer');
  final ValueNotifier<String> _teamSizeNotifier = ValueNotifier('1-5');
  bool isNetworkConnected = false;
  @override
  Widget build(BuildContext context) {
    return Center(
        child: Stack(
      children: [
        Container(
          width: 490,
          padding: const EdgeInsets.only(top: 50,left: 50,right: 50),
          decoration: getLoginDialogDecoration(context),
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 50),
            child: BlocConsumer<ConnectivityBloc, ConnectivityState>(
              listener: (context, state) {
                if (state is ConnectivityLoadSuccess) {
                  if (state.isConnected == false) {
                    showToastMessage(context, false, "No Network Connection");
                  }
                }
              },
              builder: (context, state) {
                if (state is ConnectivityLoadSuccess) {
                  isNetworkConnected = state.isConnected;
                  if (state.isConnected == true) {
                    return Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            height: 32,
                            alignment: Alignment.centerLeft,
                            text: "Additional Details",
                            color: AppThemes.color9,
                            style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06, fontWeight: FontWeight.w600),
                          ),
                          RText(
                            text: 'Select your job role and team size to continue.',
                            color: AppThemes.color8,
                            style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
                          ),
                          const SizedBox(
                            height: 26,
                          ),
                          HoverBuilder(
                            builder: (isHover) {
                              return authTextField(
                                context: context,
                                fillColor: AppThemes.color3,
                                borderColor: isHover? AppThemes.blueHoverColor : AppThemes.color5,
                                controller: _nameController,
                                labelText: "Full Name*",
                                hintTextString: 'Enter your name',
                                inputType: InputType.Text,
                                isValidationRequired: true,
                                errorMessage: "Please enter your name",
                              );
                            }
                          ),
                          const SizedBox(height: 26),
                          RText(
                            text: 'What’s your role?',
                            color: AppThemes.color9,
                            style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w400),
                          ),
                          Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.start,
                            runSpacing: 15,
                            children: [
                              const SizedBox(width: double.infinity),
                              for (String jobRole in jobRoleList)
                                ValueListenableBuilder(
                                    valueListenable: _roleNotifier,
                                    builder: (context, value, child) {
                                      return RadioButton(
                                        text: jobRole.toString(),
                                        value: value,
                                        onChanged: (val) {
                                          _roleNotifier.value = jobRole.toString();
                                        },
                                      );
                                    })
                            ],
                          ),
                          const SizedBox(height: 30),
                          RText(
                            text: 'Select your team size',
                            color: AppThemes.color9,
                            style: TextStyleTypography.typoNormalStyle14.copyWith(fontWeight: FontWeight.w400),
                          ),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.start,
                            runSpacing: 15,
                            children: [
                              const SizedBox(width: double.infinity),
                              for (String teamSized in teamSizeList)
                                SizedBox(
                                  width: 130,
                                  child: ValueListenableBuilder(
                                      valueListenable: _teamSizeNotifier,
                                      builder: (context, value, child) {
                                        return RadioButton(
                                          text: teamSized.toString(),
                                          value: value,
                                          onChanged: (val) {
                                            _teamSizeNotifier.value = teamSized.toString();
                                          },
                                        );
                                      }),
                                )
                            ],
                          ),
                          const SizedBox(height: 30),
                          HoverBuilder(
                            builder: (isHover) {
                              return CommonButton(
                                height: 44,
                                width: double.infinity,
                                text: 'Save & Continue',
                                color: isHover? AppThemes.blueHoverColor :AppThemes.appColor,
                                textColor: AppThemes.color9,
                                onTap: () {
                                  if (_formKey.currentState!.validate()) {
                                    onSubmitAdditionalDetails(
                                        context: context, isNetworkConnected: isNetworkConnected, userName: _nameController.text, userRole: _roleNotifier.value, userTeam: _teamSizeNotifier.value);
                                  }
                                },
                              );
                            }
                          )
                        ],
                      ),
                    );
                  } else {
                    return const SizedBox();
                  }
                } else {
                  return const SizedBox();
                }
              },
            ),
          ),
        ),
        // Positioned(
        //   top: 20,
        //   right: 20,
        //   child: Visibility(
        //     visible: widget.isShowClose,
        //     child: GestureDetector(
        //       onTap: () {
        //         Navigator.of(context).pop();
        //       },
        //       child: RSVGIcon(
        //         imageName: 'cross',
        //         imagePath: 'svg',
        //         height: 12,
        //         width: 12,
        //         color: AppThemes.getIconColor(),
        //       ),
        //     ),
        //   ),
        // ),
      ],
    ));
  }
}

void onSubmitAdditionalDetails({required BuildContext context, String? userName, String? userRole, String? userTeam, bool isNetworkConnected = false}) {
  try {
    if (isNetworkConnected) {
      var updateUserBloc = BlocProvider.of<UpdateUserDetailsBloc>(context);
      updateUserBloc.add(
        OnUpdateUserDetailsEvent(
          params: {
            "inputData": {"user_name": userName, "user_role": userRole, "user_team": userTeam, "type": "user_details"}
          },
        ),
      );
    } else {
      showToastMessage(context, false, "No Network Connection");
    }
  } catch (e) {
    showToastMessage(context, false, e.toString());
  }
}

class RadioButton extends StatelessWidget {
  final String value;
  final String? text;
  final void Function(String)? onChanged;
  const RadioButton({super.key, this.value = "", this.text, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return RRadios(
      title: text,
      titleStyle: AppThemes.frontStyle12().copyWith(color: AppThemes.color9),
      value: text == value,
      onChanged: (val) {
        onChanged!(text.toString());
      },
      width: 18,
      height: 18,
      border: true,
    );
  }
}
