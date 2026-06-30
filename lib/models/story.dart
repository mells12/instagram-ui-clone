class Story {
  final String id;
  final String userId;
  final String username;
  final String avatarUrl;
  final List<String> storyImageUrls;
  bool isViewed;

  Story({
    required this.id,
    required this.userId,
    required this.username,
    required this.avatarUrl,
    required this.storyImageUrls,
    this.isViewed = false,
  });
}
