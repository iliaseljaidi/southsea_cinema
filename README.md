# Southsea Cinema

A Flutter app for browsing films and booking tickets, built as coursework at the
University of Portsmouth.

## Features

- Film list loaded from a JSON file
- Film details page with ticket quantity
- Basket with item removal and checkout
- Numbered past bookings saved with SQLite
- Customer name, email and email news preference
- Light and dark mode

## Requirements

- Flutter SDK
- Java 21
- Android emulator or Android device

Bookings are saved with `sqflite`, so the app does not support web browsers.

## Getting started

```bash
git clone https://github.com/iliaseljaidi/southsea_cinema.git
cd southsea_cinema
flutter pub get
flutter run
```

## Testing

The tests run without an emulator.

```bash
dart analyze
flutter test
```

## Project structure

```text
lib/
├── database/       SQLite helper
├── models/         Movie, ticket and booking data
├── repositories/   Film and basket data
├── views/          App screens
└── widgets/        Reusable widgets
```
