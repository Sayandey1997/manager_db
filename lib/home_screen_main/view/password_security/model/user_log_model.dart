class UserLogModel {
  String status;
  String msg;
  List<LogEntry> data;

  UserLogModel({required this.status, required this.msg, required this.data});

  factory UserLogModel.fromJson(Map<String, dynamic> json) {
    return UserLogModel(
      status: json['status'],
      msg: json['msg'],
      data: (json['data'] as List).map((logEntry) => LogEntry.fromJson(logEntry)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
      'data': data.map((logEntry) => logEntry.toJson()).toList(),
    };
  }
}

class LogEntry {
  String date;
  String event;

  LogEntry({required this.date, required this.event});

  factory LogEntry.fromJson(Map<String, dynamic> json) {
    return LogEntry(
      date: json['date'],
      event: json['event'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'event': event,
    };
  }
}
