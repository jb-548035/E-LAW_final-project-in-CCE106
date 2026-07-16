import 'package:cloud_firestore/cloud_firestore.dart';

class LoyaltyTransactionModel {
  final String id;
  final String userId;
  final String? orderId;
  final int pointsChanged;
  final int pointsBalance;
  final String type; // "earned", "redeemed", "expired"
  final String description;
  final DateTime createdAt;

  LoyaltyTransactionModel({
    required this.id,
    required this.userId,
    this.orderId,
    required this.pointsChanged,
    required this.pointsBalance,
    required this.type,
    required this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'orderId': orderId,
    'pointsChanged': pointsChanged,
    'pointsBalance': pointsBalance,
    'type': type,
    'description': description,
    'createdAt': Timestamp.fromDate(createdAt),
  };

  factory LoyaltyTransactionModel.fromJson(Map<String, dynamic> json) =>
      LoyaltyTransactionModel(
        id: json['id'],
        userId: json['userId'],
        orderId: json['orderId'],
        pointsChanged: json['pointsChanged'],
        pointsBalance: json['pointsBalance'],
        type: json['type'],
        description: json['description'],
        createdAt: (json['createdAt'] as Timestamp).toDate(),
      );
}
