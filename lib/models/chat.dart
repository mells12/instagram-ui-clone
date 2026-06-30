class Message {
  final String id;
  final String senderId;
  final String text;
  final DateTime sentAt;
  final bool isMe;

  Message({
    required this.id,
    required this.senderId,
    required this.text,
    required this.sentAt,
    required this.isMe,
  });
}

class ChatThread {
  final String id;
  final String userId;
  final String username;
  final String avatarUrl;
  final bool isOnline;
  final List<Message> messages;

  ChatThread({
    required this.id,
    required this.userId,
    required this.username,
    required this.avatarUrl,
    this.isOnline = false,
    List<Message>? messages,
  }) : messages = messages ?? [];

  Message? get lastMessage => messages.isEmpty ? null : messages.last;
}
