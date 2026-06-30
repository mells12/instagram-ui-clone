import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/post.dart';

class PostGrid extends StatelessWidget {
  final List<Post> posts;
  final void Function(Post post) onPostTap;

  const PostGrid({super.key, required this.posts, required this.onPostTap});

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            Icon(Icons.camera_alt_outlined, size: 48, color: Theme.of(context).dividerColor),
            const SizedBox(height: 12),
            Text('No posts yet', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(1),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return GestureDetector(
          onTap: () => onPostTap(post),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: post.imageUrls.first,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Theme.of(context).colorScheme.surface,
                ),
              ),
              if (post.imageUrls.length > 1)
                const Positioned(
                  top: 6,
                  right: 6,
                  child: Icon(Icons.collections, color: Colors.white, size: 16, shadows: [
                    Shadow(color: Colors.black54, blurRadius: 4),
                  ]),
                ),
            ],
          ),
        );
      },
    );
  }
}
