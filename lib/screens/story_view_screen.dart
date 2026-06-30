import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/story.dart';

class StoryViewScreen extends StatefulWidget {
  final List<Story> stories;
  final int initialIndex;

  const StoryViewScreen({super.key, required this.stories, required this.initialIndex});

  @override
  State<StoryViewScreen> createState() => _StoryViewScreenState();
}

class _StoryViewScreenState extends State<StoryViewScreen> with SingleTickerProviderStateMixin {
  late int _storyIndex;
  int _imageIndex = 0;
  late AnimationController _controller;
  late PageController _pageController;

  static const _duration = Duration(seconds: 4);

  @override
  void initState() {
    super.initState();
    _storyIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _storyIndex);
    _controller = AnimationController(vsync: this, duration: _duration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) _nextImage();
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Story get _currentStory => widget.stories[_storyIndex];

  void _nextImage() {
    final images = _currentStory.storyImageUrls;
    if (_imageIndex < images.length - 1) {
      setState(() => _imageIndex++);
      _controller.forward(from: 0);
    } else {
      _nextStory();
    }
  }

  void _prevImage() {
    if (_imageIndex > 0) {
      setState(() => _imageIndex--);
      _controller.forward(from: 0);
    } else {
      _prevStory();
    }
  }

  void _nextStory() {
    if (_storyIndex < widget.stories.length - 1) {
      setState(() {
        _storyIndex++;
        _imageIndex = 0;
      });
      _pageController.jumpToPage(_storyIndex);
      _controller.forward(from: 0);
    } else {
      Navigator.of(context).pop();
    }
  }

  void _prevStory() {
    if (_storyIndex > 0) {
      setState(() {
        _storyIndex--;
        _imageIndex = 0;
      });
      _pageController.jumpToPage(_storyIndex);
      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final images = _currentStory.storyImageUrls;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: GestureDetector(
          onTapUp: (details) {
            final width = MediaQuery.of(context).size.width;
            if (details.localPosition.dx < width / 3) {
              _prevImage();
            } else {
              _nextImage();
            }
          },
          onLongPressStart: (_) => _controller.stop(),
          onLongPressEnd: (_) => _controller.forward(),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: images[_imageIndex],
                fit: BoxFit.cover,
                placeholder: (context, url) => const ColoredBox(color: Colors.black87),
              ),
              Positioned(
                top: 8,
                left: 8,
                right: 8,
                child: Row(
                  children: List.generate(
                    images.length,
                    (i) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            double value = 0;
                            if (i < _imageIndex) {
                              value = 1;
                            } else if (i == _imageIndex) {
                              value = _controller.value;
                            }
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: LinearProgressIndicator(
                                value: value,
                                minHeight: 2.5,
                                backgroundColor: Colors.white.withOpacity(0.3),
                                valueColor: const AlwaysStoppedAnimation(Colors.white),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 22,
                left: 12,
                right: 12,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: CachedNetworkImageProvider(_currentStory.avatarUrl),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _currentStory.username,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
