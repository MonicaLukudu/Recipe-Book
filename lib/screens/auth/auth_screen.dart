import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Debug helper method
  void _debugLog(String message) {
    if (kDebugMode) {
      print('🔐 AuthService: $message');
    }
  }

  // Check if Firebase is properly initialized
  Future<bool> checkFirebaseConnection() async {
    try {
      _debugLog('Checking Firebase connection...');

      // Test Firebase Auth instance
      final authInstance = FirebaseAuth.instance;
      _debugLog('Firebase Auth instance: ${authInstance.toString()}');

      // Test Firestore connection
      await _firestore.collection('test').limit(1).get();
      _debugLog('✅ Firebase connection successful');
      return true;
    } catch (e) {
      _debugLog('❌ Firebase connection failed: $e');
      return false;
    }
  }

  Future<User?> signUp(String email, String password) async {
    try {
      _debugLog('Starting signup for email: $email');

      // Check Firebase connection first
      final isConnected = await checkFirebaseConnection();
      if (!isConnected) {
        throw Exception('Firebase connection failed');
      }

      _debugLog('Creating user with email and password...');
      final UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = result.user;
      _debugLog('User created: ${user?.uid}');

      return user;
    } on FirebaseAuthException catch (e) {
      _debugLog('❌ Firebase Auth Exception: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      _debugLog('❌ General Exception during signup: $e');
      rethrow;
    }
  }

  Future<User?> login(String email, String password) async {
    try {
      _debugLog('Starting login for email: $email');

      // Check Firebase connection first
      final isConnected = await checkFirebaseConnection();
      if (!isConnected) {
        throw Exception('Firebase connection failed');
      }

      _debugLog('Signing in with email and password...');
      final UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = result.user;
      _debugLog('User logged in: ${user?.uid}');

      return user;
    } on FirebaseAuthException catch (e) {
      _debugLog('❌ Firebase Auth Exception: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      _debugLog('❌ General Exception during login: $e');
      rethrow;
    }
  }

  Future<void> saveUserProfile({
    required String uid,
    required String name,
    required String email,
    required String profileImageUrl,
  }) async {
    try {
      _debugLog('Saving user profile for UID: $uid');

      final userData = {
        'uid': uid,
        'name': name,
        'email': email,
        'profileImageUrl': profileImageUrl,
        'createdAt': FieldValue.serverTimestamp(),
      };

      _debugLog('User data to save: $userData');

      await _firestore.collection('users').doc(uid).set(userData);
      _debugLog('✅ User profile saved successfully');
    } catch (e) {
      _debugLog('❌ Error saving user profile: $e');
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      _debugLog('Logging out user...');
      await _auth.signOut();
      _debugLog('✅ User logged out successfully');
    } catch (e) {
      _debugLog('❌ Error during logout: $e');
      rethrow;
    }
  }

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
