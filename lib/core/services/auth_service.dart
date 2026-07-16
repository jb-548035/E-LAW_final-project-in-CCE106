import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/user_model.dart';
import 'firebase_service.dart';
import '../constants/google_client.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class AuthService {
  final FirebaseAuth _auth = FirebaseService().auth;
  final FirebaseFirestore _firestore = FirebaseService().firestore;
  late final GoogleSignIn _googleSignIn = kIsWeb && hasGoogleWebClientId
      ? GoogleSignIn(clientId: googleWebClientId, scopes: ['email'])
      : GoogleSignIn(scopes: ['email']);

  // Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Get current user data from Firestore
  Future<UserModel?> getCurrentUserData() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        return UserModel.fromJson(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get user data: $e');
    }
  }

  // Register with email and password
  Future<UserModel> registerWithEmail({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
    required String address,
    required DateTime birthday,
    required String gender,
  }) async {
    try {
      // Create user with email and password
      final UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      final user = userCredential.user!;

      // Send email verification
      await user.sendEmailVerification();

      // Create user document in Firestore
      final userModel = UserModel(
        uid: user.uid,
        email: email,
        fullName: fullName,
        phoneNumber: phoneNumber,
        address: address,
        birthday: birthday,
        gender: gender,
        role: 'customer',
        loyaltyPoints: 0,
        totalSpent: 0.0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isEmailVerified: false,
        lastActivityAt: DateTime.now(),
      );

      await _firestore
          .collection('users')
          .doc(user.uid)
          .set(userModel.toJson());

      return userModel;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Login with email and password
  Future<UserModel> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential = await _auth
          .signInWithEmailAndPassword(email: email, password: password);

      final user = userCredential.user!;

      // Check if email is verified
      if (!user.emailVerified) {
        await _auth.signOut();
        throw Exception('Please verify your email before logging in.');
      }

      // Get user data
      final userData = await getCurrentUserData();
      if (userData == null) {
        throw Exception('User data not found.');
      }

      return userData;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Login with Google
  Future<UserModel> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      throw Exception('Google sign-in cancelled.');
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    try {
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      final user = userCredential.user!;

      // Check if user already exists in Firestore
      final doc = await _firestore.collection('users').doc(user.uid).get();

      if (doc.exists) {
        final userData = UserModel.fromJson(doc.data()!);

        // Only allow customer role to sign in with Google
        if (userData.role != 'customer') {
          await _auth.signOut();
          await _googleSignIn.signOut();
          throw Exception(
            'Google sign-in is only available for customer accounts. Please sign in with your email and password.',
          );
        }

        return userData;
      } else {
        // Create new user with Google data (always as customer)
        final userModel = UserModel(
          uid: user.uid,
          email: user.email ?? '',
          fullName: user.displayName ?? 'User',
          phoneNumber: '',
          address: '',
          birthday: DateTime(2000), // Placeholder — user should update profile
          gender: 'other',
          role: 'customer',
          loyaltyPoints: 0,
          totalSpent: 0.0,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          isEmailVerified: user.emailVerified,
          profileImageUrl: user.photoURL,
          lastActivityAt: DateTime.now(),
        );

        await _firestore
            .collection('users')
            .doc(user.uid)
            .set(userModel.toJson());

        return userModel;
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        final email = googleUser.email;
        final providers = await _auth.fetchSignInMethodsForEmail(email);
        final providerList = providers.join(', ');
        throw Exception(
          'An account already exists with this email. Sign in using $providerList and then link Google from your profile.',
        );
      }
      throw _handleAuthError(e);
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Send password reset email
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _googleSignIn.signOut();
    } catch (e) {
      throw Exception('Failed to sign out: $e');
    }
  }

  // Check if email is verified and sync to Firestore
  Future<bool> checkEmailVerification() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.reload();
      final refreshedUser = _auth.currentUser;
      if (refreshedUser != null && refreshedUser.emailVerified) {
        await _firestore.collection('users').doc(refreshedUser.uid).update({
          'isEmailVerified': true,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return true;
      }
    }
    return false;
  }

  // Resend verification email
  Future<void> resendVerificationEmail() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No user logged in.');
    }
    try {
      await user.sendEmailVerification();
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Handle auth errors — always returns an Exception (never a raw String)
  Exception _handleAuthError(dynamic error) {
    String message = 'Authentication failed. Please try again.';

    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          message = 'Account not found. Please register.';
          break;
        case 'wrong-password':
          message = 'Incorrect password. Please try again.';
          break;
        case 'email-already-in-use':
          message = 'Email already in use. Please login.';
          break;
        case 'invalid-email':
          message = 'Invalid email address.';
          break;
        case 'weak-password':
          message = 'Password is too weak.';
          break;
        case 'too-many-requests':
          message = 'Too many attempts. Please try again later.';
          break;
        case 'network-request-failed':
          message = 'Network error. Please check your connection.';
          break;
        case 'invalid-credential':
          message = 'Invalid credentials. Please check and try again.';
          break;
        case 'account-exists-with-different-credential':
          message =
              'An account already exists with this email using a different sign-in method.';
          break;
        default:
          message = error.message ?? message;
      }
    } else if (error is Exception) {
      return error;
    }

    return Exception(message);
  }
}
