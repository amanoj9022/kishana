# 🌾 Kishana - AI-Powered Agriculture Assistant

> **Smart farming starts here.** Kishana is a production-ready Flutter application that empowers Indian farmers with AI-powered crop disease detection, predictive forecasting, voice assistance, and a complete agri-marketplace.

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔬 **AI Crop Scanner** | Detect 30+ crop diseases using CNN + Vision Transformer models |
| 🌦️ **Smart Forecasting** | Predict disease outbreaks 3-10 days ahead using weather data |
| 🗣️ **AI Voice Assistant** | Ask farming questions in your language with Gemini AI |
| 🚨 **Hyperlocal Alerts** | Community-powered disease alerts with geo-mapping |
| 🛒 **Agri Marketplace** | Buy fertilizers, pesticides, seeds from trusted suppliers |
| 📊 **Smart Dashboard** | Track crop health, scan history, subsidies, and farm stats |
| 👤 **Profile Management** | Farm details, soil type, irrigation, and crop preferences |
| 🔔 **Smart Notifications** | Disease alerts, weather warnings, order updates |

## 🏗️ Architecture

```
lib/
├── main.dart                          # App entry point
├── config/                            # Firebase config
├── core/
│   ├── constants/app_constants.dart   # API keys, config
│   ├── extensions/context_extensions.dart
│   ├── theme/                         # Colors, themes, text styles
│   └── utils/app_utils.dart           # Helpers
├── data/
│   ├── local_repository.dart          # Hive storage
│   └── remote_repository.dart         # Firestore operations
├── features/
│   ├── auth/                          # Splash, Onboarding, Login, OTP
│   ├── home/                          # Home, Weather Detail, Notifications
│   ├── scanner/                       # AI Scanner, Scan History
│   ├── ai_detection/                  # Detection Results
│   ├── recommendation/                # Treatment Plans
│   ├── forecasting/                   # Disease Forecasting
│   ├── assistant/                     # AI Chatbot
│   ├── alerts/                        # Disease Alerts, Community Reports
│   ├── marketplace/                   # Products, Cart, Orders
│   └── dashboard/                     # Dashboard, Profile Edit
├── models/                            # Data models
├── routes/                            # GoRouter config (20 routes)
├── services/                          # AI, Weather, TFLite, Notifications
└── widgets/                           # Shared UI components
```

**Tech Stack:**
- Flutter 3.16+ / Dart 3.2+
- Riverpod (State Management)
- GoRouter (Navigation)
- Hive (Local Storage)
- Firebase (Backend)
- TFLite (On-device ML)
- Gemini API (AI Chat)

## 🚀 Quick Start

### Prerequisites
- Flutter SDK ≥ 3.16.0
- Dart SDK ≥ 3.2.0
- Android Studio / VS Code
- Firebase account

### Setup

```bash
# 1. Navigate to project
cd kishana

# 2. Generate platform files
flutter create .

# 3. Install dependencies
flutter pub get

# 4. Configure Firebase
flutterfire configure

# 5. Add assets
# - Place Poppins font files in assets/fonts/
# - Place .tflite model in assets/models/

# 6. Run the app
flutter run
```

### API Keys
Add your keys in `lib/core/constants/app_constants.dart`:
```dart
static const String geminiApiKey = 'YOUR_GEMINI_API_KEY';
static const String weatherApiKey = 'YOUR_OPENWEATHERMAP_KEY';
static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_KEY';
```

## 📱 Screens (20 Routes)

1. **Splash Screen** — Animated brand introduction
2. **Onboarding** — 4-page feature tour
3. **Login** — Phone/Email/Google sign-in
4. **OTP Verification** — 6-digit code input
5. **Home** — Dashboard with weather, scanner CTA, tips
6. **Weather Detail** — Hourly/7-day forecast + farm advisory
7. **Notifications** — Alerts, weather, orders, tips
8. **AI Scanner** — Camera-based crop analysis
9. **Scan History** — Past scan results
10. **Detection Results** — Disease details + severity
11. **Recommendation** — AI treatment plan
12. **Disease Forecast** — Predictive outbreak map
13. **AI Assistant** — Voice-enabled chatbot
14. **Disease Alerts** — Geo-mapped outbreak alerts
15. **Community Report** — Report disease sightings
16. **Marketplace** — Product browsing + search
17. **Product Detail** — Product info + reviews
18. **Cart** — Cart management + checkout
19. **Order Confirmation** — Success + tracking
20. **Profile Edit** — Farm & personal details
21. **Dashboard** — Farm stats, history, subsidies, settings

## 🎨 Design System

- **Primary Color:** `#2E7D32` (Agriculture Green)
- **Font:** Poppins (300-700 weights)
- **Border Radius:** 12-28px (rounded cards)
- **Animations:** Fade, slide, pulse, shimmer
- **Cards:** Glassmorphism with subtle shadows
- **Icons:** Material Design + emoji accents

## 📦 File Count

- **46 Dart files**
- **10 feature modules**
- **6 Riverpod providers**
- **4 service classes**
- **2 data repositories**
- **20+ routes**

## 📄 License

MIT License — Build freely!

---

Built with 💚 by the Kishana Team
