import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_locales/flutter_locales.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/dashboard_bloc/dashboard_operations_bloc.dart';

import '../../../../../../core/r_widgets/r_input_text.dart';
import '../../../../../../core/r_widgets/r_svgicon.dart';
import '../../../../../editor/view/mobile_responsive/mobile_responsive_right_panel.dart';
import '../../../../../theme/bloc/bloc.dart';
import '../../../../../theme/bloc/state.dart';
import '../../../../../theme/data.dart';
import 'bloc/searchbutton_bloc.dart';

class HoverableSearchButton extends StatefulWidget {
  // final FocusNode searchNode;
  final int clearTrigger;
  final TextEditingController searchController;

  const HoverableSearchButton({
    super.key,
    // required this.searchNode,
    required this.searchController,
    required this.clearTrigger,
  });

  @override
  State<HoverableSearchButton> createState() => _HoverableSearchButtonState();
}

class _HoverableSearchButtonState extends State<HoverableSearchButton> {
  bool isHovered = false;

  int? lastClearTrigger;

  @override
  void didUpdateWidget(covariant HoverableSearchButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.clearTrigger != oldWidget.clearTrigger) {
      widget.searchController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        // final cardColor = AppThemes.color3;
        final hintColor = AppThemes.color8;
        final iconColor = AppThemes.color9;

        return BlocConsumer<SearchbuttonBloc, SearchbuttonState>(
          listener: (context, state) {
            if(state is ClearSearchButton)
            {
               widget.searchController.clear();
            }
          },
          builder: (context, state) {
            return HoverBuilder(builder: (isHovered) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: RInputText(
                  fillColor: AppThemes.color3,
                  textFieldDecorationFilled: true,
                  labelText: '',
                  controller: widget.searchController,
                  isSetting: true,
                  borderColor: isHovered ? AppThemes.appBlueColor : Colors.transparent,
                  suffixBoxContraints: const BoxConstraints(
                    minWidth: 24,
                    minHeight: 24,
                  ),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: RSVGIcon(
                      imageName: "icon_search",
                      imagePath: "icon",
                      height: 16.0,
                      width: 16.0,
                      color: iconColor,
                    ),
                  ),
                  isEndContainerShow: true,
                  height: 31, //!isHovered ? 33 : Constants.widgetHeight,
                  width: 300,
                  // textColor: iconColor,
                  // color: iconColor,
                  contentPadding: const EdgeInsets.only(
                    left: 14.0,
                    top: 4.0,
                    right: 14,
                    bottom: 4,
                  ),
                  enabled: true,
                  cursorColor: iconColor,
                  bgColor: Colors.transparent,
                  hintTextColor: hintColor,
                  fontSize: 12,
                  verticalGap: 14,
                  cornerRadius: 4,
                  hintTextString: Locales.string(context, "Search"),
                  borderWidth: isHovered ? 2 : 0,
                  // focusColor: iconColor,
                  fontWeight: FontWeight.w400,
                  inputType: InputType.Text,
                  isDropDownShow: false,
                  inputTextSuffixShow: false,
                  onChange: (val) {
                    // context.read<GetProjectBloc>().add(SearchEvent(val));DashboardOperationsBloc
                    context.read<DashboardOperationsBloc>().add(SearchForAllProjectEvent(val));
                  },
                  borderType: BorderType.Default,
                ),
              );
            });
          },
        );
      },
    );
  }
}
