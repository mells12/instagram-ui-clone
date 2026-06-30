import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../providers/chat_provider.dart';
import '../data/mock_data.dart';
import '../widgets/story_avatar.dart';
import 'chat_screen.dart';

class DmListScreen extends StatelessWidget {
  const DmListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = context.watch<ChatProvider>().chats;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          MockData.currentUser.username,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.edit_square), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          final last = chat.lastMessage;
          return ListTile(
            leading: Stack(
              children: [
                StoryAvatar(imageUrl: chat.avatarUrl, size: 52, showRing: false),
                if (chat.isOnline)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 13,
                      height: 13,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.green,
                        border: Border.all(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            title: Text(chat.username, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(
              last == null
                  ? 'Say hello 👋'
                  : '${last.isMe ? "You: " : ""}${last.text}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: last == null
                ? null
                : Text(
                    timeago.format(last.sentAt, locale: 'en_short'),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => ChatScreen(chatId: chat.id)),
            ),
          );
        },
      ),
    );
  }
}
