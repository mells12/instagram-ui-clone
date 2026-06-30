import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../widgets/post_card.dart';
import 'comments_screen.dart';

class PostDetailScreen extends StatelessWidget {
  final String postId;
  const PostDetailScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    final feed = context.watch<FeedProvider>();
    final post = feed.posts.firstWhere((p) => p.id == postId);

    return Scaffold(
      appBar: AppBar(title: const Text('Post')),
      body: ListView(
        children: [
          PostCard(
            post: post,
            onLikeToggle: () => feed.toggleLike(post.id),
            onSaveToggle: () => feed.toggleSave(post.id),
            onCommentTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => CommentsScreen(postId: post.id)),
            ),
          ),
        ],
      ),
    );
  }
}
