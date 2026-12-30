# Emergency Assistance

Flutter app that gives quick access to emergency numbers in Egypt and to illustrated first aid steps.

<p>
  <img src="images/home.jpg" width="220" alt="Home screen with a card for each emergency service">
  <img src="images/articles.jpg" width="220" alt="List of first aid articles">
  <img src="images/cpr.jpg" width="220" alt="CPR steps">
</p>

## Try it

1. On an Android phone (Android 7.0 or later), download **[emergency-assistance.apk](https://github.com/abdelrahmanzaher74/emergency_assistance/releases/latest/download/emergency-assistance.apk)**.
2. Open the file and allow the install. Android may warn you, because the app does not come from the Play Store.

It is safe to tap a service: the app opens the dialer only, and nothing is called until you press the call button.

## Features

- Tap a service to open the phone dialer with its number already filled in
- Services: police, ambulance, fire, roadside assistance, electricity, gas and tourist police
- First aid articles with images for CPR, burns, bleeding and choking
- Material Design 3 interface

## Built with

- Flutter and Dart
- `url_launcher` to open the phone dialer

## Project structure

```
lib/
├── core/       Colors, theme and article content
├── models/     Article and emergency service models
├── screens/    Home, articles and article details
├── services/   Phone dialer
└── widgets/    Service and article cards
```

## Run it from the code

You need a Flutter version that includes Dart 3.12.2 or later.

```bash
git clone https://github.com/abdelrahmanzaher74/emergency_assistance.git
cd emergency_assistance
flutter pub get
flutter run
```

GitHub runs the tests and builds the APK on every push.

## Ideas for later

- Arabic language support
- Search and favorites for articles
- Nearby hospitals on a map
- Dark mode

## Team

- [Abdelrahman Zaher](https://github.com/abdelrahmanzaher74)
- Shahd Ahmed Salah
- Yara Emad
