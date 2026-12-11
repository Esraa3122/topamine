import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  Message({
    required this.message,
    required this.uId,
    required this.uName,
    required this.uEmail,
    required this.date,
    this.isRead = false,
    this.readAt,
  });

  factory Message.fromJson(Map<String, dynamic> jsonData) {
    return Message(
      message: jsonData['message'] as String,
      uId: jsonData['createdBy'] as String,
      uName: jsonData['name'] as String? ?? 'No Name',
      uEmail: jsonData['emailUser'] as String? ?? '',
      date: _milliseconds(jsonData['createdAt']),
      isRead: jsonData['isRead'] as bool? ?? false,
      readAt: jsonData['readAt'] == null
          ? null
          : _milliseconds(jsonData['readAt']),
    );
  }

  static int _milliseconds(Object? value) {
    if (value is Timestamp) return value.millisecondsSinceEpoch;
    if (value is int) return value;
    throw const FormatException('Invalid chat timestamp');
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'createdBy': uId,
      'name': uName,
      'emailUser': uEmail,
      'createdAt': Timestamp.fromMillisecondsSinceEpoch(date),
      'isRead': isRead,
      'readAt': readAt,
    };
  }

  final String message;
  final String uId;
  final String uName;
  final String uEmail;
  final int date;
  final bool isRead;
  final int? readAt;
}
