import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import 'user_service.dart';
import 'storage_service.dart';
import 'dart:io';

/// Handles Firebase Authentication operations.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final UserService _userService = UserService();
  final StorageService _storageService = StorageService();

  /// Stream of auth state changes.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Currently signed-in user.
  User? get currentUser => _auth.currentUser;

  /// Sign up with email and password.
  ///
  /// Creates a Firebase Auth account, uploads license images,
  /// and creates a Firestore user document with role: 'user' and isVerified: false.
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String name,
    required String phone,
    File? licenseFront,
    File? licenseBack,
  }) async {
    try {
      // Create Firebase Auth user
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      // Upload license images if provided
      String? frontUrl;
      String? backUrl;

      if (licenseFront != null) {
        frontUrl = await _storageService.uploadLicenseImage(
          userId: uid,
          imageFile: licenseFront,
          side: 'front',
        );
      }

      if (licenseBack != null) {
        backUrl = await _storageService.uploadLicenseImage(
          userId: uid,
          imageFile: licenseBack,
          side: 'back',
        );
      }

      // Create Firestore user document
      final userModel = UserModel(
        uid: uid,
        name: name,
        email: email,
        phone: phone,
        role: 'user',
        isVerified: false,
        licenseFrontUrl: frontUrl,
        licenseBackUrl: backUrl,
        createdAt: DateTime.now(),
      );

      await _userService.createUserDocument(userModel);

      // Update display name
      await credential.user!.updateDisplayName(name);

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Sign in with email and password.
  Future<User> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Sign out.
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// Send password reset email.
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Convert Firebase auth exceptions to user-friendly messages.
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'invalid-credential':
        return 'Invalid email or password. Please try again.';
      default:
        return e.message ?? 'An authentication error occurred.';
    }
  }
}
