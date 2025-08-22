import 'package:flutter/material.dart';
import '../models/checkin_point.dart';
import '../repositories/checkin_repository.dart';
import '../repositories/location_repository.dart';
import 'dart:async';

enum CheckInStatus { initial, checking, checkedIn, checkedOut }

class CheckInProvider extends ChangeNotifier {
  final CheckInRepository checkInRepository;
  final LocationRepository locationRepository;

  CheckInStatus status = CheckInStatus.initial;
  StreamSubscription? _locationSub;

  CheckInProvider(this.checkInRepository, this.locationRepository);

  void startTracking(CheckInPoint point) {
    status = CheckInStatus.checking;
    notifyListeners();

    _locationSub?.cancel();
    _locationSub = locationRepository.locationStream.listen((position) async {
      final inside = locationRepository.isWithinRadius(
        position.latitude,
        position.longitude,
        point.lat,
        point.lng,
        point.radius,
      );

      if (inside) {
        await checkInRepository.checkIn(point.id);
        status = CheckInStatus.checkedIn;
      } else {
        await checkInRepository.checkOut(point.id);
        status = CheckInStatus.checkedOut;
      }

      notifyListeners();
    });
  }

  void stopTracking() {
    _locationSub?.cancel();
    status = CheckInStatus.initial;
    notifyListeners();
  }

  @override
  void dispose() {
    _locationSub?.cancel();
    super.dispose();
  }
}
