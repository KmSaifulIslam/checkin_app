import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Collection of check-in points
  CollectionReference get pointsCollection => _firestore.collection('points1');

  /// Get a specific point document reference
  DocumentReference pointDoc(String pointId) => pointsCollection.doc(pointId);

  /// Get the check-ins collection for a specific point
  CollectionReference checkinsCollection(String pointId) =>
      pointsCollection.doc(pointId).collection('checkins');
}
