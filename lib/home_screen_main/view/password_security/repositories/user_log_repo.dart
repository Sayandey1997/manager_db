import 'dart:convert';

import 'package:http/http.dart' as http;
import '../../../../../../core/common/constants/api_constants.dart';
import '../model/user_log_model.dart';

class UserLogRepo {
  Future<UserLogModel> fetchUserLogData() async {
    final url = Urls.showcaseBaseUrl + ApiKeys.getUserLogs;

    final response = await http.post(Uri.parse(url), headers: ApiHeaders.headers);

    if (response.statusCode == 200) {
    
      final Map<String, dynamic> json = jsonDecode(response.body);
      return UserLogModel.fromJson(json);
    } else {
      throw Exception('Failed to load notifications');
    }
  }
}
