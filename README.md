<div align="center">

<img src="assets/icons/icon.jpg" alt="MyCar Logo" width="100" height="100" style="border-radius: 20px;" />

# 🚗 MyCar Services

### *Your car's best friend — emergency help, maintenance booking, and service tracking in one app.*

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.7.2-0175C2?logo=dart)](https://dart.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore%20%7C%20FCM-FFCA28?logo=firebase)](https://firebase.google.com)
[![Google Maps](https://img.shields.io/badge/Google%20Maps-API-4285F4?logo=googlemaps)](https://developers.google.com/maps)
[![GetX](https://img.shields.io/badge/GetX-State%20Management-8B5CF6)](https://pub.dev/packages/get)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey?logo=flutter)](https://flutter.dev)

</div>

---

## 📖 About MyCar Services

**MyCar Services** is a comprehensive Flutter mobile application that connects vehicle owners with trusted car service providers. Whether you're stranded on the road needing emergency towing, or simply scheduling routine maintenance, MyCar has you covered — with real-time tracking, in-app chat, and instant push notifications.

Built as a graduation project at **Sadat Academy for Management and Sciences**, MyCar bridges the gap between car owners and reliable service providers through a fast, Firebase-powered, location-aware platform.

---

## 🚀 Key Features

- 🆘 **Emergency Roadside Assistance** — One-tap emergency button for instant towing and roadside help
- 📅 **Service Booking & Management** — Schedule car maintenance, repairs, and inspections with ease
- 📍 **Nearby Service Providers** — Locate the closest service centers using Google Maps integration
- 🔄 **Real-Time Service Tracking** — Live status updates from booking to service completion
- 💬 **In-App Chat** — Direct messaging between car owners and service providers via `flutter_chat_ui`
- 🔔 **Push Notifications** — Service reminders, status updates, and new offers via Awesome Notifications & FCM
- ⭐ **Review & Rating System** — Transparent feedback system to ensure service quality
- 🔐 **Multi-Method Authentication** — Firebase Auth with email, Google Sign-In, and phone number
- 🗺️ **Interactive Maps** — Google Maps + OpenStreetMap for location search, picking, and navigation
- 🤖 **AI Chat Assistant** — Smart in-app chatbot for emergency guidance and service recommendations
- ✨ **Smooth Animations** — Polished transitions and entrance effects via `flutter_animate`
- 📱 **Guided Onboarding** — Adaptive onboarding screens for first-time users
- 🧪 **Tested Codebase** — Unit tests with Mockito for production-ready reliability
- 💾 **Persistent Sessions** — User preferences and sessions stored with Shared Preferences

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| **Framework** | Flutter 3.x / Dart 3.7.2 |
| **State Management** | GetX 4.x |
| **Authentication** | Firebase Auth (Email + Google + Phone) |
| **Database** | Cloud Firestore (real-time NoSQL) |
| **Backend Logic** | Firebase Cloud Functions |
| **Push Notifications** | Firebase Cloud Messaging (FCM) + Awesome Notifications |
| **Maps & Location** | Google Maps Flutter, OpenStreetMap, Location Picker Flutter Map |
| **Chat** | flutter_chat_ui + flutter_chat_types |
| **Animations** | flutter_animate |
| **Navigation UI** | Curved Labeled Navigation Bar |
| **Notifications UI** | Elegant Notification |
| **Phone Input** | flutter_intl_phone_field |
| **Local Storage** | Shared Preferences |
| **URL Handling** | url_launcher |
| **Testing** | Mockito |
| **Onboarding** | flutter_onboarding_screen_adaptive |
| **Icons** | Font Awesome Flutter |
| **Design Tool** | Figma |
| **Version Control** | Git & GitHub |
| **App Icon** | Flutter Launcher Icons |

---

## 🏗️ Project Structure

```
my_car_app/
├── lib/
│   ├── core/                         # App-wide utilities, theme & constants
│   │   ├── theme/                    # Color palette, text styles
│   │   └── utils/                    # Helpers, validators, formatters
│   ├── controllers/                  # GetX controllers
│   │   ├── auth_controller.dart      # Firebase Auth logic
│   │   ├── map_controller.dart       # Google Maps & location tracking
│   │   ├── booking_controller.dart   # Service booking & tracking state
│   │   └── chat_controller.dart      # In-app chat state
│   ├── screens/                      # Feature-based UI screens
│   │   ├── onboarding/               # Adaptive onboarding flow
│   │   ├── auth/                     # Login, Register, Phone auth
│   │   ├── home/                     # Dashboard & service categories
│   │   ├── emergency/                # Emergency assistance screen
│   │   ├── services/                 # Browse & book car services
│   │   ├── tracking/                 # Real-time service status tracking
│   │   ├── map/                      # Google Maps & nearby providers
│   │   ├── chat/                     # In-app messaging + AI chat
│   │   ├── reviews/                  # Ratings & feedback screen
│   │   └── profile/                  # User profile & booking history
│   ├── widgets/                      # Reusable UI components
│   │   ├── service_card.dart         # Service provider card
│   │   ├── map_widget.dart           # Google Maps embedded widget
│   │   └── emergency_button.dart     # SOS emergency button widget
│   └── main.dart                     # App entry point & Firebase init
├── assets/
│   └── icons/
│       └── icon.jpg
├── test/                             # Unit & widget tests (Mockito)
├── pubspec.yaml
└── README.md
```

> 📌 The project uses **GetX** for state management, routing, and dependency injection — keeping the codebase clean, reactive, and scalable.

---

## ⚙️ Getting Started

### Prerequisites

- Flutter SDK `^3.7.2` — [Install Flutter](https://docs.flutter.dev/get-started/install)
- Dart SDK `^3.7.2`
- Android Studio / Xcode
- Firebase project with Auth, Firestore, Cloud Functions & FCM enabled
- Google Maps API key

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/sohailaahesham39-coder/MyCar.git
cd my_car_app

# 2. Install dependencies
flutter pub get

# 3. Configure Firebase
# - Place google-services.json in android/app/
# - Place GoogleService-Info.plist in ios/Runner/

# 4. Add Google Maps API Key
# In android/app/src/main/AndroidManifest.xml add:
# <meta-data android:name="com.google.android.geo.API_KEY"
#            android:value="YOUR_GOOGLE_MAPS_API_KEY"/>

# 5. Generate app icons
dart run flutter_launcher_icons

# 6. Run tests
flutter test

# 7. Run the app
flutter run
```

---

## 🗃️ Database Design (ERD Summary)

| Entity | Key Attributes |
|---|---|
| **User** | userID (PK), name, email, phone, vehicle info |
| **ServiceProvider** | providerID (PK), name, specialty, location, rating |
| **Booking** | bookingID (PK), userID (FK), providerID (FK), serviceType, date, status |
| **Review** | reviewID (PK), userID (FK), providerID (FK), rating, comment |
| **Notification** | notifID (PK), userID (FK), message, type, timestamp |

---

## 🔮 Future Roadmap

- 💳 **In-App Payments** — Credit card, PayPal & mobile wallet integration
- 🤖 **AI Service Recommendations** — ML-based provider suggestions from user history
- 🌍 **Multi-Language Support** — Arabic and English interface
- 🧑🔧 **Service Provider Dashboard** — Dedicated portal for providers to manage bookings
- 📴 **Offline Mode** — Access booking history and provider info without internet
- 🔋 **Fuel & Insurance Services** — Expand to fuel delivery and car insurance

---

<div align="center">
  <sub>Built with 💙 using Flutter · Powered by Firebase & Google Maps · Tested with Mockito</sub><br/>
  <sub>⭐ Star this repo if you found it helpful!</sub>
</div>
