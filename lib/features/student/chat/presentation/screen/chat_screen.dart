import 'package:flutter/material.dart';
import 'package:test/core/common/widgets/text_app.dart';
import 'package:test/core/extensions/context_extension.dart';
import 'package:test/core/style/fonts/font_family_helper.dart';
import 'package:test/core/style/fonts/font_weight_helper.dart';
import 'package:test/features/auth/data/models/user_model.dart';
import 'package:test/features/student/chat/presentation/refactors/chat_body.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({required this.chatId, required this.otherUser, super.key});

  final String chatId;
  final UserModel otherUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.color.mainColor,
        elevation: 0,
        titleSpacing: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios, color: context.color.textColor),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(otherUser.userImage.toString()),
            ),
            const SizedBox(width: 12),
            TextApp(
              text: otherUser.userName,
              theme: TextStyle(
                fontSize: 18,
                fontWeight: FontWeightHelper.bold,
                fontFamily: FontFamilyHelper.cairoArabic,
                letterSpacing: 0.5,
                color: context.color.textColor,
              ),
            ),
          ],
        ),
      ),
      body: ChatBody(chatId: chatId, otherUserId: otherUser.userId),
    );
  }
}
