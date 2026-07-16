import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/services/firebase_service.dart';
import '../models/loyalty_model.dart';
import '../models/user_model.dart';

class LoyaltyProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseService().firestore;

  List<LoyaltyTransactionModel> _transactions = [];
  UserModel? _user;
  bool _isLoading = false;
  String? _error;
  int _currentPoints = 0;

  List<LoyaltyTransactionModel> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get currentPoints => _currentPoints;

  // Load loyalty data for a user
  Future<void> loadLoyaltyData(String userId, UserModel user) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = user;
      _currentPoints = user.loyaltyPoints;

      final snapshot = await _firestore
          .collection('loyalty_transactions')
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      _transactions = snapshot.docs
          .map((doc) => LoyaltyTransactionModel.fromJson(doc.data()))
          .toList();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add earned points from a completed order
  Future<void> addEarnedPoints({
    required String userId,
    required String orderId,
    required int points,
    required double totalSpent,
  }) async {
    try {
      final userRef = _firestore.collection('users').doc(userId);
      await _firestore.runTransaction((transaction) async {
        final userDoc = await transaction.get(userRef);
        if (!userDoc.exists) return;

        final currentPoints =
            (userDoc.data()?['loyaltyPoints'] ?? 0).toInt();
        final currentTotalSpent =
            (userDoc.data()?['totalSpent'] ?? 0.0).toDouble();

        transaction.update(userRef, {
          'loyaltyPoints': currentPoints + points,
          'totalSpent': currentTotalSpent + totalSpent,
          'lastActivityAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        });

        final transactionRef =
            _firestore.collection('loyalty_transactions').doc();
        final loyaltyTransaction = LoyaltyTransactionModel(
          id: transactionRef.id,
          userId: userId,
          orderId: orderId,
          pointsChanged: points,
          pointsBalance: currentPoints + points,
          type: 'earned',
          description: 'Earned $points points from order #$orderId',
          createdAt: DateTime.now(),
        );

        transaction.set(transactionRef, loyaltyTransaction.toJson());
      });

      // Update local state — single notifyListeners() via loadLoyaltyData
      _currentPoints += points;
      if (_user != null) {
        _user = _user!.copyWith(
          loyaltyPoints: _user!.loyaltyPoints + points,
          totalSpent: _user!.totalSpent + totalSpent,
          lastActivityAt: DateTime.now(),
        );
        await loadLoyaltyData(userId, _user!); // handles notifyListeners()
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Redeem points for a discount (deducts 100 points)
  Future<bool> redeemPoints({
    required String userId,
    required int pointsToRedeem,
    required String description,
  }) async {
    try {
      if (pointsToRedeem > _currentPoints) {
        _error = 'Not enough points to redeem';
        notifyListeners();
        return false;
      }

      final userRef = _firestore.collection('users').doc(userId);
      await _firestore.runTransaction((transaction) async {
        final userDoc = await transaction.get(userRef);
        if (!userDoc.exists) return;

        final currentPoints =
            (userDoc.data()?['loyaltyPoints'] ?? 0).toInt();
        final newPoints = currentPoints - pointsToRedeem;

        if (newPoints < 0) {
          throw Exception('Insufficient points');
        }

        transaction.update(userRef, {
          'loyaltyPoints': newPoints,
          'lastActivityAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        });

        final transactionRef =
            _firestore.collection('loyalty_transactions').doc();
        final loyaltyTransaction = LoyaltyTransactionModel(
          id: transactionRef.id,
          userId: userId,
          orderId: null,
          pointsChanged: -pointsToRedeem,
          pointsBalance: newPoints,
          type: 'redeemed',
          description: description,
          createdAt: DateTime.now(),
        );

        transaction.set(transactionRef, loyaltyTransaction.toJson());
      });

      // Update local state
      _currentPoints -= pointsToRedeem;
      if (_user != null) {
        _user = _user!.copyWith(
          loyaltyPoints: _user!.loyaltyPoints - pointsToRedeem,
          lastActivityAt: DateTime.now(),
        );
        await loadLoyaltyData(userId, _user!);
      }
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Calculate discount amount based on current cart total (20% flat)
  double calculateDiscount(double total) {
    return total * 0.20;
  }

  // Returns true if the user's points are at risk of expiring
  // (no activity in the last 12 months)
  bool isPointsExpiringSoon(DateTime? lastActivityAt) {
    if (lastActivityAt == null) return false;
    final twelveMonthsAgo = DateTime.now().subtract(
      const Duration(days: 365),
    );
    return lastActivityAt.isBefore(twelveMonthsAgo);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
