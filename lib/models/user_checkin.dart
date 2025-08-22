import 'package:cloud_firestore/cloud_firestore.dart';

class UserCheckIn {
  final String userId;
  final String pointId;
  final DateTime checkInTime;
  final DateTime? checkOutTime;

  UserCheckIn({
    required this.userId,
    required this.pointId,
    required this.checkInTime,
    this.checkOutTime,
  });

  factory UserCheckIn.fromJson(Map<String, dynamic> json) {
    return UserCheckIn(
      userId: json['userId'] ?? '',
      pointId: json['pointId'] ?? '',
      checkInTime: (json['checkInTime'] as Timestamp).toDate(),
      checkOutTime: json['checkOutTime'] != null
          ? (json['checkOutTime'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'pointId': pointId,
      'checkInTime': checkInTime,
      'checkOutTime': checkOutTime,
    };
  }
}
