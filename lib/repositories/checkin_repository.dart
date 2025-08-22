import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';

class CheckInRepository {
  final FirebaseService _firebaseService;

  CheckInRepository(this._firebaseService);

  Future<void> createPoint(String id, double lat, double lng, double radius) async {
    final pointRef = _firebaseService.pointsCollection.doc(id);
    await pointRef.set({
      'lat': lat,
      'lng': lng,
      'radius': radius,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> checkIn(String pointId, {String? userId}) async {
    final userDoc = _firebaseService.pointsCollection
        .doc(pointId)
        .collection('checkins')
        .doc(userId);

    await userDoc.set({
      'checkInTime': FieldValue.serverTimestamp(),
      'checkOutTime': null,
    }, SetOptions(merge: true));
  }

  Future<void> checkOut(String pointId, {String? userId}) async {
    final userDoc = _firebaseService.pointsCollection
        .doc(pointId)
        .collection('checkins')
        .doc(userId);

    await userDoc.update({
      'checkOutTime': FieldValue.serverTimestamp(),
    });
  }

  Stream<int> liveCheckInCount(String pointId) {
    final checkinsRef = _firebaseService.pointsCollection
        .doc(pointId)
        .collection('checkins');

    return checkinsRef.snapshots().map((snapshot) {
      int count = snapshot.docs.where((doc) => doc['checkOutTime'] == null).length;
      return count;
    });
  }
}
