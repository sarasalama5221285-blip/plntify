# 🌿 Plantify — Smart Plant Care App

A complete Flutter mobile application inspired by the Plantify Figma design.

## 📱 Screens Included

| Screen | Description |
|---|---|
| `SplashScreen` | Animated logo intro with green gradient |
| `LoginScreen` | RTL login form with email/password |
| `RegisterScreen` | Registration with terms agreement |
| `OnboardingScreen` | 3-step onboarding: experience → interests → plant types |
| `HomeScreen` | Dashboard: care tools, scan CTA, light sensor, plant grid |
| `EncyclopediaScreen` | Searchable plant grid with categories |
| `PlantDetailScreen` | Full plant info with tabs: About / Advanced Care |
| `MyGardenScreen` | My plants + reminders + notes tabs |
| `ScanScreen` | Camera scan UI with animated frame |
| `ChatScreen` | AI chatbot with message bubbles + suggestions |
| `SettingsScreen` | Profile header + settings + logout |

## 🚀 Setup & Run

```bash
# 1. Make sure Flutter is installed
flutter --version

# 2. Get dependencies
flutter pub get

# 3. Run on device or emulator
flutter run
```

## 📦 Dependencies

```yaml
google_fonts: ^6.1.0   # Cairo + Playfair Display fonts
```

## 🎨 Design System

- **Primary**: `#2E7D32` (Deep Green)
- **Accent**: `#81C784` (Light Green)
- **Background**: `#F9FBF9`
- **Font**: Cairo (Arabic RTL), Playfair Display (logo)
- **Direction**: RTL (Right-to-Left) throughout

## 📁 Project Structure

```
lib/
├── main.dart              # App entry point
├── theme.dart             # Colors, ThemeData
├── models/
│   └── data.dart          # PlantModel, ReminderModel, DummyData
└── screens/
    ├── splash_screen.dart
    ├── login_screen.dart
    ├── register_screen.dart
    ├── onboarding_screen.dart
    ├── main_shell.dart         # Bottom nav shell
    ├── home_screen.dart
    ├── encyclopedia_screen.dart
    ├── plant_detail_screen.dart
    ├── my_garden_screen.dart
    ├── scan_screen.dart
    ├── chat_screen.dart
    └── settings_screen.dart
```

## ✨ Features

- 🌍 Full Arabic RTL support
- 🎨 Beautiful green gradient design matching Figma
- 📸 Plant scanner with animated frame
- 🤖 AI chatbot interface with typing indicator
- 🔔 Reminder system with toggle switches
- 🌱 Plant encyclopedia with search & filter
- 👤 User profile with stats
- ⚙️ Settings with dark mode toggle

---
Made with 💚 for plant lovers
