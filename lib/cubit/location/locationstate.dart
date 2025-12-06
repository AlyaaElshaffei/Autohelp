enum LocationErrorType {
  permissionDenied,
  permissionPermanentlyDenied,
  serviceDisabled,
  unknown,
}

abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationSuccess extends LocationState {
  final String address;
  final double latitude;
  final double longitude;

  LocationSuccess(
    this.address, {
    required this.latitude,
    required this.longitude,
  });
}

class LocationError extends LocationState {
  final String message;
  final LocationErrorType errorType;

  LocationError(this.message, {required this.errorType});
}
