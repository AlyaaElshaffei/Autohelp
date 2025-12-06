// map_screen.dart
import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Screens/services.dart';
import 'package:auto_help/cubit/mcubit/mapcubit.dart';
import 'package:auto_help/cubit/mcubit/mstates.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatelessWidget {
  final MapController mapController;
  final String type;

  MapScreen({super.key, required this.mapController, required this.type});

  @override
  Widget build(BuildContext context) {
    // استخدمي Cubit الموجود مسبقًا في الـ context
    final mapCubit = context.read<MapCubit>();

    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        if (state is MapLoading || state is MapInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is MapError) {
          return Center(child: Text(state.message));
        }

        if (state is MapLoaded) {
          // تحريك الخريطة بعد بناء الـ widget
          WidgetsBinding.instance.addPostFrameCallback((_) {
            mapController.move(
              LatLng(
                state.currentLocation.latitude!,
                state.currentLocation.longitude!,
              ),
              15.0,
            );
          });

          return Stack(
            children: [
              FlutterMap(
                mapController: mapController,
                options: MapOptions(
                  initialCenter: LatLng(
                    state.currentLocation.latitude!,
                    state.currentLocation.longitude!,
                  ),
                  initialZoom: 15.0,
                  onTap: (tapPosition, point) {
                    mapCubit.addDestination(point);
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                    userAgentPackageName: "com.autohelp.app",
                  ),
                  MarkerLayer(markers: state.markers),
                  if (state.routePoints.isNotEmpty)
                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points: state.routePoints,
                          strokeWidth: 4.0,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                ],
              ),

              // زر الانتقال لموقع المستخدم
              Positioned(
                bottom: 90,
                right: 20,
                child: FloatingActionButton(
                  heroTag: 'my_location_btn',
                  onPressed: () {
                    mapCubit.moveToUser(mapController);
                  },
                  child: const Icon(Icons.my_location),
                ),
              ),

              // زر "Need Help"
              Positioned(
                bottom: 20,
                left: 20,
                child: type == "Customer"
                    ? FloatingActionButton.extended(
                        heroTag: 'need_help_btn',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => Services()),
                          );
                        },
                        label: Text(
                          "Need Help",
                          style: TextStyle(color: n500, fontSize: 19),
                        ),

                        backgroundColor: p500,
                      )
                    : Text(""),
              ),
            ],
          );
        }

        return const SizedBox();
      },
    );
  }
}
