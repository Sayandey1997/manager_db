class DashboardDataModel {
  final String? status;
  final String? msg;
  final PoweredBy? poweredby;
  final DataRows? datarows;

  DashboardDataModel({
    this.status,
    this.msg,
    this.poweredby,
    this.datarows,
  });

  factory DashboardDataModel.fromJson(Map<String, dynamic> json) {
    return DashboardDataModel(
      status: json['status'],
      msg: json['msg'],
      poweredby: json['poweredby'] != null
          ? PoweredBy.fromJson(json['poweredby'])
          : null,
      datarows: json['datarows'] != null
          ? DataRows.fromJson(json['datarows'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
      'poweredby': poweredby?.toJson(),
      'datarows': datarows?.toJson(),
    };
  }
}

class PoweredBy {
  final String? type;
  final String? text;

  PoweredBy({this.type, this.text});

  factory PoweredBy.fromJson(Map<String, dynamic> json) {
    return PoweredBy(
      type: json['type'],
      text: json['text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'text': text,
    };
  }
}

class DataRows {
  final List<PageOverviewItem>? pageoverview;

  DataRows({this.pageoverview});

  factory DataRows.fromJson(Map<String, dynamic> json) {
    return DataRows(
      pageoverview: (json['pageoverview'] as List<dynamic>?)
          ?.map((e) => PageOverviewItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageoverview': pageoverview?.map((e) => e.toJson()).toList(),
    };
  }
}

class PageOverviewItem {
  final String? key;
  final String? value;
  final String? label;

  PageOverviewItem({this.key, this.value, this.label});

  factory PageOverviewItem.fromJson(Map<String, dynamic> json) {
    return PageOverviewItem(
      key: json['key'],
      value: json['value'],
      label: json['label'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'value': value,
      'label': label,
    };
  }
}

class Poweredby {
  String? type;
  String? text;

  Poweredby({this.type, this.text});

  Poweredby.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    text = json['text'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['text'] = this.text;
    return data;
  }
}

class Datarows {
  List<Pageoverview>? pageoverview;

  Datarows({this.pageoverview});

  Datarows.fromJson(Map<String, dynamic> json) {
    if (json['pageoverview'] != null) {
      pageoverview = <Pageoverview>[];
      json['pageoverview'].forEach((v) {
        pageoverview!.add(new Pageoverview.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.pageoverview != null) {
      data['pageoverview'] = this.pageoverview!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Pageoverview {
  String? key;
  String? value;
  String? label;

  Pageoverview({this.key, this.value, this.label});

  Pageoverview.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    value = json['value'];
    label = json['label'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['key'] = this.key;
    data['value'] = this.value;
    data['label'] = this.label;
    return data;
  }
}
