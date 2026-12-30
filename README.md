# Kino

A modern Flutter movie discovery app for browsing trending films, ratings, genres, and cast information.

## Features

- Trending movie carousel
- Movie poster previews
- Ratings and release details
- Clean dark interface
- SVG and image asset support
- Responsive Flutter layout

## Tech Stack

- Flutter
- Dart
- `flutter_svg`

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- A configured emulator or physical device

### Installation

```bash
flutter pub get
flutter run
```

## Assets

Application assets are stored in:

```text
lib/assets/images/
```

The directory is registered in `pubspec.yaml` for use throughout the app.

## Project Structure

```text
lib/
├── main.dart
├── Screens/
│   └── trending_screen.dart
└── assets/
    └── images/
```

## Development

Analyze the project:

```bash
flutter analyze
```

Run tests:

```bash
flutter test
```

## Resources

- [Flutter documentation](https://docs.flutter.dev)
- [Flutter cookbook](https://docs.flutter.dev/cookbook)
