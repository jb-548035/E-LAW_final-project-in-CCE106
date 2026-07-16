import 'package:cloud_firestore/cloud_firestore.dart';

class InquiryModel {
  final String id;
  final String userId;
  final String userName;
  final String userEmail;
  final String subject;
  final String message;
  final String status; // "pending", "in_progress", "resolved"
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? staffResponse;
  final DateTime? resolvedAt;

  InquiryModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.subject,
    required this.message,
    this.status = 'pending',
    required this.createdAt,
    required this.updatedAt,
    this.staffResponse,
    this.resolvedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'userName': userName,
    'userEmail': userEmail,
    'subject': subject,
    'message': message,
    'status': status,
    'createdAt': Timestamp.fromDate(createdAt),
    'updatedAt': Timestamp.fromDate(updatedAt),
    'staffResponse': staffResponse,
    'resolvedAt': resolvedAt != null ? Timestamp.fromDate(resolvedAt!) : null,
  };

  factory InquiryModel.fromJson(Map<String, dynamic> json) => InquiryModel(
    id: json['id'] ?? '',
    userId: json['userId'] ?? '',
    userName: json['userName'] ?? '',
    userEmail: json['userEmail'] ?? '',
    subject: json['subject'] ?? '',
    message: json['message'] ?? '',
    status: json['status'] ?? 'pending',
    createdAt: json['createdAt'] != null
        ? (json['createdAt'] as Timestamp).toDate()
        : DateTime.now(),
    updatedAt: json['updatedAt'] != null
        ? (json['updatedAt'] as Timestamp).toDate()
        : DateTime.now(),
    staffResponse: json['staffResponse'],
    resolvedAt: json['resolvedAt'] != null
        ? (json['resolvedAt'] as Timestamp).toDate()
        : null,
  );

  InquiryModel copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userEmail,
    String? subject,
    String? message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? staffResponse,
    DateTime? resolvedAt,
  }) {
    return InquiryModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      subject: subject ?? this.subject,
      message: message ?? this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      staffResponse: staffResponse ?? this.staffResponse,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }
}
