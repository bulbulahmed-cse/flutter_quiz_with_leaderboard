# Quiz App

A new Flutter project.

## Getting Started

## Project Overview
![App Preview](assets/video.gif)

## How to Run the Project

1. Clone the repository: git clone https://github.com/BrainStation23HR/Flutter_Bulbul.git cd Flutter_Bulbul
2. Get dependencies:
   ```flutter pub get```
3. Run the app:
   ```flutter run```

## Environment Setup Instructions

- Install [Flutter SDK](https://docs.flutter.dev/get-started/install) and ensure it is added to your PATH.
- Install [Dart SDK](https://dart.dev/get-dart) (usually included with Flutter).
- Set up an emulator or connect a physical device.
- (Optional) Use [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/) for development.

## Flutter and Dart Versions

- **Flutter:** 3.32.4
- **Dart:** 3.8.1

Check your versions with: ```flutter --version```

## Project Architecture
```
  lib/
    ├── core/
        ├── services/
            ├── api_servise/
            ├── notification/
            ├── storage/
    ├── di/
    ├── l10/
    ├── models/
    ├── features/
        ├── bloc or cubit/
        ├── view/
    ├── repositories/
    ├── widgets/ 
    ├── routes/
    ├── main.dart
```
### Completed

- Project setup
- Basic folder structure
- Completed Dashboard screen, Quiz screen, Quiz Result screen and Leaderboard screen
