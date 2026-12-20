# Maison Aurèle

Maison Aurèle is a Flutter fashion storefront with Firebase Authentication,
Cloud Firestore, a sample catalog, cart, wishlist, checkout, and order history.
It is currently configured as a test environment; checkout does not charge a
payment method.

## Run locally

```powershell
flutter pub get
flutter run -d chrome --web-hostname=localhost --web-port=5000
```

For Android, connect an emulator/device and run `flutter run`. Firebase is
configured for the Android app (`com.example.classwork`) and the web app in
project `e-commerce-8f6f9`.

## Firebase test data

The app uses the `ecommerce-test` Firestore Enterprise database in `asia-south1`.
To target a different database at build/run time, pass
`--dart-define=FIRESTORE_DATABASE_ID=<database-id>`. Firebase CLI commands use
the project in `.firebaserc`; the rules and indexes are configured in
`firebase.json`.

Email/Password is enabled for local testing. Google sign-in is hidden by default
until its provider is enabled and configured; enable it at build time with
`--dart-define=ENABLE_GOOGLE_SIGN_IN=true`. The web app uses a Firebase popup.
Android Google sign-in also requires the debug signing certificate SHA-1/SHA-256
to be registered for the Android Firebase app.

## Cloudinary test uploads

The debug build shows a Cloudinary image upload check in the Account tab. The
provided cloud name and unsigned upload preset are defaults; override them with:

```powershell
flutter run -d chrome `
  --dart-define=CLOUDINARY_CLOUD_NAME=e3ak64mw `
  --dart-define=CLOUDINARY_UPLOAD_PRESET=ml_default
```

Unsigned presets are public. Restrict the preset in Cloudinary to images, set a
reasonable file-size limit, and use a test folder. Never put a Cloudinary API
secret in the Flutter app. Uploaded images return a secure URL that can be used
for catalog imagery. The client also blocks test images larger than 10 MB.

## Firebase Hosting

Build the web app with `flutter build web`, then deploy Hosting only after
reviewing the target project and content:

```powershell
npx -y firebase-tools@latest deploy --only hosting --project=e-commerce-8f6f9
```

The catalog includes local sample data when Firestore has no products yet.
Product catalog writes are intentionally blocked by the current Firestore
rules; publish catalog data using a trusted admin workflow.
