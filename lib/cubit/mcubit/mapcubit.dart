// map_cubit.dart
import 'dart:convert';
import 'package:auto_help/cubit/mcubit/mstates.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;

class MapCubit extends Cubit<MapState> {
  final String orsApiKey =
      'eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6IjAxOTY4MWFkYjdlNjQ2YzI4Y2Y4MjE1YzJhNjg2YzM2IiwiaCI6Im11cm11cjY0In0=';
  final Location _locationService = Location();

  LatLng? lastDestination; // لتخزين آخر وجهة

  MapCubit() : super(MapInitial()) {
    getCurrentLocation();
  }

  /// الحصول على موقع المستخدم الحالي ومتابعة التحديثات
  Future<void> getCurrentLocation() async {
    emit(MapLoading());
    try {
      final userLocation = await _locationService.getLocation();

      final userMarker = Marker(
        point: LatLng(userLocation.latitude!, userLocation.longitude!),
        width: 60,
        height: 60,
        child: const Icon(
          Icons.person_pin_circle,
          color: Colors.blue,
          size: 50,
        ),
      );

      emit(
        MapLoaded(
          currentLocation: userLocation,
          markers: [userMarker],
          routePoints: [],
        ),
      );

      // متابعة التحديثات
      _locationService.onLocationChanged.listen((newLocation) {
        if (!isClosed) {
          // ✅ هنا
          if (state is MapLoaded) {
            final current = state as MapLoaded;

            final updatedUserMarker = Marker(
              point: LatLng(newLocation.latitude!, newLocation.longitude!),
              width: 60,
              height: 60,
              child: const Icon(
                Icons.person_pin_circle,
                color: Colors.blue,
                size: 50,
              ),
            );

            final markers = [
              updatedUserMarker,
              if (lastDestination != null)
                Marker(
                  point: lastDestination!,
                  width: 60,
                  height: 60,
                  child: const Icon(
                    Icons.location_on_outlined,
                    color: Colors.red,
                    size: 50,
                  ),
                ),
            ];

            emit(
              MapLoaded(
                currentLocation: newLocation,
                markers: markers,
                routePoints: current.routePoints,
              ),
            );
          }
        }
      });
    } catch (e) {
      emit(MapError('Failed to get location'));
    }
  }

  /// إضافة وجهة جديدة (ماركر أحمر واحد فقط)
  Future<void> addDestination(LatLng point) async {
    if (state is MapLoaded) {
      final current = state as MapLoaded;

      lastDestination = point; // تحديث الوجهة الأخيرة

      final blueMarker = current.markers.firstWhere(
        (m) => m.child is Icon && (m.child as Icon).color == Colors.blue,
      );

      final redMarker = Marker(
        point: point,
        width: 60,
        height: 60,
        child: const Icon(
          Icons.location_on_outlined,
          color: Colors.red,
          size: 50,
        ),
      );

      emit(
        MapLoaded(
          currentLocation: current.currentLocation,
          markers: [blueMarker, redMarker],
          routePoints: [],
        ),
      );

      await getRoute(point);
    }
  }

  /// جلب المسار بين المستخدم والوجهة من OpenRouteService
  Future<void> getRoute(LatLng destination) async {
    if (state is MapLoaded) {
      final current = state as MapLoaded;

      final start = LatLng(
        current.currentLocation.latitude!,
        current.currentLocation.longitude!,
      );

      final response = await http.get(
        Uri.parse(
          'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$orsApiKey&start=${start.longitude},${start.latitude}&end=${destination.longitude},${destination.latitude}',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List coords = data['features'][0]['geometry']['coordinates'];

        final routePoints = coords
            .map<LatLng>((c) => LatLng(c[1], c[0]))
            .toList();

        final blueMarker = current.markers.firstWhere(
          (m) => m.child is Icon && (m.child as Icon).color == Colors.blue,
        );

        final redMarker = Marker(
          point: lastDestination!,
          width: 60,
          height: 60,
          child: const Icon(
            Icons.location_on_outlined,
            color: Colors.red,
            size: 50,
          ),
        );

        emit(
          MapLoaded(
            currentLocation: current.currentLocation,
            markers: [blueMarker, redMarker],
            routePoints: routePoints,
          ),
        );
      } else {
        emit(MapError('Failed to fetch route'));
      }
    }
  }

  /// تحريك الخريطة لموقع المستخدم
  void moveToUser(MapController mapController) {
    if (state is MapLoaded) {
      final current = state as MapLoaded;
      mapController.move(
        LatLng(
          current.currentLocation.latitude!,
          current.currentLocation.longitude!,
        ),
        15.0,
      );
    }
  }

  /// إرجاع العنوان كنص من الإحداثيات
  Future<String> getAddressFromLatLng(double lat, double lon) async {
    final url = Uri.parse(
      "https://api.openrouteservice.org/geocode/reverse?"
      "api_key=$orsApiKey&point.lon=$lon&point.lat=$lat",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        final features = data["features"];
        if (features != null && features.isNotEmpty) {
          final props = features[0]["properties"];
          return props["label"] ?? "Unknown location";
        } else {
          return "No address found";
        }
      } else {
        return "Failed to fetch address";
      }
    } catch (e) {
      return "Error: $e";
    }
  }

  Future<void> fetchAddress(double lat, double lon) async {
    emit(AddressLoading());

    final url = Uri.parse(
      "https://api.openrouteservice.org/geocode/reverse?"
      "api_key=$orsApiKey&point.lon=$lon&point.lat=$lat",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final features = data["features"];

        if (features != null && features.isNotEmpty) {
          final address =
              features[0]["properties"]["label"] ?? "Unknown location";
          emit(AddressLoaded(address));
        } else {
          emit(AddressError("No address found"));
        }
      } else {
        emit(AddressError("Failed to fetch address"));
      }
    } catch (e) {
      emit(AddressError("Error: $e"));
    }
  }
}

// alyaaelshaffeimansour@gmail.com
