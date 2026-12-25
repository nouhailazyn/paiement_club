# Paiement Club

A Flutter application for calculating sports club subscription fees. It supports multiple languages, subscription options, discounts, and local calculation history.

## Features

- **Subscription calculation:** Calculate fees for monthly subscriptions or individual sessions.
- **Multiple activities:** Gym, swimming, football, martial arts, and other activities.
- **Flexible pricing:** Registration fees, additional monthly services, and custom pricing.
- **Discount management:** Apply general discounts and duration-based discounts.
- **Subscription comparison:** Compare prices for 1, 3, and 12 months.
- **Multilingual interface:** French, Arabic, and English.
- **Dark Mode:** Switch between light and dark themes using the moon icon.
- **WhatsApp sharing:** Share calculation details through WhatsApp.
- **Local storage:** Save and access up to three club calculations on the device.
- **Arabic RTL support:** Right-to-left layout for Arabic.
- **Calculation tests:** Tests for the calculation logic.

## Architecture

The project uses a simplified Clean Architecture structure, with responsibilities separated into four layers.

```text
lib/
├── main.dart
├── app.dart
│
├── core/
│   ├── colors/
│   ├── translations/
│   └── formatting/
│
├── domain/
│   └── calculation logic and business rules
│
├── data/
│   └── local storage
│
└── presentation/
    ├── controller/
    ├── page/
    └── widgets/

test/
└── calculation tests
```

### Layer responsibilities

| Layer        | Responsibility                                                |
|--------------|---------------------------------------------------------------|
| Core         | Colors, translations, and formatting utilities.               |
| Domain       | Calculation logic and business rules, independent of Flutter. |
| Data         | Local data persistence on the device.                         |
| Presentation | Controller, application page, and UI widgets.                 |
|------------------------------------------------------------------------------|
The architecture is intentionally simplified for a single-page application. It does not introduce additional use-case classes or unnecessary architectural dependencies.

## Technologies

- Flutter
- Dart
- Material UI
- SharedPreferences
- URL Launcher

## Screenshots

### Home

<p align="center">
  <img src="assets/screenshots/home_lightmode.jpeg" width="220" alt="Home Light Mode"/>
  <img src="assets/screenshots/home_darkmode.jpeg" width="220" alt="Home Dark Mode"/>
</p>

### Calculation

<p align="center">
  <img src="assets/screenshots/calculation_1.jpeg" width="180" alt="Calculation 1"/>
  <img src="assets/screenshots/calculation_2.jpeg" width="180" alt="Calculation 2"/>
  <img src="assets/screenshots/calculation_3.jpeg" width="180" alt="Calculation 3"/>
  <img src="assets/screenshots/calculation_4.jpeg" width="180" alt="Calculation 4"/>
  <img src="assets/screenshots/calculation_5.jpeg" width="180" alt="Calculation 5"/>
</p>

### Settings & Languages

<p align="center">
  <img src="assets/screenshots/settings_arabic.jpeg" width="180" alt="Arabic Settings"/>
  <img src="assets/screenshots/settings_english.jpeg" width="180" alt="English Settings"/>
  <img src="assets/screenshots/settings_francais.jpeg" width="180" alt="French Settings"/>
</p>

### Sharing

<p align="center">
  <img src="assets/screenshots/sharing.jpeg" width="220" alt="Sharing"/>
</p>

## Getting started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- An Android emulator or physical device

### Installation

Clone the repository:

```bash
git clone https://github.com/nouhailazyn/paiement_club.git
```

Navigate to the project directory:

```bash
cd paiement_club
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## Run tests

Execute the project tests with:

```bash
flutter test
```

## Build APK

To generate a release APK:

```bash
flutter build apk --release
```

The generated APK is located at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Author

**Nouhaila EZ-ZAYANY**

- GitHub: [@nouhailazyn](https://github.com/nouhailazyn)

## License

Copyright (c) 2026 Nouhaïla EZ-ZAYANY. All rights reserved.

This project is proprietary. No permission is granted to use, copy, modify, distribute, or reproduce this software without prior written permission from the author.