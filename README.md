# X Earn (Flutter)

## Setup
1. `flutter create --project-name x_earn x_earn`
2. Copy `lib/` and `pubspec.yaml` from this folder into the new `x_earn` folder (replace the existing ones). Delete `test/widget_test.dart`.
3. `flutter pub get`

## Android
`android/app/src/main/AndroidManifest.xml`, inside `<application>`:
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-3940256099942544~3347511713"/>
```
In `android/app/build.gradle(.kts)` set `minSdk` to 23 or higher.

## iOS
`ios/Runner/Info.plist`, inside the main `<dict>`:
```xml
<key>GADApplicationIdentifier</key>
<string>ca-app-pub-3940256099942544~1458002511</string>
```
In `ios/Podfile` set `platform :ios, '13.0'`.

## Run
`flutter run`

## Before publishing
Replace the test IDs with your own AdMob App IDs (manifest and Info.plist) and your rewarded ad unit IDs (`lib/ad_service.dart`).

## Build the APK without installing anything
Upload this whole folder (including `.github`) to a new GitHub repository, open the Actions tab, run "Build APK", then download `x-earn-apk` from the finished run.
