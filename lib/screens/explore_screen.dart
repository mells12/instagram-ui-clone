import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/feed_provider.dart';
import '../data/mock_data.dart';
import '../widgets/story_avatar.dart';
import 'post_detail_screen.dart';
import 'profile_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final feed = context.watch<FeedProvider>();
    final matchingUsers = MockData.users
        .where((u) =>
            _query.isNotEmpty &&
            (u.username.toLowerCase().contains(_query.toLowerCase()) ||
                u.fullName.toLowerCase().contains(_query.toLowerCase())))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Row(
            children: [
              Icon(Icons.search, size: 20, color: Theme.of(context).textTheme.bodySmall?.color),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(
                    hintText: 'Search',
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: _query.isEmpty
          ? GridView.builder(
              padding: const EdgeInsets.all(1),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemCount: feed.posts.length,
              itemBuilder: (context, index) {
                final post = feed.posts[index];
                final isFeatured = index % 7 == 0;
                return GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => PostDetailScreen(postId: post.id)),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: post.imageUrls.first,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                );
              },
            )
          : ListView.builder(
              itemCount: matchingUsers.length,
              itemBuilder: (context, index) {
                final user = matchingUsers[index];
                return ListTile(
                  leading: StoryAvatar(imageUrl: user.avatarUrl, size: 44, showRing: false),
                  title: Text(user.username, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(user.fullName),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => ProfileScreen(userId: user.id)),
                  ),
                );
              },
            ),
    );
  }
}
