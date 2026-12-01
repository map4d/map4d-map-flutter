## Next

## 3.2.0

* [iOS] Add Swift Package Manager support
* Require Flutter 3.44.8, Dart 3.12.0, and iOS 13.0 or later.

## 3.1.0

* Upgrade Map4dMap SDK

## 3.0.3

* [Android] Remove deprecated source for Android Platform

## 3.0.2

* [Android] Use Map4dMap SDK v3.2.+ (>=3.2.7)

## 3.0.1

* [Android] Support AGP v8

## 3.0.0

Changed the approach to 3D mode.
Instead of requiring the 3D map type to render 3D objects, developers can now manually enable or disable 3D buildings via the `buildingsEnabled` property.
This feature is supported on both `roadmap` and `hybrid` map types, allowing full customization of the map style even when 3D rendering is enabled.

* Support set map style by `style` property of the `MFMapView` widget
* Add `hybrid` map type
* Support update camera with custom padding
* Bugs fixed

### Breaking changes

* The map type `raster`, `map3D` has been removed
* The `enable3DMode` method has been removed from `MFMapViewController`. 3D buildings can now be shown using the `buildingsEnabled` property of the `MFMapView` widget
* The `onModeChange` callback has been removed from the `MFMapView` widget

## 1.0.0

* Initial release
