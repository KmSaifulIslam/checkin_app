import 'dart:async';
import 'package:flutter/material.dart';
import '../repositories/checkin_repository.dart';

class LiveCountProvider extends ChangeNotifier {
  final CheckInRepository checkInRepository;

  StreamSubscription<int>? _countSub;
  int _count = 0;

  int get count => _count;

  LiveCountProvider(this.checkInRepository);

  void startListening(String pointId) {
    _countSub?.cancel();

    _countSub = checkInRepository.liveCheckInCount(pointId).listen((newCount) {
      _count = newCount;
      notifyListeners();
    });
  }

  void stopListening() {
    _countSub?.cancel();
    _count = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _countSub?.cancel();
    super.dispose();
  }
}
