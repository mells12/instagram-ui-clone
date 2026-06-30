import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../data/mock_data.dart';
import '../widgets/story_avatar.dart';
import '../widgets/profile_tabs.dart';
import '../widgets/post_grid.dart';
import 'post_detail_screen.dart';
import 'edit_profile_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String? userId;
  const ProfileScreen({super.key, this.userId});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _tabIndex = 0;
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    final feed = context.watch<FeedProvider>();
    final isMe = widget.userId == null || widget.userId == MockData.currentUserId;
    final user = isMe ? MockData.currentUser : MockData.userById(widget.userId!);
    final posts = feed.postsByUser(user.id);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(user.username, style: const TextStyle(fontWeight: FontWeight.w600)),
            if (user.isVerified) ...[
              const SizedBox(width: 4),
              const Icon(Icons.verified, size: 16, color: Color(0xFF0095F6)),
            ],
          ],
        ),
        actions: isMe
            ? [
                IconButton(icon: const Icon(Icons.add_box_outlined), onPressed: () {}),
                IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  ),
                ),
              ]
            : [
                IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
              ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                StoryAvatar(imageUrl: user.avatarUrl, size: 86, showRing: false),
                const SizedBox(width: 20),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatColumn(count: user.postsCount, label: 'Posts'),
                      _StatColumn(count: user.followersCount, label: 'Followers'),
                      _StatColumn(count: user.followingCount, label: 'Following'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                if (user.bio.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(user.bio),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: isMe
                ? Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const EditProfileScreen()),
                          ),
                          child: const Text('Edit profile'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          child: const Text('Share profile'),
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => setState(() => _isFollowing = !_isFollowing),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isFollowing
                                ? Theme.of(context).colorScheme.surface
                                : const Color(0xFF0095F6),
                            foregroundColor: _isFollowing
                                ? Theme.of(context).textTheme.bodyLarge?.color
                                : Colors.white,
                            elevation: 0,
                            side: _isFollowing
                                ? BorderSide(color: Theme.of(context).dividerColor)
                                : null,
                          ),
                          child: Text(_isFollowing ? 'Following' : 'Follow'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          child: const Text('Message'),
                        ),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 16),
          ProfileTabs(selectedIndex: _tabIndex, onChanged: (i) => setState(() => _tabIndex = i)),
          const Divider(height: 1),
          if (_tabIndex == 0)
            PostGrid(
              posts: posts,
              onPostTap: (post) => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => PostDetailScreen(postId: post.id)),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 60),
              child: Center(
                child: Text(
                  _tabIndex == 1 ? 'No reels yet' : 'Not tagged in any posts',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final int count;
  final String label;
  const _StatColumn({required this.count, required this.label});

  String _format(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(_format(count), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        const SizedBox(height: 2),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
