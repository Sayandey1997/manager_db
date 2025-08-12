import 'dart:convert';

import 'package:http/http.dart' as http;
import '../../../../../../core/common/constants/api_constants.dart';
import '../model/notification_model.dart';

class NotificationRepo {
  Future<NotificationResponse> fetchNotification() async {
    final url = Urls.showcaseBaseUrl + ApiKeys.getNotification;

    final response = await http.post(Uri.parse(url), headers: ApiHeaders.headers);

    if (response.statusCode == 200) {
    
      final Map<String, dynamic> json = jsonDecode(response.body);
      return NotificationResponse.fromJson(json);
    } else {
      throw Exception('Failed to load notifications');
    }
  }
}
