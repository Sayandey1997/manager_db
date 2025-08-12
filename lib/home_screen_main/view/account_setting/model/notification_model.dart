class NotificationModel {
  final int notificationId;
  final int loginUserId;
  final String title;
  final String message;
  final String type;
  final bool isRead;
  final String? readAt;

  NotificationModel({
    required this.notificationId,
    required this.loginUserId,
    required this.title,
    required this.message,
    required this.type,
    required this.isRead,
    this.readAt,
  });

  // Factory method to create a Notification object from JSON
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      notificationId: json['notification_Id'],
      loginUserId: json['login_user_Id'],
      title: json['title'],
      message: json['message'],
      type: json['type'],
      isRead: json['is_read'] == 1, // Converting to boolean
      readAt: json['read_at'],
    );
  }

  // Method to convert a Notification object to JSON
  Map<String, dynamic> toJson() {
    return {
      'notification_Id': notificationId,
      'login_user_Id': loginUserId,
      'title': title,
      'message': message,
      'type': type,
      'is_read': isRead ? 1 : 0, // Storing as integer (0 or 1)
      'read_at': readAt,
    };
  }
}

class NotificationResponse {
  final String status;
  final String msg;
  final List<NotificationModel> data;

  NotificationResponse({
    required this.status,
    required this.msg,
    required this.data,
  });

  // Factory method to create a NotificationResponse object from JSON
  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<NotificationModel> notificationsList = list.map((i) => NotificationModel.fromJson(i)).toList();

    return NotificationResponse(
      status: json['status'],
      msg: json['msg'],
      data: notificationsList,
    );
  }

  // Method to convert a NotificationResponse object to JSON
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}
