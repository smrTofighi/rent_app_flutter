# Rent Car Application (Flutter + Firebase + flutter_map)

<img src="https://drive.google.com/uc?export=view&id=1FwZ0R9UmLhaLYm0T_GsmpxvxW0XOn-6I" alt="Project Preview" width="100%" />

A pure UI Flutter app that displays vehicle information (including images and selectable colors) and shows vehicle location on a map. The app showcases a smooth, visually pleasing animation when switching a vehicle's color. Firebase is used for data hosting; `flutter_map` renders the location.

## Key features
- Pure UI-focused demo (no business logic backend required on the client).
- Loads vehicle details: make/model, images, and available colors.
- Interactive vehicle color switching with smooth animation.
- Map view showing vehicle location (powered by `flutter_map`).
- Clean, responsive Flutter interface.

## Tech stack
- Flutter
- Firebase (for storing vehicle data and images)
- flutter_map (map rendering)
- Dart for app logic and animations

## Quick start (bash)
```bash
# clone the repo
git clone https://github.com/your-username/your-repo.git
cd your-repo

# install dependencies
flutter pub get

# if you use Firebase, configure the project:
# 1) make sure you have the Firebase console set up and your Android/iOS apps added
# 2) download google-services.json (Android) and/or GoogleService-Info.plist (iOS)
# 3) place them in the proper platform folders (android/app/ and ios/Runner/)

# run the app (connected device or emulator)
flutter run
```

## Notes
- This repository focuses on UI/UX and demo data consumption. Replace the demo Firebase entries with your production data only after verifying security rules.
- For best visuals, test on physical devices or high-DPI emulators to see the color transition animation smoothly.
- Add your map provider keys (if required) and verify `flutter_map` tile provider settings.
