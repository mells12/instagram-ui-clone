import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../theme/app_theme.dart';
import '../models/story.dart';
import '../widgets/stories_tray.dart';
import '../widgets/post_card.dart';
import 'comments_screen.dart';
import 'story_view_screen.dart';
import 'dm_list_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openStory(BuildContext context, Story story, List<Story> all) {
    context.read<FeedProvider>().markStoryViewed(story.id);
    if (story.storyImageUrls.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => StoryViewScreen(
          stories: all.where((s) => s.storyImageUrls.isNotEmpty).toList(),
          initialIndex: all.where((s) => s.storyImageUrls.isNotEmpty).toList().indexOf(story),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final feed = context.watch<FeedProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Instagram', style: AppTheme.logoStyle(context).copyWith(fontSize: 24)),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.send_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const DmListScreen()),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => Future.delayed(const Duration(milliseconds: 700)),
        child: ListView.builder(
          itemCount: feed.posts.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return Column(
                children: [
                  StoriesTray(
                    stories: feed.stories,
                    onStoryTap: (story) => _openStory(context, story, feed.stories),
                  ),
                  Divider(height: 1, color: Theme.of(context).dividerColor),
                ],
              );
            }
            final post = feed.posts[index - 1];
            return Column(
              children: [
                PostCard(
                  post: post,
                  onLikeToggle: () => feed.toggleLike(post.id),
                  onSaveToggle: () => feed.toggleSave(post.id),
                  onAvatarTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ProfileScreen(userId: post.userId),
                    ),
                  ),
                  onCommentTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => CommentsScreen(postId: post.id),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
