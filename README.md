# Maison Aurèle

## Getting Started

Install Flutter and connect an Android device or emulator, then run:

```powershell
flutter pub get
flutter run
```

## Firebase Authentication

Firebase is currently configured for the Android app (`com.example.classwork`)
in project `e-commerce-8f6f9`. The app supports Firebase email/password
registration and Google sign-in.

Before testing authentication in Firebase Console:

1. Enable **Email/Password** and **Google** under Authentication → Sign-in
   method, and choose a support email for the Google provider.
2. In Project settings → Your apps → Android app, add the debug signing
   certificate SHA-1 and SHA-256 fingerprints. From the repository's `android`
   directory, run `.\gradlew.bat signingReport` to display them.
3. Download the updated `google-services.json` and replace
   `android/app/google-services.json`.

The current Google Services file has no OAuth client entries, so Google sign-in
will not work until steps 1–3 are complete. Only Android has a generated
Firebase app configuration; additional platforms need to be configured with
FlutterFire before they can use authentication.
