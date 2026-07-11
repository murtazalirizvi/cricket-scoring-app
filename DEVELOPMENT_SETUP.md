# CricPro — Development Environment Setup & Deployment Guide

*For the high-level project overview, see `EXECUTIVE_SUMMARY.md`. This document is purely the technical environment setup.*

## Purpose

This document defines the complete local development environment needed to build **CricPro** in Flutter, run it on a **physical mobile device connected to your laptop** (no emulator, no full Android Studio install required), and eventually **deploy it to the Google Play Store**.

The key idea: Android Studio is *not* required to build and run Flutter apps — it's only one possible IDE. What's actually required is the **Android SDK command-line tools** (which can be installed standalone) plus a lightweight code editor like **VS Code** with the Flutter extension. Android Studio simply bundles the SDK tools with a GUI; you can get the same SDK tools without the IDE.

By the end of this setup, you will be able to:
- Write and run Flutter code in VS Code (or Cursor)
- Plug your Android phone into your laptop via USB (or connect wirelessly) and run the app live on it with hot reload
- Build a signed release bundle and upload it to Google Play Console for publishing

Estimated one-time setup time: **1–2 hours**, most of it waiting on downloads.

---

## 1. Core Requirements Checklist

| Requirement | Needed For | Android Studio Required? |
|---|---|---|
| Flutter SDK | Building the app | No |
| Android SDK Command-Line Tools | Compiling for Android, ADB (device connection) | No — installable standalone |
| Java Development Kit (JDK) 17 | Android Gradle builds | No |
| VS Code + Flutter/Dart extensions | Writing & running code | No |
| A physical Android phone + USB cable (or Wi-Fi debugging) | Testing on real hardware | No |
| Google Play Console account ($25 one-time) | Publishing to Play Store | No |
| Xcode (Mac only, if targeting iOS) | Building for iOS/App Store | Yes, Xcode specifically (Apple requirement, unrelated to Android Studio) |

---

## 2. Install the Flutter SDK

1. Download the Flutter SDK for your OS from the official Flutter site (flutter.dev).
2. Extract it to a permanent location (e.g. `C:\src\flutter` on Windows, `~/development/flutter` on Mac/Linux).
3. Add Flutter to your system PATH:
   - Windows: add `C:\src\flutter\bin` to the PATH environment variable.
   - Mac/Linux: add `export PATH="$PATH:$HOME/development/flutter/bin"` to your `.zshrc`/`.bashrc`.
4. Verify installation:
   ```
   flutter --version
   ```

---

## 3. Install Android SDK Command-Line Tools (No Android Studio)

This is the piece that replaces Android Studio.

1. Install a JDK — JDK 17 is the current requirement for recent Android Gradle Plugin versions. Use Eclipse Temurin (Adoptium) or Oracle JDK.
2. Download the **Android Command Line Tools** package (not full Android Studio) from the official Android developer site — look for "Command line tools only" under the SDK downloads section.
3. Create an SDK directory manually, e.g. `~/Android/sdk` (Mac/Linux) or `C:\Android\sdk` (Windows).
4. Place the extracted command-line tools inside `<sdk-dir>/cmdline-tools/latest/`.
5. Set environment variables:
   ```
   ANDROID_HOME=<path-to-sdk-dir>
   PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools
   ```
6. Use `sdkmanager` to install exactly what's needed (no GUI, no extra bloat):
   ```
   sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
   ```
7. Accept licenses:
   ```
   flutter doctor --android-licenses
   ```
8. Run:
   ```
   flutter doctor
   ```
   This should now show Flutter and Android toolchain both checked, with **no Android Studio line required** (Flutter only recommends it, doesn't require it — that recommendation can be ignored).

---

## 4. Set Up the Editor (VS Code or Cursor)

1. Install VS Code (or continue using Cursor, which is VS Code-based and supports the same extensions).
2. Install the **Flutter** extension (this auto-installs the **Dart** extension too).
3. Reload the editor. Open the project folder (`CricPro/`).
4. Command palette → "Flutter: New Project" isn't needed since the project already exists — just open the folder directly.
5. VS Code/Cursor will now show a device selector in the bottom bar once a device is connected (see next section).

---

## 5. Connect Your Physical Phone to Your Laptop

You do **not** need an emulator. Testing on a real device is actually preferable for a scoring app (touch responsiveness, real-world performance).

### Option A — USB connection
1. On your Android phone: Settings → About Phone → tap "Build Number" 7 times to unlock Developer Options.
2. Settings → Developer Options → enable **USB Debugging**.
3. Connect phone to laptop via USB cable.
4. Accept the "Allow USB Debugging" prompt on your phone.
5. Verify the connection:
   ```
   flutter devices
   ```
   Your phone should appear in the list.
6. Run the app directly on it:
   ```
   flutter run
   ```

### Option B — Wireless debugging (no cable needed after initial pairing)
1. Enable Developer Options as above.
2. Developer Options → enable **Wireless Debugging**.
3. Ensure phone and laptop are on the same Wi-Fi network.
4. Use `adb pair <ip>:<port>` with the pairing code shown on the phone, then `adb connect <ip>:<port>`.
5. Run `flutter devices` to confirm, then `flutter run` as usual.

Hot reload (`r` in terminal, or save-to-reload in the editor) will now push code changes to your phone instantly without reinstalling the app.

---

## 6. Backend & Third-Party Setup (Recap from PRD)

These accounts should be created in parallel with environment setup:

- **Supabase project** — get `SUPABASE_URL` and `SUPABASE_ANON_KEY`.
- **Firebase project** — for FCM push notifications; download `google-services.json` into `android/app/`.
- **AdMob account** — create ad units, use test IDs during development.
- Store all keys via `--dart-define` flags or a gitignored `.env`-style config — never commit them to Git.

---

## 7. Deploying to the Google Play Store (No Android Studio Needed)

All of this can be done from the command line plus the Play Console website.

### Step 1 — Create a signing key
```
keytool -genkey -v -keystore ~/cricpro-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias cricpro
```
(`keytool` ships with the JDK you already installed — no Android Studio needed.)

### Step 2 — Configure signing in the project
Add key details to `android/key.properties` (gitignored) and reference them in `android/app/build.gradle` under `signingConfigs`.

### Step 3 — Build the release App Bundle
```
flutter build appbundle --release
```
This produces `build/app/outputs/bundle/release/app-release.aab` — the file Google Play requires (not a raw APK).

### Step 4 — Google Play Console
1. Create a Google Play Developer account (one-time $25 registration fee).
2. Create a new app entry, fill in store listing (title, description, screenshots, privacy policy URL).
3. Upload the `.aab` file under Production (or start with Internal/Closed Testing track first — recommended before a public launch).
4. Complete the required content rating questionnaire, data safety form, and target audience declaration.
5. Submit for review. Google typically reviews within a few hours to a few days.

### Step 5 — Iterating after launch
For updates, bump `version` in `pubspec.yaml`, rebuild the app bundle, and upload a new version to the Play Console — same process, no Android Studio at any point.

---

## 8. Common Pitfalls to Avoid

- **Skipping `flutter doctor --android-licenses`** — the build will fail silently until all SDK licenses are accepted.
- **Wrong JDK version** — newer Android Gradle Plugin versions require JDK 17; older JDKs cause cryptic Gradle errors.
- **Forgetting `google-services.json`** — FCM push notifications won't initialize without it in `android/app/`.
- **Testing only on emulator, never on hardware** — always validate the live-scoring UI (button spacing, tap responsiveness) on a real phone before considering a feature done, given how touch-heavy the scoring screen is.
- **Uploading a raw `.apk` to Play Console** — Google Play requires the **App Bundle** (`.aab`) format for new apps, not APKs.

---

## 9. Summary of What You Now Have

- A full Flutter dev environment with no Android Studio installed
- A live connection from your laptop to your physical phone for real-device testing with hot reload
- A clear, repeatable path to build a signed release bundle and publish it to the Google Play Store entirely from the command line and the Play Console web UI
