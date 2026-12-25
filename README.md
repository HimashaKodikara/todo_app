# To-Do App

Small Flutter app using a feature-first structure. Add, edit, complete, filter and delete to-dos. Data is saved on the phone.

## Structure

```text
lib/
├── main.dart                             # loads storage, starts the app
├── app.dart                              # MaterialApp, theme, router
├── core/
│   ├── router/app_router.dart
│   ├── storage/local_storage.dart
│   └── theme/app_theme.dart
├── shared/
│   └── widgets/message_view.dart
└── features/
    └── todo/
        ├── todo_providers.dart           # connects data to domain
        ├── data/
        │   ├── todo_dto.dart             # JSON mapping
        │   ├── todo_local_source.dart    # reads and writes storage
        │   └── todo_repository_impl.dart
        ├── domain/
        │   ├── todo.dart                 # entity
        │   └── todo_repository.dart      # contract
        └── presentation/
            ├── todo_controller.dart      # state and UI logic
            ├── todo_list_screen.dart
            ├── todo_form_screen.dart
            └── widgets/
test/
└── widget_test.dart
```

## 1. Set up the computer

1. Install the Flutter SDK: https://docs.flutter.dev/get-started/install
2. Install the Android SDK, using **one** of these options.

### Option A: Android Studio (easiest)

Install Android Studio. In **SDK Manager**, install:

- SDK Platforms: API level 36
- SDK Tools: Build-Tools, Command-line Tools, Platform-Tools, CMake, NDK (Side by side)

### Option B: Android SDK only

1. Install JDK 17 and set `JAVA_HOME`.
2. Download "Command line tools only": https://developer.android.com/studio#command-line-tools-only
3. Extract it so that `sdkmanager` is in `<sdk>/cmdline-tools/latest/bin/`.
   Example on Windows: `C:\Android\sdk\cmdline-tools\latest\bin\sdkmanager.bat`
4. From that `bin` folder, run the lines for your system.

   Windows (Command Prompt):

   ```bat
   sdkmanager.bat --sdk_root=C:\Android\sdk "platform-tools" "platforms;android-36" "build-tools;36.0.0"
   flutter config --android-sdk C:\Android\sdk
   ```

   macOS / Linux (SDK in `~/Android/sdk`):

   ```bash
   ./sdkmanager --sdk_root=$HOME/Android/sdk "platform-tools" "platforms;android-36" "build-tools;36.0.0"
   flutter config --android-sdk $HOME/Android/sdk
   ```

### Both options

```bash
flutter doctor --android-licenses
flutter doctor
```

"Android toolchain" must show a green tick. With option B, "Android Studio not installed" can be ignored. If `flutter doctor` asks for another SDK version, install that one.

## 2. Set up the phone

1. **Settings > About phone**: tap **Build number** 7 times. On some brands it is under **Software information** or called **OS version**.
2. Open **Developer options** and turn on **USB debugging**.
3. Connect the phone with a USB data cable, and tap **Allow** on the "Allow USB debugging?" prompt.
4. On Windows, install the phone maker's USB driver if the phone is not detected.

## 3. Run the app

From this folder:

```bash
flutter create --platforms=android --org com.example .   # once: creates the android/ folder
flutter pub get
flutter devices                                          # your phone should be listed
flutter run
```

The first build can take several minutes. While it runs, press `r` for hot reload, `R` for hot restart and `q` to quit.

If more than one device is listed: `flutter run -d <device-id>`

## 4. Install it without the cable (APK)

```bash
flutter build apk --release
```

Copy `build/app/outputs/flutter-apk/app-release.apk` to the phone and open it. Allow installs from that source when asked. This build is signed with a debug key, so it is for testing only, not for the Play Store.

## Tests

```bash
flutter analyze
flutter test
```

## Troubleshooting

| Problem | Fix |
|---|---|
| Phone not in `flutter devices` | Use a data cable, set USB mode to File transfer, accept the prompt on the phone |
| Phone shows as `unauthorized` | Revoke USB debugging authorisations in Developer options, then reconnect |
| `INSTALL_FAILED_USER_RESTRICTED` (Xiaomi, Redmi, POCO) | Turn on **Install via USB** in Developer options |
| Licences not accepted | `flutter doctor --android-licenses` |
| Unexplained build error | `flutter clean`, then `flutter pub get` and `flutter run` |
