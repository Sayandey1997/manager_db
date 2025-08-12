import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:website_builder/data/data_sources/http_source.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace_team/team_resp_model.dart';
import '../../../../../core/common/constants/api_constants.dart';

class TeamRepository {
  TeamRepository._();
  static final TeamRepository instance = TeamRepository._();

  HttpService httpService=HttpService.instance;

  Future<List<TeamData>> fetchTeamMembers() async {
    final response = await http.post(Uri.parse(Urls.showcaseBaseUrl + ApiKeys.teamList), headers: ApiHeaders.headers);
    
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final teamModel = TeamModel.fromJson(jsonData);
      return teamModel.data ?? [];
    } else {
      throw Exception("Failed to load team members");
    }
  }

  Future<void> removeTeamMember(String memberId, List<String> projectAccess) async {
    Map<String,dynamic> params = {
      "inputData": {
        "projectAccess": projectAccess,
        "access_user_login_Id": memberId

      }
    };
    final response = await http.post(Uri.parse(Urls.showcaseBaseUrl + ApiKeys.removeTeamMember),
      headers: ApiHeaders.headers,
      body: jsonEncode(params),
    );


    final jsonData = json.decode(response.body);
    if (response.statusCode != 200 || jsonData['status'] != 'success') {
      throw Exception(jsonData['msg'] ?? 'Failed to remove member');
    }
  }
}

