# SmartPolice Maps for Flutter
[![platform](https://img.shields.io/badge/platform-flutter-45d2fd.svg)](https://flutter.dev/)
[![pub package](https://img.shields.io/pub/v/smartpolice_maps.svg)](https://pub.dev/packages/smartpolice_maps)

A Flutter plugin that provides a [SmartPolice Maps](https://map-smartpolice.map4d.vn/) widget.

## Requires

- Flutter 3.44.8 and Dart 3.12.0 or later.
- Smart Police Access Key, get at <https://map-smartpolice.map4d.vn/developer/key>

### Android

- Android SDK 21 or higher

Set `minSdkVersion` in `android/app/build.gradle`

```gradle
android {
    defaultConfig {
        minSdkVersion 21
    }
}
```

### iOS

- iOS 13.0 or later

Swift Package Manager is enabled by default. Build the app to migrate its Xcode project. See the [Flutter SwiftPM integration guide](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers).

## Require API key

The API key is a unique identifier that authenticates requests associated with your project for usage and billing purposes. You must have at least one API key associated with your project.

### Android

Provide access key from `android/app/src/main/AndroidManifest.xml`

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application>
        <meta-data
            android:name="vn.map4d.map.ACCESS_KEY"
            android:value="YOUR_KEY_HERE"/>
    </application>
</manifest>
```

- *Replace `YOUR_KEY_HERE` by your access key*

### iOS

Provide access key from `ios/Runner/Info.plist`

```xml
<key>Map4dMapAccessKey</key>
<string>YOUR_KEY_HERE</string>
```
- *Replace `YOUR_KEY_HERE` by your access key*

## Simple Usage

```dart
import 'package:flutter/material.dart';
import 'package:smartpolice_maps/smartpolice_maps.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartPolice Map',
      home: MFMapView(),
    );
  }
}
```

## Documents

- API Reference: <https://pub.dev/documentation/smartpolice_maps/latest/>
