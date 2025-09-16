import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationProvider extends ChangeNotifier {
  double accuracy = 0.0;
  String locationLabel = '';

  /// Get current location
  Future<void> getCurrentLocation(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    // 1. Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showSnack(context, "Error", "Location services are disabled.");
      return;
    }

    // 2. Check permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showSnack(context, "Error", "Location permissions are denied.");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showSnack(
        context,
        "Error",
        "Location permissions are permanently denied.",
      );
      return;
    }

    // 3. Location settings
    LocationSettings locationSettings = const LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 0,
    );

    // 4. Get current position
    Position position = await Geolocator.getCurrentPosition(
      locationSettings: locationSettings,
    );

    accuracy = position.accuracy;
    // ✅ Reverse geocoding: convert lat/lng → place name
    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    if (placemarks.isNotEmpty) {
      final place = placemarks.first;
      locationLabel =
          "${place.locality}, ${place.administrativeArea}, ${place.country}";
    } else {
      locationLabel =
          "${position.latitude.toStringAsFixed(6)}, ${position.longitude.toStringAsFixed(6)}";
    }

    notifyListeners();
  }

  void _showSnack(BuildContext context, String title, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("$title: $message")));
  }
}
