import 'camera.dart';
import 'location.dart';
import 'data_source_feature.dart';

/// Callback that receives updates to the camera position.
/// This is used in [MFMapView.onCameraMove].
typedef MFCameraPositionCallback = void Function(MFCameraPosition position);

typedef MFLatLngCallback = void Function(MFLatLng coordinate);

typedef MFMapPOICallback = void Function(
    String placeId, String name, MFLatLng location);

typedef MFMapBuildingCallback = void Function(
    String buildingId, String name, MFLatLng location);

typedef MFMapPlaceCallback = void Function(String name, MFLatLng location);

typedef MFDirectionsCallback = void Function(int routeIndex);

typedef MFDataSourceFeatureCallback = void Function(
    MFDataSourceFeature feature, MFLatLng location);
