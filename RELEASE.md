# Releasing WealthBridge for Android

App id: `app.saurskr.wealthbridge` (Play Console app "Wealth Bridge").
Capacitor app; the Android project lives in `android/`.

## 1. Create the upload keystore (once)

```sh
keytool -genkeypair -v -keystore wealthbridge-upload.jks -alias upload \
  -keyalg RSA -keysize 2048 -validity 10000
```

Store the `.jks` and its passwords in a password manager and keep a backup. Never commit them
(`*.jks`, `*.keystore` and `android/keystore.properties` are git-ignored).
Play App Signing holds the real app-signing key; this is only the upload key, and Google can reset it if lost.

Tell Gradle about it with either:

- `cp android/keystore.properties.example android/keystore.properties` and fill it in, or
- environment variables `WB_KEYSTORE_FILE`, `WB_KEYSTORE_PASSWORD`, `WB_KEY_ALIAS`, `WB_KEY_PASSWORD`.

## 2. Bump the version

In `android/app/build.gradle` raise `versionCode` (must increase on every upload) and set `versionName`
(keep in sync with `package.json`).

## 3. Build the signed bundle

Needs JDK 17+ and the Android SDK (platform 36).

```sh
npm ci
npm run android:sync
cd android && ./gradlew bundleRelease
```

Output: `android/app/build/outputs/bundle/release/app-release.aab`.
R8 minification and resource shrinking are on; the deobfuscation file is at
`android/app/build/outputs/mapping/release/mapping.txt` (Play Console picks it up from the bundle, or upload it under App bundle explorer).
If no keystore is configured the bundle is built unsigned and Play will reject it.

Check the signature: `jarsigner -verify -verbose -certs android/app/build/outputs/bundle/release/app-release.aab`.
Smoke-test the minified build before uploading: `./gradlew assembleRelease`, install the APK, and open the app, a vault and Google Drive sign-in.

## 4. Upload to internal testing

1. Play Console > Wealth Bridge > Testing > Internal testing > Create new release.
2. Accept Play App Signing, upload `app-release.aab`, add release notes, Save, then Review and Roll out.
3. Testers tab: create an email list, add testers, share the opt-in link.

## 5. Still needed before production

These are Play Console tasks (Dashboard > "Set up your app"):

- Store listing: short and full description, 512x512 icon, 1024x500 feature graphic, 2+ phone screenshots, category, contact email.
- Privacy policy URL (required; the app handles financial data and Google Drive sign-in).
- Data safety form: describe data handling. The vault is encrypted and stored on the device or the user's Google Drive; the app has no backend. Declare Google account/Drive access and encryption in transit.
- Content rating questionnaire (IARC).
- Target audience and content (not for children), ads declaration (no ads), app access instructions if a login is needed for review, financial features declaration.
- New personal developer accounts must run a closed test with 12+ testers for 14 days before applying for production.
