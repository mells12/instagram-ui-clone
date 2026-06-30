import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../data/mock_data.dart';
import '../models/post.dart';

class NewPostScreen extends StatefulWidget {
  const NewPostScreen({super.key});

  @override
  State<NewPostScreen> createState() => _NewPostScreenState();
}

class _NewPostScreenState extends State<NewPostScreen> {
  final _captionController = TextEditingController();
  int _selectedImage = 0;

  // Curated placeholder gallery to simulate picking from a photo library.
  final List<String> _gallery = List.generate(
    9,
    (i) => 'https://picsum.photos/seed/gallery$i/600/600',
  );

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  void _share() {
    final feed = context.read<FeedProvider>();
    feed.addPost(
      Post(
        id: 'p_new_${DateTime.now().microsecondsSinceEpoch}',
        userId: MockData.currentUserId,
        username: MockData.currentUser.username,
        userAvatarUrl: MockData.currentUser.avatarUrl,
        imageUrls: [_gallery[_selectedImage]],
        caption: _captionController.text.trim(),
        createdAt: DateTime.now(),
        likeCount: 0,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('New post'),
        actions: [
          TextButton(
            onPressed: _share,
            child: const Text('Share', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
      body: ListView(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Image.network(_gallery[_selectedImage], fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _captionController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Write a caption...',
                border: InputBorder.none,
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: Text('Select a photo', style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                )),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(2),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
            itemCount: _gallery.length,
            itemBuilder: (context, index) {
              final selected = index == _selectedImage;
              return GestureDetector(
                onTap: () => setState(() => _selectedImage = index),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(_gallery[index], fit: BoxFit.cover),
                    if (selected)
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF0095F6), width: 3),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
