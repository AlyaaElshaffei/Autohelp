import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

abstract class MapState {}

class MapInitial extends MapState {}

class MapLoading extends MapState {}

class MapLoaded extends MapState {
  final LocationData currentLocation;
  final List<Marker> markers;
  final List<LatLng> routePoints;

  MapLoaded({
    required this.currentLocation,
    required this.markers,
    required this.routePoints,
  });
}

class MapError extends MapState {
  final String message;
  MapError(this.message);
}

class AddressInitial extends MapState {}

class AddressLoading extends MapState {}

class AddressLoaded extends MapState {
  final String address;
  AddressLoaded(this.address);
}

class AddressError extends MapState {
  final String message;
  AddressError(this.message);
}
