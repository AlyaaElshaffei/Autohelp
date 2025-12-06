import 'dart:math';

import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/Screens/technican_details.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class TechniciansByServicePage extends StatelessWidget {
  final String serviceName;
  final double userLat;
  final double userLon;

  const TechniciansByServicePage({
    super.key,
    required this.serviceName,
    required this.userLat,
    required this.userLon,
  });
  double calculateDistance(lat1, lon1, lat2, lon2) {
    const R = 6371; // نصف قطر الأرض بالكيلومترات
    final dLat = (lat2 - lat1) * pi / 180;
    final dLon = (lon2 - lon1) * pi / 180;

    final a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1 * pi / 180) *
            cos(lat2 * pi / 180) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return R * c; // المسافة بالكيلومتر
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text("Technicians for $serviceName")),
      body: FutureBuilder(
        future: FirebaseFirestore.instance.collection("technicians").get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final allDocs = snapshot.data!.docs;

          // فلترة الفنيين اللي بيقدموا الخدمة
          final filteredTechs = allDocs.where((doc) {
            Map<String, dynamic> data = doc.data();
            List<dynamic> services = data["services"] ?? {};
            return services.contains(serviceName);
          }).toList();

          // حساب المسافات
          final techsWithDistance = filteredTechs.map((doc) {
            Map<String, dynamic> data = doc.data();
            Map<String, dynamic>? pos = data["position"];

            double techLat = pos?["lat"] ?? 0;
            double techLon = pos?["lon"] ?? 0;

            double distance = calculateDistance(
              userLat,
              userLon,
              techLat,
              techLon,
            );

            return {
              "id": doc.id,
              "name": data["name"],
              "phone": data["phone"],
              "lat": techLat,
              "lon": techLon,
              "distance": distance,
            };
          }).toList();

          // ترتيب الفنيين حسب المسافة
          techsWithDistance.sort(
            (a, b) => a["distance"].compareTo(b["distance"]),
          );

          return ListView.builder(
            itemCount: techsWithDistance.length,
            itemBuilder: (context, index) {
              final tech = techsWithDistance[index];

              return GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TechnicanDetails(
                      name: tech['name'],
                      techid: tech["id"],
                      phone: tech["phone"],
                      distance: tech["distance"].toStringAsFixed(2),
                    ),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.all(width * .06),
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(width * .06),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            "assets/png_images/image 1.png",
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tech["name"],
                                style: AppTextStyles.mtext_1lg(context),
                              ),
                              Text(
                                "Distance: ${tech["distance"].toStringAsFixed(2)} km",
                                style: AppTextStyles.rtext_1base(context),
                              ),
                            ],
                          ),
                          // Text(tech["phone"]),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
