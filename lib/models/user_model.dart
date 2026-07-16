import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String fullName;
  final String phoneNumber;
  final String address;
  final DateTime birthday;
  final String gender;
  final String role;
  final int loyaltyPoints;
  final double totalSpent;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isEmailVerified;
  final String? profileImageUrl;
  final DateTime? lastActivityAt; // Used for 12-month loyalty expiry rule

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.address,
    required this.birthday,
    required this.gender,
    required this.role,
    this.loyaltyPoints = 0,
    this.totalSpent = 0.0,
    required this.createdAt,
    required this.updatedAt,
    this.isEmailVerified = false,
    this.profileImageUrl,
    this.lastActivityAt,
  });

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'fullName': fullName,
    'phoneNumber': phoneNumber,
    'address': address,
    'birthday': Timestamp.fromDate(birthday),
    'gender': gender,
    'role': role,
    'loyaltyPoints': loyaltyPoints,
    'totalSpent': totalSpent,
    'createdAt': Timestamp.fromDate(createdAt),
    'updatedAt': Timestamp.fromDate(updatedAt),
    'isEmailVerified': isEmailVerified,
    'profileImageUrl': profileImageUrl,
    'lastActivityAt': lastActivityAt != null
        ? Timestamp.fromDate(lastActivityAt!)
        : null,
  };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    uid: json['uid'] ?? '',
    email: json['email'] ?? '',
    fullName: json['fullName'] ?? '',
    phoneNumber: json['phoneNumber'] ?? '',
    address: json['address'] ?? '',
    birthday: json['birthday'] != null
        ? (json['birthday'] as Timestamp).toDate()
        : DateTime(2000),
    gender: json['gender'] ?? 'other',
    role: json['role'] ?? 'customer',
    loyaltyPoints: (json['loyaltyPoints'] ?? 0).toInt(),
    totalSpent: (json['totalSpent'] ?? 0.0).toDouble(),
    createdAt: json['createdAt'] != null
        ? (json['createdAt'] as Timestamp).toDate()
        : DateTime.now(),
    updatedAt: json['updatedAt'] != null
        ? (json['updatedAt'] as Timestamp).toDate()
        : DateTime.now(),
    isEmailVerified: json['isEmailVerified'] ?? false,
    profileImageUrl: json['profileImageUrl'],
    lastActivityAt: json['lastActivityAt'] != null
        ? (json['lastActivityAt'] as Timestamp).toDate()
        : null,
  );

  UserModel copyWith({
    String? uid,
    String? email,
    String? fullName,
    String? phoneNumber,
    String? address,
    DateTime? birthday,
    String? gender,
    String? role,
    int? loyaltyPoints,
    double? totalSpent,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isEmailVerified,
    String? profileImageUrl,
    DateTime? lastActivityAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      birthday: birthday ?? this.birthday,
      gender: gender ?? this.gender,
      role: role ?? this.role,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      totalSpent: totalSpent ?? this.totalSpent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      lastActivityAt: lastActivityAt ?? this.lastActivityAt,
    );
  }
}
