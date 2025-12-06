class Technician {
  final String name;
  final String service;
  final double rating;
  final double distance;
  final String status; // 'completed', 'in_progress', 'cancelled'

  Technician({
    required this.name,
    required this.service,
    this.rating = 0.0,
    required this.distance,
    required this.status,
  });
}
