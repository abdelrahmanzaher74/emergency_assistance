# Emergency Assistance

Flutter app that gives quick access to emergency numbers in Egypt and to illustrated first aid steps.

## Features

- Tap a service to open the phone dialer with its number already filled in
- Services: police, ambulance, fire, roadside assistance, electricity, gas and tourist police
- First aid articles with images for CPR, burns, bleeding and choking
- Material Design 3 interface

The app opens the dialer only. The user still presses the call button.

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

## Run it

You need a Flutter version that includes Dart 3.12.2 or later.

```bash
git clone https://github.com/abdelrahmanzaher74/emergency_assistance.git
cd emergency_assistance
flutter pub get
flutter run
```

## Ideas for later

- Arabic language support
- Search and favorites for articles
- Nearby hospitals on a map
- Dark mode

## Team

- [Abdelrahman Zaher](https://github.com/abdelrahmanzaher74)
- Shahd Ahmed Salah
- Yara Emad
