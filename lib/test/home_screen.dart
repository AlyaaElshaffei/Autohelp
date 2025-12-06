// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'dart:async';

// // *** يجب وضع مفتاح OpenRouteService API الخاص بك هنا ***
// const String ORS_API_KEY =
//     "eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6IjAxOTY4MWFkYjdlNjQ2YzI4Y2Y4MjE1YzJhNjg2YzM2IiwiaCI6Im11cm11cjY0In0=";

// // --- بيانات الفنيين مُعدَّلة لتكون قريبة من الزقازيق (30.5833, 31.5000) ---
// class TechnicianMarker {
//   final LatLng point;
//   final String name;
//   final String service;
//   final String imageUrl;
//   final double distance;

//   TechnicianMarker({
//     required this.point,
//     required this.name,
//     required this.service,
//     required this.imageUrl,
//     this.distance = 5.0,
//   });
// }

// // قائمة الفنيين بإحداثيات قريبة من الزقازيق
// final List<TechnicianMarker> technicianMarkers = [
//   TechnicianMarker(
//     point: LatLng(30.5900, 31.5100), // شمال شرق الزقازيق
//     name: "Ahmed Mohsen",
//     service: "Tow truck driver",
//     imageUrl: "assets/png_images/man with background (1).png",
//   ),
//   TechnicianMarker(
//     point: LatLng(30.5750, 31.4950), // جنوب غرب الزقازيق
//     name: "Adam Nohh",
//     service: "Tire Replacement",
//     imageUrl: "assets/png_images/man with background (1).png",
//   ),
// ];
// // --- نهاية تعديل بيانات الفنيين ---

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   // الموقع الافتراضي للمستخدم الآن هو مركز الزقازيق
//   LatLng _currentLocation = LatLng(30.5833, 31.5000);
//   final MapController _mapController = MapController();
//   String _locationName = "Loading location...";

//   final TechnicianMarker nearestTechnician = technicianMarkers[0];

//   @override
//   void initState() {
//     super.initState();
//     _determinePosition();
//   }

//   // دالة جلب الموقع الفعلي (من geolocator)
//   Future<void> _determinePosition() async {
//     // ... (كود التحقق من تصاريح الموقع كما هو)
//     bool serviceEnabled;
//     LocationPermission permission;

//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       setState(() {
//         _locationName = "Location services disabled.";
//       });
//       return Future.error('Location services are disabled.');
//     }

//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         setState(() {
//           _locationName = "Location permissions denied";
//         });
//         return Future.error('Location permissions are denied');
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       setState(() {
//         _locationName = "Location permissions permanently denied";
//       });
//       return Future.error('Location permissions are permanently denied');
//     }

//     Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );

//     setState(() {
//       _currentLocation = LatLng(position.latitude, position.longitude);
//       _locationName = "Your current location";
//     });

//     _mapController.move(_currentLocation, 14.0);
//   }

//   // دالة حساب المسافة الحقيقية (المُحسَّنة لمعالجة الأخطاء)
//   Future<double> getDistanceUsingORS(LatLng start, LatLng end) async {
//     if (ORS_API_KEY == "ضــــع مفتاح ORS API الحقيقي الخاص بك هنا") {
//       return 5.0;
//     }

//     final String startCoords = '${start.longitude},${start.latitude}';
//     final String endCoords = '${end.longitude},${end.latitude}';

//     final String url =
//         'https://api.openrouteservice.org/v2/directions/driving-car'
//         '?api_key=$ORS_API_KEY'
//         '&start=$startCoords'
//         '&end=$endCoords';

//     try {
//       final response = await http.get(Uri.parse(url));
//       final data = json.decode(utf8.decode(response.bodyBytes));

//       if (response.statusCode == 200) {
//         if (data.containsKey('routes') && data['routes'].isNotEmpty) {
//           final double distanceInMeters =
//               data['routes'][0]['summary']['distance'];
//           return (distanceInMeters / 1000.0);
//         } else {
//           print('ORS Logic Error: Routes array is empty.');
//           return nearestTechnician.distance;
//         }
//       } else {
//         if (data.containsKey('error')) {
//           print('ORS API Detailed Error: ${data['error']['message']}');
//         }
//         print('ORS API Error: ${response.statusCode}');
//         return nearestTechnician.distance;
//       }
//     } catch (e) {
//       print('ORS Catch Error (Network/Parsing): $e');
//       return nearestTechnician.distance;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // 1. FlutterMap Widget
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//               initialCenter: _currentLocation, // سيبدأ في الزقازيق
//               initialZoom: 14.0,
//             ),
//             children: [
//               TileLayer(
//                 urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
//                 userAgentPackageName: 'com.example.app',
//               ),
//               MarkerLayer(
//                 markers: [
//                   // علامة موقع المستخدم
//                   Marker(
//                     point: _currentLocation,
//                     width: 80,
//                     height: 80,
//                     child: const Icon(
//                       Icons.location_on,
//                       color: Colors.blue,
//                       size: 40,
//                     ),
//                   ),
//                   // علامات الفنيين (الآن في الزقازيق)
//                   ...technicianMarkers
//                       .map(
//                         (tech) => Marker(
//                           point: tech.point,
//                           width: 50,
//                           height: 50,
//                           child: const Icon(
//                             Icons.location_on,
//                             color: Colors.red,
//                             size: 40,
//                           ),
//                         ),
//                       )
//                       .toList(),
//                 ],
//               ),
//             ],
//           ),

//           // 2. شريط الموقع العلوي
//           Positioned(
//             top: 50,
//             left: 20,
//             child: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.8),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Text(
//                 "You're in: $_locationName ❤️",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//           ),

//           // 3. زر المساعدة
//           Positioned(
//             bottom: 200,
//             left: 20,
//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 30,
//                   vertical: 15,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//               ),
//               child: const Text(
//                 "Need Help",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),

//           // 4. بطاقة الفني القريب
//           Positioned(
//             bottom: 80,
//             left: 20,
//             right: 20,
//             child: FutureBuilder<double>(
//               future: getDistanceUsingORS(
//                 _currentLocation,
//                 nearestTechnician.point,
//               ),
//               builder: (context, snapshot) {
//                 final distance = snapshot.data ?? 5.0;

//                 return Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(15),
//                     boxShadow: [
//                       BoxShadow(color: Colors.black12, blurRadius: 5),
//                     ],
//                   ),
//                   child: Row(
//                     children: [
//                       CircleAvatar(
//                         radius: 35,
//                         backgroundImage: AssetImage(nearestTechnician.imageUrl),
//                       ),
//                       const SizedBox(width: 15),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             nearestTechnician.name,
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                             ),
//                           ),
//                           Text(
//                             nearestTechnician.service,
//                             style: const TextStyle(color: Colors.grey),
//                           ),
//                           Row(
//                             children: [
//                               Text(
//                                 "${distance.toStringAsFixed(1)}km",
//                                 style: const TextStyle(color: Colors.orange),
//                               ),
//                               const SizedBox(width: 5),
//                               const Icon(
//                                 Icons.star,
//                                 color: Colors.orange,
//                                 size: 14,
//                               ),
//                               const Text(
//                                 "5",
//                                 style: TextStyle(color: Colors.orange),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
