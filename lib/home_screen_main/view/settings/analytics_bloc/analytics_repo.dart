import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../../../core/common/constants/api_constants.dart';
import 'analytics_model.dart';

class AnalyticsRepository {
  Future<AnalyticsModel> fetchAnalyticsData({
    required int projectId,
  }) async {
    final url = Urls.showcaseBaseUrl + ApiKeys.analytics;

    final body = jsonEncode({
      'inputData': {
        'cms_project_Id': projectId,
      }
    });

    final response = await http.post(
      Uri.parse(url),
      headers: ApiHeaders.headers,
      body: body,
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      return AnalyticsModel.fromJson(json);
    } else {
      throw Exception('Failed to load analytics data');
    }
  }
}
