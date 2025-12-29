JHUTPUT Ride 🚲

A peer-to-peer bike-sharing and ride-booking application built using Flutter and Firebase. JHUTPUT Ride enables bike owners to rent out their bikes and riders to book nearby bikes for short-distance travel at affordable, distance-based fares.

This project is developed as an academic and entrepreneurship project, with an initial city-focused launch in Sukkur, Pakistan.

✨ Features
🎯 Core Functionality

User Authentication
Secure email/password login using Firebase Authentication.

Rider & Bike Owner Roles

Riders can search and book nearby bikes

Owners can list their bikes and manage availability

Distance-Based Fare System
Fare calculated based on travel distance.

Offline Cash Payment
No digital wallet required in the initial phase.

Real-Time Data
Live bike availability and bookings via Cloud Firestore.

User Profiles
Manage personal details and booking history.

🎨 UI / UX

Clean and minimal Flutter UI

Material Design principles

Smooth navigation and transitions

Splash screen and app branding

Mobile-first responsive layout

🌐 Platform Support

✅ Android

✅ iOS

⚠️ Web & Desktop (experimental / future scope)

📱 Screenshots

Add application screenshots here

🚀 Getting Started
Prerequisites

Flutter SDK (3.x or higher)

Dart SDK (included with Flutter)

Android Studio / VS Code

Firebase account

Installation

Clone the repository

git clone https://github.com/JawadGit1/jhutput_ride.git
cd jhutput_ride


Install dependencies

flutter pub get


Firebase Configuration

⚠️ Firebase configuration files are excluded for security.

Create a Firebase project

Enable:

Firebase Authentication (Email/Password)

Cloud Firestore

Add:

google-services.json (Android)

GoogleService-Info.plist (iOS)

Configure firebase_options.dart using:

flutterfire configure


Run the app

flutter run

🏗️ Project Structure
lib/
├── models/            # Data models
├── screens/           # UI screens
├── services/          # Firebase services
├── widgets/           # Reusable UI components
└── main.dart          # App entry point

📦 Dependencies
Core

flutter

firebase_core

firebase_auth

cloud_firestore

google_fonts

Dev

flutter_test

flutter_lints

Refer to pubspec.yaml for full details.

💼 Business Model

Peer-to-peer bike sharing

Distance-based pricing

Offline cash payments (initial phase)

City-wise rollout strategy

Low-cost operational model

🎯 Target Users

Students

Office commuters

Short-distance travelers

Bike owners seeking passive income

📌 Future Enhancements

In-app wallet & online payments

Admin dashboard

Ride analytics & reports

Ratings and reviews

Multi-city expansion

🔐 Security & Privacy

Firebase credentials are not committed

Secure authentication using Firebase

Firestore rules must be configured before production use

🤝 Contributing

This project is primarily for academic and learning purposes. Contributions and suggestions are welcome via issues or pull requests.

👥 Team

Shafique Ahmed – Founder, Developer (CEO)

Nizakat Ali – Co-Founder (COO)

📄 License

This project is intended for academic and educational use. Commercial usage requires permission from the authors.

📞 Contact

GitHub: https://github.com/JawadGit1

🔄 Version History

1.0.0

Rider & owner roles

Bike listing and booking

Distance-based fare logic

Firebase integration

JHUTPUT Ride – Affordable, Local & Smart Mobility
