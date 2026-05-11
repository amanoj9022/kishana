# 🌾 Kishana — AI-Powered Agriculture Assistant

> Smart farming made simple. Detect crop diseases, get AI recommendations, forecast outbreaks, and access the agriculture marketplace — all in one app.

---

## 🚀 Features

| Feature | Description |
|---------|-------------|
| 🔬 **AI Crop Scanner** | CNN + Vision Transformer disease detection from camera/gallery |
| 🦠 **Disease Detection** | Identify crop diseases, pests, nutrient deficiency, water stress |
| 💊 **AI Recommendations** | Get exact fertilizer, pesticide, organic alternatives & dosage |
| 🌦️ **Disease Forecasting** | Predict outbreaks 3-10 days ahead using weather + AI analysis |
| 🗣️ **AI Voice Assistant** | Speech-to-text/text-to-speech farming chatbot |
| 🗺️ **Disease Heatmap** | Hyperlocal alerts with Google Maps integration |
| 🛒 **Marketplace** | Buy fertilizers, seeds, pesticides directly in-app |
| 📊 **Smart Dashboard** | Crop analytics, scan history, subsidy info |
| 🔐 **Auth System** | Phone OTP, Email, Google Sign-In via Firebase |
| 🌍 **Multi-language** | English, Hindi, Kannada, Telugu, Tamil + more |

---

## 🏗️ Architecture

```
Clean Architecture + Feature-First Modular Structure
├── Presentation (UI/Pages)
├── State Management (Riverpod)
├── Services (API/AI/Firebase)
├── Models (Data classes)
└── Config (Constants/Theme)
```

---

## 📁 Project Structure

```
lib/
├── main.dart
├── core/
│   ├── constants/app_constants.dart
│   └── theme/
│       ├── app_colors.dart
│       ├── app_text_styles.dart
│       └── app_theme.dart
├── config/
│   └── firebase_config.dart
├── models/
│   └── app_models.dart
├── routes/
│   └── app_router.dart
├── services/
│   ├── ai_service.dart
│   ├── tflite_service.dart
│   └── weather_service.dart
├── widgets/
│   ├── app_shell.dart
│   └── common_widgets.dart
└── features/
    ├── auth/pages/ (login_page, otp_page)
    ├── home/pages/ (home_page)
    ├── scanner/pages/ (scanner_page)
    ├── ai_detection/pages/ (detection_result_page)
    ├── recommendation/pages/ (recommendation_page)
    ├── forecasting/pages/ (forecast_page)
    ├── assistant/pages/ (assistant_page)
    ├── alerts/pages/ (alerts_page)
    ├── marketplace/pages/ (marketplace_page, product_detail_page, cart_page)
    └── dashboard/pages/ (dashboard_page)
```

---

## ⚙️ Setup Instructions

### Prerequisites

- Flutter SDK >= 3.16.0
- Dart SDK >= 3.2.0
- Android Studio / VS Code
- Firebase account
- Google Cloud account (for Maps API)

### 1. Install Flutter

```bash
# Windows
git clone https://github.com/flutter/flutter.git -b stable
# Add flutter/bin to PATH

flutter doctor
```

### 2. Clone & Setup

```bash
cd kishana
flutter pub get
```

### 3. Download Poppins Font

Download from [Google Fonts](https://fonts.google.com/specimen/Poppins) and place in `assets/fonts/`:
- Poppins-Light.ttf
- Poppins-Regular.ttf
- Poppins-Medium.ttf
- Poppins-SemiBold.ttf
- Poppins-Bold.ttf

### 4. Firebase Setup

```bash
# Install Firebase CLI
npm install -g firebase-tools
firebase login

# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure --project=YOUR_PROJECT_ID
```

Then in `main.dart`, uncomment:
```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

**Enable in Firebase Console:**
- Authentication → Phone, Email, Google
- Cloud Firestore → Create database
- Cloud Storage → Setup rules
- Cloud Messaging → Enable

### 5. API Keys

Update `lib/core/constants/app_constants.dart`:

```dart
static const String geminiApiKey = 'YOUR_GEMINI_API_KEY';
static const String weatherApiKey = 'YOUR_OPENWEATHERMAP_KEY';
static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_KEY';
```

**Get API keys from:**
- [Google AI Studio](https://aistudio.google.com/) — Gemini API
- [OpenWeatherMap](https://openweathermap.org/api) — Weather API
- [Google Cloud Console](https://console.cloud.google.com/) — Maps API

### 6. Google Maps Setup

**Android** — `android/app/src/main/AndroidManifest.xml`:
```xml
<meta-data
  android:name="com.google.android.geo.API_KEY"
  android:value="YOUR_GOOGLE_MAPS_KEY"/>
```

**iOS** — `ios/Runner/AppDelegate.swift`:
```swift
GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_KEY")
```

### 7. Run

```bash
flutter run
```

---

## 🤖 AI Model Integration

### TensorFlow Lite (On-Device)
1. Train a CNN model (e.g., MobileNetV2, EfficientNet)
2. Convert to `.tflite` format
3. Place in `assets/models/crop_disease_model.tflite`
4. Add labels in `assets/models/labels.txt`

### Gemini API (Cloud)
- Used for advanced analysis, chat, and disease prediction
- Configure API key in app constants

---

## 📱 Screens

| # | Screen | Description |
|---|--------|-------------|
| 1 | Login | Phone OTP, Email, Google Sign-In |
| 2 | Home | Weather, Scanner CTA, Tips, Market |
| 3 | Scanner | Camera/Gallery crop capture |
| 4 | Detection Result | Disease info, severity, treatment |
| 5 | Recommendation | Products, schedule, organic options |
| 6 | Forecast | Weather-based disease prediction |
| 7 | AI Assistant | Voice + chat farming assistant |
| 8 | Alerts | Disease heatmap, community reports |
| 9 | Marketplace | E-commerce with cart & checkout |
| 10 | Dashboard | Profile, stats, history, settings |

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| Framework | Flutter 3.16+ |
| State | Riverpod |
| Routing | GoRouter |
| Backend | Firebase |
| AI (Cloud) | Gemini API |
| AI (Device) | TensorFlow Lite |
| Maps | Google Maps Flutter |
| Voice | speech_to_text + flutter_tts |
| Storage | Hive + SharedPreferences |
| HTTP | Dio |

---

## 📄 License

MIT License — Built with ❤️ for Indian farmers.
