class EmailPreferences {
  InputData? inputData;

  EmailPreferences({this.inputData});

  EmailPreferences.fromJson(Map<String, dynamic> json) {
    inputData = json['inputData'] != null
        ? new InputData.fromJson(json['inputData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.inputData != null) {
      data['inputData'] = this.inputData!.toJson();
    }
    return data;
  }
}

class InputData {
  List<Preferences>? preferences;

  InputData({this.preferences});

  InputData.fromJson(Map<String, dynamic> json) {
    if (json['preferences'] != null) {
      preferences = <Preferences>[];
      json['preferences'].forEach((v) {
        preferences!.add(new Preferences.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.preferences != null) {
      data['preferences'] = this.preferences!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Preferences {
  int? id;
  String? key;
  int? isEnabled;

  Preferences({this.id, this.key, this.isEnabled});

  Preferences.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    key = json['key'];
    isEnabled = json['is_enabled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['key'] = this.key;
    data['is_enabled'] = this.isEnabled;
    return data;
  }
}
