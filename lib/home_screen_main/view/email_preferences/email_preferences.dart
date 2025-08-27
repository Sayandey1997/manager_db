import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/button_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/common_header.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import '../../shimmer/email_preferences_shimmer.dart';
import 'bloc/email_preferences_bloc.dart';
import 'bloc/email_preferences_event.dart';
import 'model/email_preferences_resp_model.dart';
import 'bloc/email_preferences_state.dart';

class EmailPreferences extends StatefulWidget {
  const EmailPreferences({super.key, this.onNewProjectTap});
  final void Function()? onNewProjectTap;

  @override
  State<EmailPreferences> createState() => _EmailPreferencesState();
}

class _EmailPreferencesState extends State<EmailPreferences> {
  List<_PreferenceItem> _preferences = [];

  bool _hasLoadedFromApi = false;

  @override
  void initState() {
    super.initState();
    context.read<EmailPreferencesBloc>().add(FetchEmailPreferences());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: RColumn(
          width: double.infinity,
          bgColor: AppThemes.color2,
          paddingBottom: 8.0,
          paddingTop: 30,
          paddingLeft: MediaQuery.sizeOf(context).width / 50,
          paddingRight: MediaQuery.sizeOf(context).width / 50,
          alignment: Alignment.centerLeft,
          children: [
            CommonHeaderForAll(
              showButton: true,
              title: "Setup your email Preferences",
              subTitle: "Update your email address associated with your Kuick Studio account here.",
            ),
            const SizedBox(height: 30),
            BlocBuilder<EmailPreferencesBloc, EmailPreferencesState>(
              builder: (context, state) {
                if (state is EmailPreferencesLoaded && !_hasLoadedFromApi) {
                  _hasLoadedFromApi = true;
                  final apiPreferences = state.preferences;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted) return;
                    setState(() {
                      _preferences = _defaultPreferenceList.map((uiPref) {
                        final match = apiPreferences.firstWhere(
                          (apiPref) => apiPref.key == uiPref.key,
                          orElse: () => Preferences(key: uiPref.key, isEnabled: 0),
                        );
                        return uiPref.copyWith(
                          id: match.id,
                          isChecked: match.isEnabled == 1,
                        );
                      }).toList();
                    });
                  });
                }
                if (state is EmailPreferencesLoading) {
                  return Expanded(
                    child: SingleChildScrollView(
                        child: EmailPreferencesShimmer()
                    ),
                  );
                } else {
                  return

                    Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewPadding.bottom + 20,
                        left: 10,
                        right: 10,
                        top: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ..._preferences.asMap().entries.map(
                                (entry) => _preferenceTile(context, entry.key, entry.value),
                              ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: CommonTemplateButton(
                              onPressed: () {
                                if (state is EmailPreferencesLoading) return;
                                final preferencesToUpdate = _preferences
                                    .map((pref) => Preferences(
                                          id: pref.id,
                                          key: pref.key,
                                          isEnabled: pref.isChecked ? 1 : 0,
                                        ))
                                    .toList();
                                context.read<EmailPreferencesBloc>().add(
                                      UpdateEmailPreferences(preferencesToUpdate),
                                    );
                              },
                              text: "Save preferences",
                              buttonType: ButtonType.fillButton,
                              backgroundColor: AppThemes.appColor,
                              buttonWidth: 131,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _preferenceTile(BuildContext context, int index, _PreferenceItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 3.5),
            child: HoverBuilder(builder: (isHover) {
              return RCheckBox(
                height: 16,
                width: 16,
                value: item.isChecked,
                isEnable: true,
                onChanged: (value) {
                  setState(() {
                    _preferences[index] = item.copyWith(isChecked: value ?? false);
                  });
                },
                selectionColor: AppThemes.appColor,
                selectionTickColor: AppThemes.color9,
                unSelectionColor: isHover ? AppThemes.color1 : AppThemes.color2,
                unSelectionBorderColor: AppThemes.color8,
              );
            }),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _preferences[index] = item.copyWith(isChecked: !item.isChecked);
                    });
                  },
                  child: HoverBuilder(
                    builder: (context) {
                      return CommonTemplateText(
                        text: item.title,
                        textType: TextType.subtitle,
                        style: TextStyle(fontWeight: FontWeight.w600, color: AppThemes.color9),
                      );
                    }
                  ),
                ),
                const SizedBox(height: 2),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _preferences[index] = item.copyWith(isChecked: !item.isChecked);
                    });
                  },
                  child: HoverBuilder(
                    builder: (context) {
                      return CommonTemplateText(
                        text: item.subtitle,
                        textType: TextType.subtitle,
                        style: TextStyle(fontWeight: FontWeight.w400, fontSize: 10, color: AppThemes.color8),
                      );
                    }
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  final List<_PreferenceItem> _defaultPreferenceList = [
    _PreferenceItem(title: "Email Notifications", key: "email_notifications", subtitle: "Receive updates via email", isChecked: false),
    _PreferenceItem(title: "In-App Notifications", key: "in_app_notifications", subtitle: "Get alerts inside the Kuick Studio interface", isChecked: false),
    _PreferenceItem(title: "Project Activity Alerts", key: "project_activity_alerts", subtitle: "Notify when a build is successful, fails, or deployed", isChecked: false),
    _PreferenceItem(title: "Team Mentions", key: "team_mentions", subtitle: "Alert when someone tags or mentions you", isChecked: false),
    _PreferenceItem(title: "Billing Updates", key: "billing_updates", subtitle: "Notify on invoices, plan changes, or payment issues", isChecked: false),
    _PreferenceItem(title: "Feature Announcements", key: "feature_announcements", subtitle: "Get updates about new features or improvements", isChecked: false),
    _PreferenceItem(title: "Quiet Mode (Do Not Disturb)", key: "quiet_mode", subtitle: "Mute non-critical notifications during set hours", isChecked: false),
  ];
}

class _PreferenceItem {
  final int? id;
  final String title;
  final String key;
  final String subtitle;
  final bool isChecked;

  const _PreferenceItem({
    this.id,
    required this.title,
    required this.key,
    required this.subtitle,
    required this.isChecked,
  });

  _PreferenceItem copyWith({
    int? id,
    String? title,
    String? key,
    String? subtitle,
    bool? isChecked,
  }) {
    return _PreferenceItem(
      title: title ?? this.title,
      key: key ?? this.key,
      subtitle: subtitle ?? this.subtitle,
      isChecked: isChecked ?? this.isChecked,
      id: id ?? this.id,
    );
  }
}
