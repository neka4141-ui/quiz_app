# Quiz App

A cross-platform real-time interactive quiz application built with Flutter and Firebase. Features synchronized gameplay, animated UI with glassmorphism effects, and a comprehensive web admin panel for quiz management.

## 🌟 Features

- **Real-time Quiz Rooms**: Create and join rooms with synchronized gameplay
- **Live Player Tracking**: See players join and compete in real-time
- **Web Admin Panel**: Manage quizzes with a beautiful Flutter Web interface
- **Animated UI**: Glassmorphism effects, gradient backgrounds, and smooth transitions
- **Synchronized Timer**: All players see the same countdown using Firebase server timestamps
- **Score Tracking**: Automatic scoring with Firestore real-time updates
- **Confetti Celebrations**: Exciting animations on game completion

## 🎨 Design System

### Color Palette

- **Primary Dark**: `#0F0F1A` (Deep space background)
- **Vibrant Purple**: `#6C63FF` (Main accent)
- **Vibrant Cyan**: `#00D2FF` (Highlights)
- **Card Surface**: `#1A1A2E` (Semi-transparent cards)
- **Card Border**: `rgba(108,99,255,0.15)` (Glass border)
- **Success**: `#00E676` (Correct answers)
- **Error**: `#FF5252` (Wrong answers)
- **Warning**: `#FFAB40` (Alerts)

### Typography

- **Font**: Google Fonts Poppins (geometric sans-serif)
- **Headings**: Bold (`w700`) for impact
- **Body**: Regular (`w400`) for readability

### Visual Language

- **Glassmorphism**: Cards feature backdrop-filter blur with semi-transparent backgrounds
- **Rounded Corners**: 16-24px for a modern, friendly feel
- **Animated Gradients**: Slowly shifting background gradients
- **Glowing Borders**: Buttons and cards feature subtle glow effects
- **Smooth Transitions**: All screen transitions use fade+scale animations (200ms)

## 🚀 Tech Stack

- **Flutter** - Cross-platform framework (iOS, Android, Web)
- **Firebase** - Firestore (quiz data) + Realtime Database (room sync)
- **State Management** - Provider
- **Design** - Material 3 with custom theme

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^2.24.0
  cloud_firestore: ^4.15.0
  firebase_database: ^10.0.4
  provider: ^6.0.5
  google_fonts: ^6.2.1
  confetti: ^0.7.0
  lottie: ^3.1.0
  uuid: ^4.4.0
```

## 🔧 Setup Instructions

### Prerequisites

1. **Flutter SDK** (latest stable)
   - Install from https://docs.flutter.dev/get-started/install
   - Run `flutter doctor` to verify setup

2. **Firebase Project**
   - Create at https://console.firebase.google.com/
   - Enable Firestore and Realtime Database

3. **Node.js** (optional, for admin panel deployment)

### Firebase Configuration

#### 1. Android Setup

1. In Firebase Console, add an Android app
2. Package name: `com.example.quiz_app`
3. Download `google-services.json`
4. Place in `android/app/` directory

#### 2. iOS Setup

1. In Firebase Console, add an iOS app
2. Bundle ID: `com.example.quizApp`
3. Download `GoogleService-Info.plist`
4. Place in `ios/Runner/` directory

#### 3. Web Setup

1. In Firebase Console, add a Web app
2. Copy the Firebase config object
3. Update `web/index.html` with your config

#### 4. Database Rules

Enable test mode for development:

**Firestore Rules:**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

**Realtime Database Rules:**
```json
{
  "rules": {
    ".read": true,
    ".write": true
  }
}
```

### Running the App

```bash
# Clone and navigate
cd quiz_app

# Install dependencies
flutter pub get

# Run on Web
flutter run -d chrome

# Run on Android
flutter run -d android

# Run on iOS
flutter run -d ios

# Run Admin Panel (Web)
flutter run -d chrome --dart-define=APP_TYPE=admin
```

## 🏗️ Project Structure

```
quiz_app/
├── lib/
│   ├── main.dart              # Player app entry point
│   ├── main_admin.dart        # Admin app entry point
│   ├── theme/
│   │   └── theme.dart         # Design system & theme
│   ├── models/
│   │   ├── quiz.dart          # Quiz model
│   │   ├── question.dart      # Question model
│   │   └── room.dart          # Room & Player models
│   ├── services/
│   │   ├── firestore_service.dart  # Quiz CRUD
│   │   └── room_service.dart       # Real-time room sync
│   ├── widgets/
│   │   ├── glow_button.dart       # Gradient pulse button
│   │   ├── neon_card.dart         # Glassmorphism card
│   │   ├── countdown_timer.dart   # Circular timer
│   │   ├── player_avatar.dart     # Avatar with status
│   │   ├── slide_indicator.dart   # Progress dots
│   │   └── shimmer_loading.dart   # Loading placeholders
│   └── screens/
│       ├── home_screen.dart           # Landing page
│       ├── host_lobby_screen.dart     # Host controls
│       ├── player_join_screen.dart    # Join room form
│       ├── player_lobby_screen.dart   # Waiting room
│       ├── question_screen.dart       # Quiz gameplay
│       ├── answer_reveal_screen.dart  # Result display
│       ├── scoreboard_screen.dart     # Rankings
│       ├── final_results_screen.dart  # Confetti celebration
│       ├── admin_dashboard.dart       # Quiz management
│       ├── admin_login.dart           # Admin auth
│       └── quiz_editor_screen.dart    # Create/edit quizzes
├── android/                 # Android config
├── ios/                     # iOS config
├── web/                     # Web config
├── assets/
│   ├── animations/          # Lottie animations
│   └── icons/               # App icons
└── pubspec.yaml             # Dependencies
```

## 🎮 Player Flow

1. **Home Screen**: Create or join a room
2. **Join Screen**: Enter room code and nickname
3. **Lobby Screen**: Wait for host to start
4. **Question Screen**: Answer before time runs out
5. **Answer Reveal**: See correct answer and score
6. **Scoreboard**: View rankings after each round
7. **Final Results**: Confetti celebration with podium

## 🛠️ Admin Panel

### Features

- **Dashboard**: View all quizzes in a grid
- **Create Quiz**: Add questions with multiple choice options
- **Edit Quiz**: Update existing quizzes
- **Delete Quiz**: Remove quizzes with confirmation

### Access

1. Navigate to admin login
2. Enter any non-empty password (demo mode)
3. Manage quizzes with full CRUD operations

## ⚡ Real-time Synchronization

### Room State (Realtime Database)

- **Players**: Array of player IDs
- **Status**: `waiting` | `playing` | `finished`
- **Current Question**: Index in quiz
- **Timestamps**: Server-side time for sync

### Timer Synchronization

All clients calculate remaining time using:

```dart
remaining = (timeLimit * 1000) - (now - serverTimestamp)
```

This ensures all players see the same countdown regardless of network latency.

## 🎨 Design Rationale

### Dark Theme with Vibrant Accents

The deep navy/purple background creates a premium, focused atmosphere while the cyan/purple accents provide visual energy. This combination is:

- **Eye-catching** without being harsh
- **Professional** yet modern
- **Accessible** with high contrast ratios

### Glassmorphism

Semi-transparent cards with backdrop blur:

- Create depth and layering
- Maintain context of background
- Feel modern and premium
- Work across all screen sizes

### Animations

Every interaction has feedback:

- **Button Press**: Scale and glow pulse
- **Screen Transition**: Fade + scale
- **Wrong Answer**: Shake effect
- **Correct Answer**: Green highlight
- **Game End**: Confetti burst

These micro-interactions make the app feel alive and responsive.

## 🔒 Security Considerations

For production deployment:

1. **Update Firebase Rules**: Restrict read/write access
2. **Add Authentication**: Require sign-in for admin
3. **Validate Input**: Sanitize quiz content
4. **Rate Limiting**: Prevent spam submissions
5. **HTTPS Only**: Enforce secure connections

## 📱 Responsive Design

The app works seamlessly across:

- **Mobile**: 375px - 428px width
- **Tablet**: 768px - 1024px width
- **Desktop**: 1024px+ width
- **Web**: Responsive grid layouts

## 🚨 Known Limitations

- Demo mode uses simple password for admin
- No persistent user accounts
- Basic scoring system (10 points per correct answer)
- Limited question types (multiple choice, true/false)

## 🎯 Future Enhancements

- User authentication system
- Leaderboards and statistics
- Custom themes and branding
- Question categories and difficulty levels
- Power-ups and special abilities
- Multi-language support
- Offline mode for quiz review

## 🤝 Contributing

Contributions are welcome! Please follow the existing code style and design system.

## 📄 License

MIT License - feel free to use this project for learning or as a starting point for your own applications.

---

**Built with Flutter & Firebase** 🎉
