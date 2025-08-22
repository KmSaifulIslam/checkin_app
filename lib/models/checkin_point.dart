class CheckInPoint {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final double radius; // in meters

  CheckInPoint({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.radius,
  });

  factory CheckInPoint.fromJson(Map<String, dynamic> json, String id) {
    return CheckInPoint(
      id: id,
      name: json['name'] ?? '',
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      radius: (json['radius'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'lat': lat,
      'lng': lng,
      'radius': radius,
    };
  }
}
