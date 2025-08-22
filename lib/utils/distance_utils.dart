import 'dart:math';

double calculateDistance(
    double lat1, double lng1, double lat2, double lng2) {
  const earthRadius = 6371000;
  final dLat = _degreesToRadians(lat2 - lat1);
  final dLng = _degreesToRadians(lng2 - lng1);

  final a = sin(dLat / 2) * sin(dLat / 2) +
      cos(_degreesToRadians(lat1)) *
          cos(_degreesToRadians(lat2)) *
          sin(dLng / 2) *
          sin(dLng / 2);

  final c = 2 * atan2(sqrt(a), sqrt(1 - a));
  return earthRadius * c;
}

double _degreesToRadians(double degrees) {
  return degrees * pi / 180;
}

bool isWithinRadius(
    double userLat, double userLng, double pointLat, double pointLng, double radius) {
  final distance = calculateDistance(userLat, userLng, pointLat, pointLng);
  return distance <= radius;
}
