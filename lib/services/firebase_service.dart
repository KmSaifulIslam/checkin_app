import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get pointsCollection => _firestore.collection('points');

  DocumentReference pointDoc(String pointId) => pointsCollection.doc(pointId);

  CollectionReference checkinsCollection(String pointId) =>
      pointsCollection.doc(pointId).collection('checkins');
}
