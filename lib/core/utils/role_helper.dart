import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';
import '../../models/user_model.dart';

class RoleHelper {
  final FirebaseFirestore _firestore = FirebaseService().firestore;

  // Set a user's role
  Future<void> setUserRole(String email, String role) async {
    try {
      // Find user by email
      final snapshot = await _firestore
          .collection('users')
          .where('email', isEqualTo: email)
          .get();

      if (snapshot.docs.isEmpty) {
        print('User with email $email not found');
        return;
      }

      final doc = snapshot.docs.first;
      await doc.reference.update({
        'role': role,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      print('✅ User $email updated to role: $role');
    } catch (e) {
      print('❌ Error updating role: $e');
    }
  }

  // Get all users and their roles
  Future<void> listAllUsers() async {
    try {
      final snapshot = await _firestore.collection('users').get();
      print('📋 All Users:');
      for (final doc in snapshot.docs) {
        final data = doc.data();
        print(
          '  - ${data['email']} (${data['fullName']}) → Role: ${data['role']}',
        );
      }
    } catch (e) {
      print('❌ Error listing users: $e');
    }
  }

  // Create admin user programmatically (for development)
  Future<void> createAdminUser({
    required String uid,
    required String email,
    required String fullName,
    required String phoneNumber,
    required String address,
    required DateTime birthday,
    required String gender,
  }) async {
    try {
      final userModel = UserModel(
        uid: uid,
        email: email,
        fullName: fullName,
        phoneNumber: phoneNumber,
        address: address,
        birthday: birthday,
        gender: gender,
        role: 'admin', // Set as admin
        loyaltyPoints: 0,
        totalSpent: 0.0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isEmailVerified: true,
      );

      await _firestore.collection('users').doc(uid).set(userModel.toJson());

      print('✅ Admin user created: $email');
    } catch (e) {
      print('❌ Error creating admin user: $e');
    }
  }
}
