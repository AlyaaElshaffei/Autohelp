import 'package:auto_help/cubit/location/locationstate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class LocationCubit extends Cubit<LocationState> {
  LocationCubit() : super(LocationInitial());

  Future<void> getCurrentLocation() async {
    emit(LocationLoading());

    try {
      // 1) Check service
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(
          LocationError(
            'Open GPS services on your Phone',
            errorType: LocationErrorType.serviceDisabled,
          ),
        );
        return;
      }

      // 2) Permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(
            LocationError(
              ' Don\'t allow Access to get location',
              errorType: LocationErrorType.permissionDenied,
            ),
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        emit(
          LocationError(
            'Turn Your setting And Accept Access To get location',
            errorType: LocationErrorType.permissionPermanentlyDenied,
          ),
        );
        return;
      }

      // 3) Get coordinates
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );

      // 4) Convert to address (OpenStreetMap)
      String address = await _getAddressFromOSM(
        position.latitude,
        position.longitude,
      );

      // 5) Return success
      emit(
        LocationSuccess(
          address,
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      );
    } catch (e) {
      emit(
        LocationError(
          'Error getting location: $e',
          errorType: LocationErrorType.unknown,
        ),
      );
    }
  }

  // 🔥 تحويل الإحداثيات إلى عنوان باستخدام OpenStreetMap (Nominatim)
  Future<String> _getAddressFromOSM(double lat, double lon) async {
    final url =
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=$lat&lon=$lon&zoom=18&addressdetails=1';

    final response = await http.get(
      Uri.parse(url),
      headers: {
        'User-Agent': 'Flutter-App', // مطلوب لـ OSM
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["display_name"] ?? "Unavalabile Location";
    } else {
      return "Unavalabile Location";
    }
  }

  void reset() {
    emit(LocationInitial());
  }
}
