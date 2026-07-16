import 'package:flutter/material.dart';
import '../core/services/auth_service.dart';
import '../core/services/firestore_service.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();

  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  bool get isAdmin => _user?.role == 'admin';
  bool get isStaff => _user?.role == 'staff' || isAdmin;
  bool get isCustomer => _user?.role == 'customer';

  AuthProvider() {
    _initAuthListener();
  }

  void _initAuthListener() {
    _authService.authStateChanges.listen((firebaseUser) async {
      print('🔍 AuthListener: firebaseUser = ${firebaseUser?.email}');

      if (firebaseUser != null) {
        _isLoading = true;
        notifyListeners();

        try {
          print(
            '🔍 AuthListener: Fetching user data for UID: ${firebaseUser.uid}',
          );
          _user = await _firestoreService.getUser(firebaseUser.uid);

          if (_user != null) {
            print(
              '✅ AuthListener: User data loaded: ${_user?.email}, role: ${_user?.role}',
            );
          } else {
            print('⚠️ AuthListener: User document not found, creating one...');
            _user = UserModel(
              uid: firebaseUser.uid,
              email: firebaseUser.email ?? '',
              fullName: firebaseUser.displayName ?? 'User',
              phoneNumber: '',
              address: '',
              birthday: DateTime.now(),
              gender: 'other',
              role: 'customer',
              loyaltyPoints: 0,
              totalSpent: 0.0,
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
              isEmailVerified: firebaseUser.emailVerified,
              profileImageUrl: firebaseUser.photoURL,
              lastActivityAt: DateTime.now(),
            );
            await _firestoreService.updateUser(
              firebaseUser.uid,
              _user!.toJson(),
            );
          }
        } catch (e) {
          print('❌ AuthListener: Error loading user: $e');
          _user = UserModel(
            uid: firebaseUser.uid,
            email: firebaseUser.email ?? '',
            fullName: firebaseUser.displayName ?? 'User',
            phoneNumber: '',
            address: '',
            birthday: DateTime.now(),
            gender: 'other',
            role: 'customer',
            loyaltyPoints: 0,
            totalSpent: 0.0,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
            isEmailVerified: firebaseUser.emailVerified,
            profileImageUrl: firebaseUser.photoURL,
            lastActivityAt: DateTime.now(),
          );
        }

        _isLoading = false;
        notifyListeners();
      } else {
        print('🔍 AuthListener: User signed out');
        _user = null;
        _isLoading = false;
        notifyListeners(); // ✅ Make sure this is called
      }
    });
  }

  Future<bool> register({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
    required String address,
    required DateTime birthday,
    required String gender,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _authService.registerWithEmail(
        email: email,
        password: password,
        fullName: fullName,
        phoneNumber: phoneNumber,
        address: address,
        birthday: birthday,
        gender: gender,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({required String email, required String password}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _authService.loginWithEmail(
        email: email,
        password: password,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> loginWithGoogle() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _authService.signInWithGoogle();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    try {
      await _authService.signOut();
      // The authStateChanges listener will handle setting _user = null
      // But we also set it here immediately for faster UI response
      _user = null;
      _isLoading = false;
      notifyListeners(); // ✅ Ensure listeners are notified
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> refreshUserData() async {
    if (_user != null) {
      try {
        _isLoading = true;
        notifyListeners();

        final userDoc = await _firestoreService.getUser(_user!.uid);
        if (userDoc != null) {
          _user = userDoc;
        }

        _isLoading = false;
        notifyListeners();
      } catch (e) {
        _error = e.toString();
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
