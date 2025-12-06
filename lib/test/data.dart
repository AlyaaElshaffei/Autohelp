import 'package:latlong2/latlong.dart';

class Technician {
  final String name;
  final String service;
  final String imageUrl;
  final double rating;
  final double distance;
  final String status; // 'completed', 'in_progress', 'cancelled'

  Technician({
    required this.name,
    required this.service,
    required this.imageUrl,
    this.rating = 5.0,
    this.distance = 5.0,
    required this.status,
  });
}

// قائمة بيانات وهمية لـ Firestore
List<Technician> mockHistory = [
  Technician(
    name: "Adam Nohh",
    service: "Tire Replacement",
    imageUrl: "assets/png_images/man with background (1).png",
    distance: 5.0,
    status: 'completed',
  ),
  Technician(
    name: "Fadi Kareem",
    service: "General Car Inspection",
    imageUrl: "assets/png_images/man with background (1).png",
    distance: 4.4,
    status: 'cancelled',
  ),
  Technician(
    name: "Adam Nohh",
    service: "Tire Replacement",
    imageUrl: "assets/png_images/man with background (1).png",
    distance: 5.0,
    status: 'in_progress',
  ),
  Technician(
    name: "Ahmed Mohsen",
    service: "Tow truck driver",
    imageUrl: "assets/png_images/man with background (1).png",
    distance: 5.0,
    status: 'completed',
  ),
];

class TechnicianMarker {
  final LatLng point;
  final String name;
  final String service;
  final String imageUrl;
  final double distance;

  TechnicianMarker({
    required this.point,
    required this.name,
    required this.service,
    required this.imageUrl,
    this.distance = 5.0,
  });
}

// قائمة وهمية للفنيين على الخريطة (يجب استيراد LatLng من latlong2)

final List<TechnicianMarker> technicianMarkers = [
  TechnicianMarker(
    point: LatLng(36.2050, 37.1390),
    name: "Ahmed Mohsen",
    service: "Tow truck driver",
    imageUrl: "assets/png_images/man with background (1).png",
  ),
  TechnicianMarker(
    point: LatLng(36.1950, 37.1250),
    name: "Adam Nohh",
    service: "Tire Replacement",
    imageUrl: "assets/png_images/man with background (1).png",
  ),
];

class MessageItem {
  final String name;
  final String message;
  final String time;
  final String imageUrl;

  MessageItem({
    required this.name,
    required this.message,
    required this.time,
    required this.imageUrl,
  });
}

List<MessageItem> mockMessages = [
  MessageItem(
    name: "Khaled",
    message: "You: Thank you all",
    time: "5:30 PM",
    imageUrl: "assets/png_images/man with background (1).png",
  ),
  MessageItem(
    name: "Amr Ahmed",
    message: "You: Thank you all",
    time: "5:30 PM",
    imageUrl: "assets/png_images/man with background (1).png",
  ),
  MessageItem(
    name: "Amr Ahmed",
    message: "You: Thank you all",
    time: "5:30 PM",
    imageUrl: "assets/png_images/man with background (1).png",
  ),
];
