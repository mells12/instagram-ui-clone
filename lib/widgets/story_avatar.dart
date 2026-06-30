import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

/// A circular avatar, optionally wrapped in Instagram's signature
/// gradient "story ring". Used for the stories tray, chat list,
/// and post headers.
class StoryAvatar extends StatelessWidget {
  final String imageUrl;
  final double size;
  final bool hasUnseenStory;
  final bool showRing;
  final VoidCallback? onTap;

  const StoryAvatar({
    super.key,
    required this.imageUrl,
    this.size = 56,
    this.hasUnseenStory = false,
    this.showRing = true,
    this.onTap,
  });

  static const _gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFEDA75),
      Color(0xFFFA7E1E),
      Color(0xFFD62976),
      Color(0xFF962FBF),
      Color(0xFF4F5BD5),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final ringWidth = showRing ? 2.5 : 0.0;
    final innerPadding = showRing ? 2.5 : 0.0;
    final avatar = ClipOval(
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: Theme.of(context).colorScheme.surface,
        ),
        errorWidget: (context, url, error) => Container(
          color: Theme.of(context).colorScheme.surface,
          child: const Icon(Icons.person),
        ),
      ),
    );

    if (!showRing) {
      return GestureDetector(onTap: onTap, child: avatar);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(ringWidth),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: hasUnseenStory ? _gradient : null,
          border: hasUnseenStory
              ? null
              : Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 1.5,
                ),
        ),
        child: Container(
          padding: EdgeInsets.all(innerPadding),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).scaffoldBackgroundColor,
          ),
          child: avatar,
        ),
      ),
    );
  }
}
