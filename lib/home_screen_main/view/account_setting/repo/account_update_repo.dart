import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../../../core/common/constants/api_constants.dart';
import '../model/get_user_model.dart';

class UpdateUserAccountRepo {
  Future<GetUserDetailsModel> getUserDetails() async {
    final url = Urls.darshitaBaseUrl + ApiKeys.getUserDetails;

    final response = await http.post(
      Uri.parse(url),
      headers: ApiHeaders.headers,
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      return GetUserDetailsModel.fromJson(json);
    } else {
      throw Exception('Failed to load analytics data');
    }
  }

  Future<bool> updateUserDetails({
    required String userName,
    String? userProfileImage,
  }) async {
    final url = Urls.darshitaBaseUrl + ApiKeys.updatedUpdateUserDetails;

    final body = jsonEncode({
      'inputData': {
        "login_user_Name": userName,
        "login_user_Profile_Image": userProfileImage,
      }
    });
    
    final response = await http.post(
      Uri.parse(url),
      headers: ApiHeaders.headers,
      body: body,
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
