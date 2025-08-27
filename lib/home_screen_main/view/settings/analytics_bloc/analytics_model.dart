class AnalyticsModel {
  final String? status;
  final String? msg;
  final PoweredBy? poweredBy;
  final DataRows? dataRows;
  final String? statusCode;

  AnalyticsModel({
    this.status,
    this.msg,
    this.poweredBy,
    this.dataRows,
    this.statusCode,
  });

  factory AnalyticsModel.fromJson(Map<String, dynamic> json) {
    return AnalyticsModel(
      status: json['status'],
      msg: json['msg'],
      poweredBy: json['poweredby'] != null
          ? PoweredBy.fromJson(json['poweredby'])
          : null,
      dataRows: json['datarows'] != null
          ? DataRows.fromJson(json['datarows'])
          : null,
      statusCode: json['statuscode'],
    );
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
}

class DataRows {
  final List<PageOverview>? pageOverview;
  final List<Acquisition>? acquisition;
  final List<PlatformOverview>? platformOverview;
  final List<NewVsReturningOverview>? newVsReturningOverview;
  final String? gaStartFrom;

  DataRows({
    this.pageOverview,
    this.acquisition,
    this.platformOverview,
    this.newVsReturningOverview,
    this.gaStartFrom,
  });

  factory DataRows.fromJson(Map<String, dynamic> json) {
    return DataRows(
      pageOverview: (json['pageoverview'] as List<dynamic>?)
          ?.map((e) => PageOverview.fromJson(e))
          .toList(),
      acquisition: (json['acquisition'] as List<dynamic>?)
          ?.map((e) => Acquisition.fromJson(e))
          .toList(),
      platformOverview: (json['platformoverview'] as List<dynamic>?)
          ?.map((e) => PlatformOverview.fromJson(e))
          .toList(),
      newVsReturningOverview: (json['newvsreturningoverview'] as List<dynamic>?)
          ?.map((e) => NewVsReturningOverview.fromJson(e))
          .toList(),
      gaStartFrom: json['gastartfrom'],
    );
  }
}

class PageOverview {
  final String? key;
  final String? value;
  final String? label;

  PageOverview({this.key, this.value, this.label});

  factory PageOverview.fromJson(Map<String, dynamic> json) {
    return PageOverview(
      key: json['key'],
      value: json['value'],
      label: json['label'],
    );
  }
}

class Acquisition {
  final String? dimension;
  final String? metric;
  final String? label;

  Acquisition({this.dimension, this.metric, this.label});

  factory Acquisition.fromJson(Map<String, dynamic> json) {
    return Acquisition(
      dimension: json['dimension'],
      metric: json['metric'],
      label: json['label'],
    );
  }
}

class PlatformOverview {
  final String? dimension;
  final String? metric;
  final String? label;

  PlatformOverview({this.dimension, this.metric, this.label});

  factory PlatformOverview.fromJson(Map<String, dynamic> json) {
    return PlatformOverview(
      dimension: json['dimension'],
      metric: json['metric'],
      label: json['label'],
    );
  }
}

class NewVsReturningOverview {
  final String? newUsers;
  final String? returning;
  final String? date;

  NewVsReturningOverview({this.newUsers, this.returning, this.date});

  factory NewVsReturningOverview.fromJson(Map<String, dynamic> json) {
    return NewVsReturningOverview(
      newUsers: json['new'],
      returning: json['returning'],
      date: json['date'],
    );
  }
}
