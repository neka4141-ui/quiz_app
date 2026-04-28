# Quiz App

A cross-platform real-time interactive quiz application built with Flutter and Firebase.

## Tech Stack

- **Flutter** - iOS, Android, Web
- **Firebase** - Firestore + Realtime Database
- **State Management** - Provider
- **Design** - Material 3 with custom vibrant theme

## Features

- Real-time quiz rooms with synchronized gameplay
- Web admin panel for quiz management
- Animated UI with glassmorphism effects
- Live player tracking and scoreboards
- Confetti celebrations on game completion

## Setup

### Prerequisites

- Flutter SDK (latest stable)
- Firebase project
- Node.js (for admin panel)

### Firebase Configuration

1. Create a Firebase project at https://console.firebase.google.com/
2. Add Android, iOS, and Web apps to your project
3. Download configuration files:
   - Android: `google-services.json` → place in `android/app/`
   - iOS: `GoogleService-Info.plist` → place in `ios/Runner/`
   - Web: Copy config object for web initialization

4. Enable Firebase services:
   - Firestore Database (in test mode for development)
   - Realtime Database (in test mode for development)

### Running the App

```bash
# Clone and install dependencies
cd quiz_app
flutter pub get

# Run player app
flutter run -d chrome  # for web
flutter run -d android # for Android
flutter run -d ios     # for iOS

# Run admin panel
flutter run -d chrome --dart-define=APP_TYPE=admin
```

## Project Structure

```
lib/
├── main.dart              # Player app entry point
├── main_admin.dart        # Admin app entry point
├── theme.dart             # Design system and theme
├── models/                # Data models
│   ├── quiz.dart
│   ├── question.dart
│   └── room.dart
├── services/              # Firebase services
│   ├── firestore_service.dart
│   └── room_service.dart
├── widgets/               # Reusable widgets
│   ├── glow_button.dart
│   ├── neon_card.dart
│   ├── countdown_timer.dart
│   ├── player_avatar.dart
│   └── slide_indicator.dart
└── screens/               # App screens
    ├── home.dart
    ├── host_lobby.dart
    ├── player_join.dart
    ├── player_lobby.dart
    ├── question.dart
    ├── answer_reveal.dart
    ├── scoreboard.dart
    └── final_results.dart
```

## Design Rationale

The app uses a dark theme with vibrant purple/cyan accents to create a premium, modern feel. Glassmorphism effects add depth while maintaining readability. Smooth animations and transitions provide a polished user experience across all platforms.