import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/post.dart';
import 'story_avatar.dart';

class PostCard extends StatefulWidget {
  final Post post;
  final VoidCallback onLikeToggle;
  final VoidCallback onSaveToggle;
  final VoidCallback onCommentTap;
  final VoidCallback? onAvatarTap;

  const PostCard({
    super.key,
    required this.post,
    required this.onLikeToggle,
    required this.onSaveToggle,
    required this.onCommentTap,
    this.onAvatarTap,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentImage = 0;
  bool _showHeart = false;

  late final AnimationController _heartController;
  late final Animation<double> _heartScale;

  @override
  void initState() {
    super.initState();
    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _heartScale = CurvedAnimation(parent: _heartController, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _heartController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _handleDoubleTap() {
    if (!widget.post.isLiked) {
      widget.onLikeToggle();
    }
    setState(() => _showHeart = true);
    _heartController.forward(from: 0).then((_) {
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) setState(() => _showHeart = false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              StoryAvatar(
                imageUrl: post.userAvatarUrl,
                size: 36,
                showRing: false,
                onTap: widget.onAvatarTap,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.username, style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                    if (post.location.isNotEmpty)
                      Text(post.location, style: textTheme.bodySmall),
                  ],
                ),
              ),
              const Icon(Icons.more_vert, size: 20),
            ],
          ),
        ),

        // Image carousel
        GestureDetector(
          onDoubleTap: _handleDoubleTap,
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: post.imageUrls.length,
                  onPageChanged: (i) => setState(() => _currentImage = i),
                  itemBuilder: (context, index) {
                    return CachedNetworkImage(
                      imageUrl: post.imageUrls[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      placeholder: (context, url) => Container(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Theme.of(context).colorScheme.surface,
                        child: const Icon(Icons.broken_image_outlined),
                      ),
                    );
                  },
                ),
                if (post.imageUrls.length > 1)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.55),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${_currentImage + 1}/${post.imageUrls.length}',
                        style: const TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ),
                  ),
                if (post.imageUrls.length > 1)
                  Positioned(
                    bottom: 8,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        post.imageUrls.length,
                        (i) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _currentImage == i
                                ? Colors.white
                                : Colors.white.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                AnimatedScale(
                  scale: _showHeart ? 1 : 0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.elasticOut,
                  child: const Icon(Icons.favorite, color: Colors.white, size: 90),
                ),
              ],
            ),
          ),
        ),

        // Action row
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 12, 0),
          child: Row(
            children: [
              IconButton(
                icon: Icon(
                  post.isLiked ? Icons.favorite : Icons.favorite_border,
                  color: post.isLiked ? const Color(0xFFED4956) : null,
                ),
                onPressed: widget.onLikeToggle,
              ),
              IconButton(
                icon: const Icon(Icons.mode_comment_outlined),
                onPressed: widget.onCommentTap,
              ),
              IconButton(
                icon: const Icon(Icons.send_outlined),
                onPressed: () {},
              ),
              const Spacer(),
              IconButton(
                icon: Icon(post.isSaved ? Icons.bookmark : Icons.bookmark_border),
                onPressed: widget.onSaveToggle,
              ),
            ],
          ),
        ),

        // Likes, caption, comments
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${post.likeCount} likes',
                style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: textTheme.bodyMedium,
                  children: [
                    TextSpan(
                      text: '${post.username} ',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: post.caption),
                  ],
                ),
              ),
              if (post.comments.isNotEmpty) ...[
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: widget.onCommentTap,
                  child: Text(
                    'View all ${post.comments.length} comments',
                    style: textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).textTheme.bodySmall?.color,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 4),
              Text(
                timeago.format(post.createdAt),
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ],
    );
  }
}
