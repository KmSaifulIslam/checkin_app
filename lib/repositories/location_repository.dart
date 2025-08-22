import 'dart:async';
import 'package:geolocator/geolocator.dart';

class LocationRepository {
  StreamController<Position> _positionController = StreamController.broadcast();

  LocationRepository() {
    _init();
  }

  Stream<Position> get locationStream => _positionController.stream;

  void _init() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permissions are permanently denied.");
    }

    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5, // minimum 5 meters change
      ),
    ).listen((position) {
      _positionController.add(position);
    });
  }

  bool isWithinRadius(
      double userLat,
      double userLng,
      double pointLat,
      double pointLng,
      double radiusInMeters,
      ) {
    double distance = Geolocator.distanceBetween(userLat, userLng, pointLat, pointLng);
    return distance <= radiusInMeters;
  }

  void dispose() {
    _positionController.close();
  }
}
