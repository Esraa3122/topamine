import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test/features/student/chat/data/models/chats_model.dart';

void main() {
  test('messages round-trip with Firestore timestamps', () {
    final original = Message(
      message: 'Hello',
      uId: 'alice',
      uName: 'Alice',
      uEmail: '',
      date: 1234,
      isRead: true,
      readAt: 2345,
    );
    final encoded = original.toJson();
    expect(encoded['createdAt'], isA<Timestamp>());
    expect(Message.fromJson(encoded).toJson(), encoded);
  });

  test('reads older messages without sender details or a read receipt', () {
    final message = Message.fromJson({
      'message': 'Hi',
      'createdBy': 'alice',
      'createdAt': 1234,
      'emailUser': null,
    });
    expect(message.uEmail, isEmpty);
    expect(message.uName, 'No Name');
    expect(message.date, 1234);
    expect(message.isRead, isFalse);
    expect(message.readAt, isNull);
  });
}
