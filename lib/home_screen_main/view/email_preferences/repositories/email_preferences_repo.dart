import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:website_builder/data/data_sources/http_source.dart';
import '../../../../../../core/common/constants/api_constants.dart';
import '../model/email_preferences_resp_model.dart';

class EmailPreferencesRepository {
  EmailPreferencesRepository._();
  static final EmailPreferencesRepository instance = EmailPreferencesRepository._();

  HttpService httpService = HttpService.instance;

  Future<List<Preferences>> fetchEmailPreferences() async {
    final response = await http.post(
      Uri.parse(Urls.showcaseBaseUrl + ApiKeys.getEmailPreferences),
      headers: ApiHeaders.headers,
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      if (jsonData['data'] != null) {
        return (jsonData['data'] as List)
            .map((pref) => Preferences.fromJson(pref))
            .toList();
      }
      return [];
    } else {
      throw Exception("Failed to load email preferences: ${response.body}");
    }
  }

  Future<void> updateEmailPreferences(List<Preferences> preferences) async {
    Map<String, dynamic> params = {
      "inputData": {
        "preferences": preferences.map((pref) => pref.toJson()).toList()
      }
    };

    final response = await http.post(
      Uri.parse(Urls.showcaseBaseUrl + ApiKeys.updateEmailPreferences),
      headers: ApiHeaders.headers,
      body: jsonEncode(params),
    );

    final jsonData = json.decode(response.body);
    if (response.statusCode != 200 || jsonData['status'] != 'success') {
      throw Exception(jsonData['msg'] ?? 'Failed to update preferences');
    }
  }
}