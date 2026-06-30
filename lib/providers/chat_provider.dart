import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/chat.dart';

class ChatProvider extends ChangeNotifier {
  final List<ChatThread> _chats = MockData.buildChats();

  List<ChatThread> get chats {
    final sorted = [..._chats];
    sorted.sort((a, b) {
      final aTime = a.lastMessage?.sentAt ?? DateTime(2000);
      final bTime = b.lastMessage?.sentAt ?? DateTime(2000);
      return bTime.compareTo(aTime);
    });
    return sorted;
  }

  ChatThread chatById(String id) => _chats.firstWhere((c) => c.id == id);

  void sendMessage(String chatId, String text) {
    if (text.trim().isEmpty) return;
    final chat = _chats.firstWhere((c) => c.id == chatId);
    chat.messages.add(
      Message(
        id: 'm${DateTime.now().microsecondsSinceEpoch}',
        senderId: MockData.currentUserId,
        text: text.trim(),
        sentAt: DateTime.now(),
        isMe: true,
      ),
    );
    notifyListeners();

    // Simulate a lightweight auto-reply so the chat feels alive in a demo.
    Future.delayed(const Duration(seconds: 1, milliseconds: 200), () {
      chat.messages.add(
        Message(
          id: 'm${DateTime.now().microsecondsSinceEpoch}r',
          senderId: chat.userId,
          text: _autoReply(),
          sentAt: DateTime.now(),
          isMe: false,
        ),
      );
      notifyListeners();
    });
  }

  int _replyIndex = 0;
  String _autoReply() {
    const replies = [
      'Haha true 😄',
      'No way, really?',
      'Sounds good!',
      'Let me check and get back to you',
      'That\'s awesome 🔥',
      'I agree!',
    ];
    final reply = replies[_replyIndex % replies.length];
    _replyIndex++;
    return reply;
  }
}
