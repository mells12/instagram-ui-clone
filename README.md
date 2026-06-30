# 📸 Instagram UI Clone — Flutter

A fully-featured Instagram-inspired mobile app UI built with Flutter. Originally started during a Flutter App Development internship at ICT Academy of Kerala, then rebuilt and expanded into a complete, polished app for portfolio purposes.

> Built with mock/local data so it runs instantly with zero backend setup — every interaction (likes, comments, DMs, posting) works against in-memory state managed with Provider.

## ✨ Features

- **Authentication flow** — animated splash screen → login screen
- **Home feed** — scrollable post feed with stories tray at the top
- **Stories** — tap to open a full-screen story viewer with progress bars, tap-to-advance/rewind, and auto-play
- **Posts** — multi-image carousel posts, double-tap to like with heart animation, like/comment/save actions
- **Comments** — dedicated comments screen with add-comment support
- **Explore/Search** — discovery grid + live user search
- **Direct messages** — chat thread list and a working 1:1 chat screen with simulated auto-replies
- **Create post** — pick an image and caption, post it straight to your feed
- **Profile** — stats, bio, post grid, tabs (posts/reels/tagged), edit profile screen
- **Settings** — light/dark mode toggle (persisted with SharedPreferences), logout flow
- **Light & dark themes** — full Material 3 theming across the entire app

## 🛠️ Tech Stack

| Layer | Choice |
|---|---|
| Framework | Flutter (Dart) |
| State management | Provider |
| Fonts | Google Fonts |
| Images | cached_network_image |
| Relative timestamps | timeago |
| Persistence | shared_preferences |

## 📂 Project Structure

```
lib/
├── data/          # Mock data source
├── models/        # User, Post, Story, Chat data models
├── providers/      # ChangeNotifier-based state (theme, feed, chat)
├── screens/        # All app screens
├── theme/          # Centralized light/dark theme
└── widgets/        # Reusable UI components
```

## 🚀 Getting Started

```bash
flutter pub get
flutter run
```

## 📱 Screens

Splash · Login · Home Feed · Stories Viewer · Comments · Explore/Search · Direct Messages · Chat · New Post · Profile · Edit Profile · Settings

## 📝 Notes

This project uses mock/local data rather than a live backend, by design — it keeps the app self-contained, fast, and reliable for demos. The architecture (provider-based state management) is structured so a real backend like Firebase could be swapped in without restructuring the UI layer.

## 🎓 Background

Originally built as part of the Monsoon Internship Program (Flutter App Development) at ICT Academy of Kerala, in collaboration with the Department of Computer Applications, St. Berchmans College, Changanassery.
