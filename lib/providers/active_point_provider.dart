import 'package:flutter/material.dart';
import '../models/checkin_point.dart';
import '../repositories/checkin_repository.dart';

class ActivePointProvider extends ChangeNotifier {
  CheckInPoint? _activePoint;
  final CheckInRepository _repository;

  ActivePointProvider(this._repository);

  CheckInPoint? get activePoint => _activePoint;
  bool get hasActivePoint => _activePoint != null;

  Future<void> setActivePoint(CheckInPoint point) async {
    _activePoint = point;

    await _repository.createPoint(
      point.id,
      point.lat,
      point.lng,
      point.radius,
    );

    notifyListeners();
  }

  void clearActivePoint() {
    _activePoint = null;
    notifyListeners();
  }
}
