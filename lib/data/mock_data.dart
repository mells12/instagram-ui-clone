import '../models/user.dart';
import '../models/post.dart';
import '../models/story.dart';
import '../models/chat.dart';

/// Centralized mock data. In a production app this would be replaced
/// by a real backend (Firebase, REST API, etc.) behind the same
/// provider interfaces, so the rest of the app would not need to change.
class MockData {
  static const String currentUserId = 'u0';

  static final AppUser currentUser = AppUser(
    id: currentUserId,
    username: 'merlin.codes',
    fullName: 'Merlin P Martin',
    avatarUrl: 'https://i.pravatar.cc/300?img=47',
    bio: 'Flutter dev in progress 🚀\nData science enthusiast\nKerala, India',
    postsCount: 12,
    followersCount: 842,
    followingCount: 391,
    isVerified: false,
  );

  static final List<AppUser> users = [
    currentUser,
    AppUser(
      id: 'u1',
      username: 'aisha.travels',
      fullName: 'Aisha Rahman',
      avatarUrl: 'https://i.pravatar.cc/300?img=5',
      bio: 'Exploring one city at a time ✈️',
      postsCount: 156,
      followersCount: 23400,
      followingCount: 512,
      isVerified: true,
    ),
    AppUser(
      id: 'u2',
      username: 'kochi.eats',
      fullName: 'Kochi Food Diaries',
      avatarUrl: 'https://i.pravatar.cc/300?img=12',
      bio: 'Best eats in Kochi 🍛 DM for features',
      postsCount: 412,
      followersCount: 89100,
      followingCount: 220,
      isVerified: true,
    ),
    AppUser(
      id: 'u3',
      username: 'rohan.codes',
      fullName: 'Rohan Nair',
      avatarUrl: 'https://i.pravatar.cc/300?img=33',
      bio: 'Building things with Flutter & Python',
      postsCount: 34,
      followersCount: 1290,
      followingCount: 410,
      isVerified: false,
    ),
    AppUser(
      id: 'u4',
      username: 'layana.writes',
      fullName: 'Layana Sara Francis',
      avatarUrl: 'https://i.pravatar.cc/300?img=9',
      bio: 'History student | Delhi | Bookworm 📚',
      postsCount: 67,
      followersCount: 3050,
      followingCount: 680,
      isVerified: false,
    ),
    AppUser(
      id: 'u5',
      username: 'wildkerala',
      fullName: 'Wild Kerala',
      avatarUrl: 'https://i.pravatar.cc/300?img=15',
      bio: 'Wildlife & nature photography 📷',
      postsCount: 289,
      followersCount: 45200,
      followingCount: 88,
      isVerified: true,
    ),
    AppUser(
      id: 'u6',
      username: 'priya.designs',
      fullName: 'Priya Menon',
      avatarUrl: 'https://i.pravatar.cc/300?img=24',
      bio: 'UI/UX Designer ✨',
      postsCount: 98,
      followersCount: 8700,
      followingCount: 312,
      isVerified: false,
    ),
  ];

  static AppUser userById(String id) =>
      users.firstWhere((u) => u.id == id, orElse: () => currentUser);

  static List<Story> buildStories() {
    final others = users.where((u) => u.id != currentUserId).toList();
    return [
      Story(
        id: 's0',
        userId: currentUserId,
        username: 'Your story',
        avatarUrl: currentUser.avatarUrl,
        storyImageUrls: [],
        isViewed: true,
      ),
      for (int i = 0; i < others.length; i++)
        Story(
          id: 's${i + 1}',
          userId: others[i].id,
          username: others[i].username,
          avatarUrl: others[i].avatarUrl,
          storyImageUrls: [
            'https://picsum.photos/seed/story${i}a/800/1400',
            'https://picsum.photos/seed/story${i}b/800/1400',
          ],
          isViewed: i.isEven,
        ),
    ];
  }

  static List<Post> buildPosts() {
    final captions = [
      'Golden hour in the hills 🌄 nothing beats this view after a long week.',
      'Kerala monsoon hits different ☔ the backwaters are absolutely glowing right now.',
      'New project shipped! Built this over the weekend with Flutter 💙',
      'Sunday brunch sorted 🍳 recipe in bio if anyone wants it.',
      'Some days the code just doesn\'t compile and that\'s okay too 😅',
      'Throwback to the best trip of the year so far 📸',
      'Caught this little guy in the backyard this morning 🐿️',
      'Working from this view today, can\'t complain.',
      'Finally finished reading this one, highly recommend.',
      'Late night debugging sessions hit different with good music.',
      'Campus vibes today 🎓',
      'New cream restock is live, link in bio 🤍',
    ];
    final locations = [
      'Munnar, Kerala',
      'Alleppey Backwaters',
      '',
      'Changanassery, Kerala',
      '',
      'Kochi, Kerala',
      '',
      '',
      '',
      '',
      'St. Berchmans College',
      '',
    ];

    final posts = <Post>[];
    for (int i = 0; i < captions.length; i++) {
      final user = users[i % users.length];
      posts.add(
        Post(
          id: 'p$i',
          userId: user.id,
          username: user.username,
          userAvatarUrl: user.avatarUrl,
          imageUrls: [
            'https://picsum.photos/seed/post$i/1080/1080',
            if (i % 4 == 0) 'https://picsum.photos/seed/post${i}b/1080/1080',
            if (i % 4 == 0) 'https://picsum.photos/seed/post${i}c/1080/1080',
          ],
          caption: captions[i],
          location: locations[i],
          createdAt: DateTime.now().subtract(Duration(hours: i * 7 + 2)),
          likeCount: (i * 137 + 42) % 5000,
          isLiked: i % 3 == 0,
          isSaved: i % 5 == 0,
          comments: [
            Comment(
              id: 'c${i}1',
              username: users[(i + 1) % users.length].username,
              text: 'This is amazing! 🔥',
              createdAt: DateTime.now().subtract(Duration(hours: i + 1)),
            ),
            Comment(
              id: 'c${i}2',
              username: users[(i + 2) % users.length].username,
              text: 'Love this 😍',
              createdAt: DateTime.now().subtract(Duration(minutes: i * 20 + 5)),
            ),
          ],
        ),
      );
    }
    return posts;
  }

  static List<ChatThread> buildChats() {
    final others = users.where((u) => u.id != currentUserId).toList();
    final scripts = [
      ['Hey! Loved your last post 😍', 'Thank you so much!! 🥹', 'When are you posting next?'],
      ['Are we still on for tomorrow?', 'Yes! 10am works for me', 'Perfect, see you then'],
      ['Can you send me that recipe', 'Sending it now', 'Got it, thank you!'],
      ['Nice shots from the trip 📸', 'Thanks, that place was unreal', 'Adding it to my list'],
      ['Hi, are you open to collabs?', 'Sure, tell me more', 'Sent you an email!'],
      ['Happy birthday! 🎉', 'Thank you so much 🥳', 'Have an amazing day!'],
    ];
    final chats = <ChatThread>[];
    for (int i = 0; i < others.length; i++) {
      final script = scripts[i % scripts.length];
      final messages = <Message>[];
      for (int j = 0; j < script.length; j++) {
        messages.add(
          Message(
            id: 'm${i}_$j',
            senderId: j.isOdd ? currentUserId : others[i].id,
            text: script[j],
            sentAt: DateTime.now().subtract(Duration(minutes: (script.length - j) * 14)),
            isMe: j.isOdd,
          ),
        );
      }
      chats.add(
        ChatThread(
          id: 'chat$i',
          userId: others[i].id,
          username: others[i].username,
          avatarUrl: others[i].avatarUrl,
          isOnline: i.isEven,
          messages: messages,
        ),
      );
    }
    return chats;
  }
}
