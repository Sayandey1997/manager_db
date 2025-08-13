import 'package:flutter/material.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_state.dart';
import 'package:kuick_diagram/home/auth/ui/additional_details_dialog.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/view/create_project/create_project_widgets/create_Project_step.dart';
import 'package:kuick_diagram/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:kuick_diagram/home_screen_main/view/workspace/workSpace_dialog/setup_workspace_dialog.dart';

import '../../home/auth/ui/auth_common.dart';


void getWelcomePopup(OnBoardingState state, BuildContext context, VoidCallback onDialogClosed) {
  BuildContext context = globalContext;
  if (state is OnboardingLoadedState) {
    final onboardingData = state.onboardingModel;
    if (onboardingData.redirectId == 6) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await showDialog(barrierColor: AppThemes.canvasBg.withValues(alpha: 0.75), barrierDismissible: false, context: context, builder: (context) => AdditionalDetailsDialog()).then((_) {
          onDialogClosed();
        });
      });
    } else if (onboardingData.redirectId == 7) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await showDialog(
            barrierColor: AppThemes.canvasBg.withValues(alpha: 0.75),
            barrierDismissible: false,
            context: context,
            builder: (context) => SetupWorkspace(isShowClose: false, isWelcomePopUp: true)).then((_) {
          onDialogClosed();
        });
      });
    } else if (onboardingData.redirectId == 8) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await showDialog(
            barrierColor: AppThemes.canvasBg.withValues(alpha: 0.75),
            barrierDismissible: false,
            context: context,
            builder: (context) => CreateProjectStep(isWelcomePopup: true, createProjectStep: 1)).then((_) {
          onDialogClosed();
        });
      });
    } else if (onboardingData.redirectId == 9) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) {
              return ProjectHeadInfoStep(
                isWelcomePopup: true,
                projectHeadInfoStep: 1,
              );
            }).then((_) {
          onDialogClosed();
        });
      });
    }
  }
}
