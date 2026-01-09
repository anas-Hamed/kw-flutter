class LocalNotification {
  String id;
  String? type;
  String? readAt;
  String? createdAt;
  NotificationData? data;
  LocalNotification({
    required this.id,
    required this.type,
    required this.readAt,
    required this.createdAt,
    this.data,
  });

  static int unReadCount = 0;
  LocalNotification.fromJson(Map json) : this.id = json['id'],this.type = json['type'],this.readAt = json['read_at'],this.createdAt = json['created_at'],this.data = json['data'] != null ? NotificationData.fromJson(json['data']) : null;


}

class NotificationData{
  String title,body,type;

  int? id;

  NotificationData.fromJson(Map json) : this.title = json['title'],this.body = json['body'],this.type = json['type'],this.id = json['id'];
}