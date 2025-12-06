import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Screens/filter_services.dart';
import 'package:auto_help/cubit/mcubit/mapcubit.dart';
import 'package:auto_help/cubit/mcubit/mstates.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Services extends StatelessWidget {
  Services({super.key});

  final List<Map<String, String>> items = const [
    {
      "image":
          "assets/png_images/Gemini_Generated_Image_rkrrdrrkrrdrrkrr 1.png",
      "title": "Tire Change",
    },
    {"image": "assets/png_images/3.png", "title": "Oil & Fluid Refill"},
    {"image": "assets/png_images/4.png", "title": "Fuel Delivery"},
    {"image": "assets/png_images/Intersect.png", "title": "On-Site Mechanic"},
    {"image": "assets/png_images/5.png", "title": "Battery Jump Start"},
    {"image": "assets/png_images/6.png", "title": "Winch Service"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text("Services"),
      ),

      body: BlocBuilder<MapCubit, MapState>(
        builder: (context, state) {
          double? userLat;
          double? userLon;

          if (state is MapLoaded) {
            userLat = state.currentLocation.latitude;
            userLon = state.currentLocation.longitude;
          }

          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final item = items[index];

                return GestureDetector(
                  onTap: () {
                    if (userLat == null || userLon == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Location not loaded yet"),
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TechniciansByServicePage(
                          serviceName: item["title"]!,
                          userLat: userLat!,
                          userLon: userLon!,
                        ),
                      ),
                    );
                  },

                  child: Container(
                    decoration: BoxDecoration(
                      color: n500,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 5),
                      ],
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 30),
                        SizedBox(
                          height: 100,
                          width: 100,
                          child: Image.asset(item["image"]!, fit: BoxFit.cover),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            item["title"]!,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
