class Comment {
  final String id;
  final String username;
  final String text;
  final DateTime createdAt;

  Comment({
    required this.id,
    required this.username,
    required this.text,
    required this.createdAt,
  });
}

class Post {
  final String id;
  final String userId;
  final String username;
  final String userAvatarUrl;
  final List<String> imageUrls;
  final String caption;
  final String location;
  final DateTime createdAt;
  int likeCount;
  bool isLiked;
  bool isSaved;
  final List<Comment> comments;

  Post({
    required this.id,
    required this.userId,
    required this.username,
    required this.userAvatarUrl,
    required this.imageUrls,
    required this.caption,
    this.location = '',
    required this.createdAt,
    this.likeCount = 0,
    this.isLiked = false,
    this.isSaved = false,
    List<Comment>? comments,
  }) : comments = comments ?? [];
}
