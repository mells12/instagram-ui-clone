import 'package:flutter/material.dart';
import '../models/story.dart';
import 'story_avatar.dart';

class StoriesTray extends StatelessWidget {
  final List<Story> stories;
  final void Function(Story story) onStoryTap;

  const StoriesTray({
    super.key,
    required this.stories,
    required this.onStoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          final isMine = index == 0;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    StoryAvatar(
                      imageUrl: story.avatarUrl,
                      hasUnseenStory: !isMine && !story.isViewed,
                      onTap: () => onStoryTap(story),
                    ),
                    if (isMine)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).scaffoldBackgroundColor,
                          ),
                          child: const CircleAvatar(
                            radius: 9,
                            backgroundColor: Color(0xFF0095F6),
                            child: Icon(Icons.add, size: 13, color: Colors.white),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 64,
                  child: Text(
                    isMine ? 'Your story' : story.username,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
