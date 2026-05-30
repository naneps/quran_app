# 📱 Quran Player

A Flutter mobile application that streams Quran audio recitations using the
[AlQuran Cloud API](https://alquran.cloud/api).

## Features

- 📋 Browse all 114 Surahs
- 🔍 Search by name (English or Arabic) or Surah number
- ▶️ Play full Surah recitations (Mishary Alafasy and other reciters)
- ⏸ Pause and resume playback
- ⏩ Seek to any position via slider
- ⏱ Real-time progress display
- 🎙️ Change reciter/edition on the fly
- 📖 Read the current Ayah text dynamically during playback

## Getting Started

### Prerequisites
- Flutter SDK >=3.10.0
- Dart >=3.0.0
- Android Studio / Xcode

### Installation

```bash
git clone https://github.com/yourusername/quran_player.git
cd quran_player
flutter pub get
flutter run
```

### Running Tests

Run all tests in the project:
```bash
flutter test
```

Or run tests specifically by architectural layer:
```bash
# Run only BLoC state management tests
flutter test test/blocs

# Run only Data layer tests
flutter test test/data

# Run only Domain layer tests
flutter test test/domain

# Run only Widget UI tests
flutter test test/widgets
```

Run a specific test file:
```bash
flutter test test/blocs/player_bloc_test.dart
```

## Architecture

This project uses Clean Architecture with BLoC state management:

- **Presentation:** Pages, Widgets, BLoCs
- **Domain:** Entities, Use Cases, Repository interface
- **Data:** Models, Repository implementation, Remote data source

## API

Powered by [AlQuran Cloud API](https://alquran.cloud/api) — free, no authentication required.

| Endpoint | Usage |
|----------|-------|
| `GET /surah` | Load all 114 Surahs |
| `GET /surah/{id}/ar.alafasy` | Get audio URLs for a Surah |

## State Management

Two BLoCs handle all application state:

- **SurahListBloc** — Surah list loading and search filtering
- **PlayerBloc** — Audio playback, position tracking, seek, skip next/prev, reciter change

## License

MIT
