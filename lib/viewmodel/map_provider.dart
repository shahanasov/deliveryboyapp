import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

class MapProvider with ChangeNotifier {
  LatLng? currentPosition;
  Set<Marker> markers = {};
  Map<PolylineId, Polyline> polylines = {};

  final String googleApiKey = "AIzaSyD6SNQM5xXMN5H0Wne41tiDTElXyrexRKE";

  Future<void> setCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location service is enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      log("Location services are disabled.");
      return;
    }

    // Check permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        log("Location permissions are denied");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      log("Location permissions are permanently denied.");
      return;
    }

    // Get current position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    currentPosition = LatLng(position.latitude, position.longitude);

    _addMarker(currentPosition!, "Current Location", BitmapDescriptor.hueBlue);

    notifyListeners();
  }

  /// Load all available locations from Firestore
  Future<void> loadLocations() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("locations")
        .get();
    for (var doc in snapshot.docs) {
      GeoPoint gp = doc["geoPoint"];
      LatLng pos = LatLng(gp.latitude, gp.longitude);

      markers.add(
        Marker(
          markerId: MarkerId(doc.id),
          position: pos,
          infoWindow: InfoWindow(title: doc["name"] ?? "Reported Place"),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueOrange,
          ),
        ),
      );
    }
    notifyListeners();
  }

  /// Draw route from current location to selected location
  Future<void> generateRoute(LatLng destination) async {
    if (currentPosition == null) return;

    List<LatLng> polylineCoordinates = [];
    PolylinePoints polylinePoints = PolylinePoints(
      apiKey: "AIzaSyD6SNQM5xXMN5H0Wne41tiDTElXyrexRKE",
    );
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      // googleApiKey: googleApiKey,
      request: PolylineRequest(
        origin: PointLatLng(
          currentPosition!.latitude,
          currentPosition!.longitude,
        ),
        destination: PointLatLng(destination.latitude, destination.longitude),
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      polylineCoordinates = result.points
          .map((p) => LatLng(p.latitude, p.longitude))
          .toList();

      PolylineId id = PolylineId("route");
      polylines[id] = Polyline(
        polylineId: id,
        color: Colors.blue,
        points: polylineCoordinates,
        width: 6,
      );
      notifyListeners();
    } else {
      log("Error fetching polyline points");
    }
  }

  /// Add a marker helper
  void _addMarker(LatLng pos, String title, double hue) {
    markers.add(
      Marker(
        markerId: MarkerId(title),
        position: pos,
        icon: BitmapDescriptor.defaultMarkerWithHue(hue),
        infoWindow: InfoWindow(title: title),
      ),
    );
  }
}
