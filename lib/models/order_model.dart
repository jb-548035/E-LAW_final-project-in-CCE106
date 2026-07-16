import 'package:cloud_firestore/cloud_firestore.dart';
import 'cart_item_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final String userName;
  final List<CartItemModel> items;
  final double totalAmount;
  final int loyaltyPointsEarned;
  final String
  status; // "pending", "ready_for_pickup", "completed", "cancelled"
  final String pickupStore;
  final String pickupLocation;
  final DateTime orderDate;
  final DateTime updatedAt;
  final String? notes;

  OrderModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.items,
    required this.totalAmount,
    required this.loyaltyPointsEarned,
    required this.status,
    required this.pickupStore,
    required this.pickupLocation,
    required this.orderDate,
    required this.updatedAt,
    this.notes,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'userName': userName,
    'items': items.map((item) => item.toJson()).toList(),
    'totalAmount': totalAmount,
    'loyaltyPointsEarned': loyaltyPointsEarned,
    'status': status,
    'pickupStore': pickupStore,
    'pickupLocation': pickupLocation,
    'orderDate': Timestamp.fromDate(orderDate),
    'updatedAt': Timestamp.fromDate(updatedAt),
    'notes': notes,
  };

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    id: json['id'] ?? '',
    userId: json['userId'] ?? '',
    userName: json['userName'] ?? '',
    items: (json['items'] as List? ?? [])
        .map((item) => CartItemModel.fromJson(item as Map<String, dynamic>))
        .toList(),
    totalAmount: (json['totalAmount'] ?? 0.0).toDouble(),
    loyaltyPointsEarned: (json['loyaltyPointsEarned'] ?? 0).toInt(),
    status: json['status'] ?? 'pending',
    pickupStore: json['pickupStore'] ?? '',
    pickupLocation: json['pickupLocation'] ?? '',
    orderDate: json['orderDate'] != null
        ? (json['orderDate'] as Timestamp).toDate()
        : DateTime.now(),
    updatedAt: json['updatedAt'] != null
        ? (json['updatedAt'] as Timestamp).toDate()
        : DateTime.now(),
    notes: json['notes'],
  );

  OrderModel copyWith({
    String? id,
    String? userId,
    String? userName,
    List<CartItemModel>? items,
    double? totalAmount,
    int? loyaltyPointsEarned,
    String? status,
    String? pickupStore,
    String? pickupLocation,
    DateTime? orderDate,
    DateTime? updatedAt,
    String? notes,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      loyaltyPointsEarned: loyaltyPointsEarned ?? this.loyaltyPointsEarned,
      status: status ?? this.status,
      pickupStore: pickupStore ?? this.pickupStore,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      orderDate: orderDate ?? this.orderDate,
      updatedAt: updatedAt ?? this.updatedAt,
      notes: notes ?? this.notes,
    );
  }
}
