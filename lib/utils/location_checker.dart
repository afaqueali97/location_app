import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/location_model.dart';
import 'common_code.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class LocationChecker{
  static final LocationChecker _instance = LocationChecker._privateConstructor();
  LocationChecker._privateConstructor();

  factory LocationChecker(){
    return _instance;
  }


  Future<void> requestPermission() async {
    PermissionStatus permissionStatus = await Permission.location.status;
    if (!permissionStatus.isGranted) {
      await Permission.location.request();
    }
  }

  Future<LocationModel> currentLocation() async {
    await requestPermission();
    final GeolocatorPlatform geoLocatorPlatform = GeolocatorPlatform.instance;
    if (await Permission.location.status.isGranted) {
      Position currentPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      LocationModel locationModel = LocationModel(currentPosition.latitude, currentPosition.longitude);
      return locationModel;
    } else {
      CommonCode().showToast(message: "You have denied the Location permission.\n Please allow it.");
      LocationPermission permissionStatus = await geoLocatorPlatform.requestPermission();
      if (permissionStatus == LocationPermission.deniedForever) {
        await openAppSettings();
      }
      return LocationModel(0.0, 0.0);
    }
  }
}