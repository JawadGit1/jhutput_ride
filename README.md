# Jhutput Ride 🚗

A modern, cross-platform ride-sharing application built with Flutter and Firebase. This app enables users to post ride offers, find available rides, and connect with other travelers for shared transportation.

## ✨ Features

### 🎯 Core Functionality
- **User Authentication**: Secure email/password authentication with Firebase Auth
- **Ride Offers**: Users can post ride offers with details like destination, departure time, and available seats
- **Ride Search**: Browse and search for available ride offers from other users
- **Real-time Updates**: Live updates of ride offers using Cloud Firestore
- **User Profiles**: Manage personal information and view ride history

### 🎨 UI/UX
- **Modern Design**: Clean, Material Design 3 interface with custom color schemes
- **Dark Mode**: Toggle between light and dark themes
- **Responsive Layout**: Works seamlessly across mobile, tablet, and desktop
- **Custom Fonts**: Beautiful typography using Google Fonts (Inter)
- **Smooth Animations**: Polished user experience with smooth transitions
- **Splash Screen**: Professional app launch experience

### 🌐 Platform Support
- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 📱 Screenshots

_Add your app screenshots here_

## 🚀 Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:
- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.10.3 or higher)
- [Dart SDK](https://dart.dev/get-dart) (included with Flutter)
- [Firebase CLI](https://firebase.google.com/docs/cli) (optional, for Firebase management)
- A code editor (VS Code, Android Studio, or IntelliJ IDEA)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/jhutput_ride.git
   cd jhutput_ride
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   
   ⚠️ **Important**: This repository does not include Firebase configuration files for security reasons.
   
   You need to set up your own Firebase project:
   - Follow the detailed instructions in [FIREBASE_SETUP.md](FIREBASE_SETUP.md)
   - Or use the example template: Copy `firebase_options.dart.example` to `lib/firebase_options.dart` and update with your credentials
   - Run `flutterfire configure` for automatic setup

4. **Run the app**
   ```bash
   # For mobile development
   flutter run
   
   # For web
   flutter run -d chrome
   
   # For desktop (Windows)
   flutter run -d windows
   ```

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point and main screens
├── splash_screen.dart        # Splash screen implementation
├── firebase_options.dart     # Firebase configuration (gitignored)
└── ...

assets/
└── logo.png                  # App logo

android/                      # Android-specific files
ios/                         # iOS-specific files
web/                         # Web-specific files
windows/                     # Windows-specific files
macos/                       # macOS-specific files
linux/                       # Linux-specific files
```

## 📦 Dependencies

### Core Dependencies
- `flutter`: Cross-platform UI framework
- `firebase_core`: Firebase SDK for Flutter
- `firebase_auth`: Firebase authentication
- `cloud_firestore`: Cloud Firestore database
- `google_fonts`: Custom fonts integration
- `url_launcher`: Launch URLs and external apps

### Dev Dependencies
- `flutter_test`: Testing framework
- `flutter_lints`: Linting rules for Flutter

See [pubspec.yaml](pubspec.yaml) for complete list and versions.

## 🔐 Security & Privacy

- All Firebase API keys and configuration files are excluded from version control
- Users must configure their own Firebase project
- Authentication tokens and sensitive data are properly secured
- Firestore security rules should be configured based on your requirements

## 🛠️ Configuration

### Firebase Setup
Detailed Firebase configuration instructions are available in [FIREBASE_SETUP.md](FIREBASE_SETUP.md).

### Environment Variables
- `firebase_options.dart`: Contains Firebase configuration (must be created from template)
- `google-services.json`: Android Firebase configuration (must be downloaded from Firebase Console)
- `local.properties`: Local Android SDK paths (auto-generated, gitignored)

## 🧪 Testing

Run tests using:
```bash
flutter test
```

## 📱 Building for Production

### Android
```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

### Desktop
```bash
# Windows
flutter build windows --release

# macOS
flutter build macos --release

# Linux
flutter build linux --release
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase team for backend services
- Google Fonts for beautiful typography
- The open-source community

## 📞 Support

If you encounter any issues or have questions:
- Open an issue on GitHub
- Check the [Flutter documentation](https://flutter.dev/docs)
- Review [Firebase documentation](https://firebase.google.com/docs)

## 🔄 Version History

- **1.0.0** - Initial release
  - User authentication
  - Ride posting and browsing
  - Profile management
  - Multi-platform support

---

Made with ❤️ using Flutter

