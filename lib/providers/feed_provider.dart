import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/post.dart';
import '../models/story.dart';

class FeedProvider extends ChangeNotifier {
  final List<Post> _posts = MockData.buildPosts();
  final List<Story> _stories = MockData.buildStories();

  List<Post> get posts => List.unmodifiable(_posts);
  List<Story> get stories => List.unmodifiable(_stories);

  void toggleLike(String postId) {
    final post = _posts.firstWhere((p) => p.id == postId);
    post.isLiked = !post.isLiked;
    post.likeCount += post.isLiked ? 1 : -1;
    notifyListeners();
  }

  void toggleSave(String postId) {
    final post = _posts.firstWhere((p) => p.id == postId);
    post.isSaved = !post.isSaved;
    notifyListeners();
  }

  void addComment(String postId, String username, String text) {
    final post = _posts.firstWhere((p) => p.id == postId);
    post.comments.add(
      Comment(
        id: 'c${DateTime.now().microsecondsSinceEpoch}',
        username: username,
        text: text,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void markStoryViewed(String storyId) {
    final story = _stories.firstWhere((s) => s.id == storyId);
    story.isViewed = true;
    notifyListeners();
  }

  void addPost(Post post) {
    _posts.insert(0, post);
    notifyListeners();
  }

  List<Post> postsByUser(String userId) =>
      _posts.where((p) => p.userId == userId).toList();

  List<Post> get savedPosts => _posts.where((p) => p.isSaved).toList();
}
