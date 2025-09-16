// import 'dart:async';
// import 'dart:developer';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:deliveryboyapp/contants/theme.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_polyline_points/flutter_polyline_points.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// final polylineProvider = StateProvider<Map<PolylineId, Polyline>>((ref) => {});

// class MyGoogleMap extends ConsumerWidget {
//   final GeoPoint? selectedLocation;
//   MyGoogleMap({super.key, this.selectedLocation});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // final Completer<GoogleMapController> mapController = Completer<GoogleMapController>();
//     final customMarker = ref.watch(customMarkerProvider);
//     final locationAsyncValue = ref.watch(locationProvider);
//     final polylines = ref.watch(polylineProvider);
//     LatLng kerala = LatLng(10.850516, 76.271080);
//     return locationAsyncValue.when(
//       data: (currentPosition) {
//         Set<Marker> markers = {};

//         // Add current location marker
//         if (currentPosition != null) {
//           markers.add(
//             Marker(
//               markerId: MarkerId("currentLocation"),
//               icon: BitmapDescriptor.defaultMarkerWithHue(
//                   BitmapDescriptor.hueBlue),
//               position: currentPosition,
//               infoWindow: InfoWindow(title: "You are here"),
//             ),
//           );
//         }

//         // Add selected location marker
//         if (selectedLocation != null) {
//           LatLng reportedPlace =
//               LatLng(selectedLocation!.latitude, selectedLocation!.longitude);
//           markers.add(
//             Marker(
//               markerId: MarkerId("Reported Area"),
//               icon: customMarker.when(
//                 data: (icon) => icon,
//                 loading: () => BitmapDescriptor.defaultMarkerWithHue(
//                     BitmapDescriptor.hueOrange),
//                 error: (_, __) => BitmapDescriptor.defaultMarkerWithHue(
//                     BitmapDescriptor.hueRed),
//               ),
//               position: reportedPlace,
//               infoWindow: InfoWindow(title: "Reported Area"),
//             ),
//           );
//           generatePolylines(ref, currentPosition??kerala, reportedPlace);
//         }

//         return GoogleMap(
//             polylines: Set<Polyline>.of(polylines.values),
//             // onMapCreated: ((
//             //  GoogleMapController  controller)=>mapController.complete(controller)),
//             initialCameraPosition:
//                 CameraPosition(target: currentPosition ?? kerala, zoom: 13),
//             zoomGesturesEnabled: true,
//             markers: markers,
//             circles: {
//               if (currentPosition != null)
//                 Circle(
//                     circleId: CircleId("nearby_radius"),
//                     center: currentPosition,
//                     radius: 1000, // 1 km
//                     fillColor: Colors.yellow,
//                     strokeColor: Colors.yellow,
//                     strokeWidth: 1)
//             });
//       },
//       loading: () {
//         // loading just like gpay
//         // return Shimmer.fromColors(
//         //   baseColor: AppTheme.softPink,
//         //   highlightColor: AppTheme.backgroundColor,
//         //   child: Container(
//         //     color: AppTheme.softPink,
//         //     height: 200, // Set height
//         //     width: double.infinity, // Full width
//         //   ),
//         // );
//         return CircularProgressIndicator();
//       },
//       error: (error, stack) => Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text('Error: $error'),
//           ElevatedButton(
//             onPressed: () {
//               ref.invalidate(locationProvider); // Retry permission request
//             },
//             child: const Text('Retry'),
//           ),
//         ],
//       ),
//     );
//   }

//   final customMarkerProvider = FutureProvider<BitmapDescriptor>((ref) async {
//     return await BitmapDescriptor.asset(
//       const ImageConfiguration(size: Size(48, 48)),
//       'assets/images/road-sign.png.png',
//     );
//   });

//   void generatePolylines(WidgetRef ref, LatLng start, LatLng end) async {
//     List<LatLng> polylineCoordinates = await getPolylinePoints(start, end);
//     PolylineId id = PolylineId('poly');
//     Polyline polyline = Polyline(
//       polylineId: id,
//       color: AppTheme.primaryBlue,
//       points: polylineCoordinates,
//       width: 8,
//     );
//     ref.read(polylineProvider.notifier).state = {id: polyline};
//   }

//   Future<List<LatLng>> getPolylinePoints(LatLng start, LatLng end) async {
//     List<LatLng> polylineCoordinates = [];
//     PolylinePoints polylinePoints = PolylinePoints();
//     PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
//       googleApiKey: googleMapApiKey,
//       request: PolylineRequest(
//         origin: PointLatLng(start.latitude, start.longitude),
//         destination: PointLatLng(end.latitude, end.longitude),
//         mode: TravelMode.driving,
//       ),
//     );

//     if (result.points.isNotEmpty) {
//       result.points.forEach((point) {
//         polylineCoordinates.add(LatLng(point.latitude, point.longitude));
//       });
//     } else {
//       log('Error fetching polyline points');
//     }
//     return polylineCoordinates;
//   }
// }
