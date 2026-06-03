import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

/// Handles Firestore operations for user documents.
class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Reference to the users collection.
  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('users');

  /// Create a new user document in Firestore.
  Future<void> createUserDocument(UserModel user) async {
    await _usersCollection.doc(user.uid).set(user.toFirestore());
  }

  /// Get a user document by UID.
  Future<UserModel?> getUser(String uid) async {
    final doc = await _usersCollection.doc(uid).get();
    if (!doc.exists) return null;
    return UserModel.fromFirestore(doc);
  }

  /// Get the user's role.
  Future<String> getUserRole(String uid) async {
    final user = await getUser(uid);
    return user?.role ?? 'user';
  }

  /// Check if the user is verified.
  Future<bool> isUserVerified(String uid) async {
    final user = await getUser(uid);
    return user?.isVerified ?? false;
  }

  /// Stream a user document (real-time updates).
  Stream<UserModel?> userStream(String uid) {
    return _usersCollection.doc(uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserModel.fromFirestore(doc);
    });
  }

  /// Update specific fields of a user document.
  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    await _usersCollection.doc(uid).update(data);
  }

  /// Update license image URLs.
  Future<void> updateLicenseUrls({
    required String uid,
    String? frontUrl,
    String? backUrl,
  }) async {
    final data = <String, dynamic>{};
    if (frontUrl != null) data['licenseFrontUrl'] = frontUrl;
    if (backUrl != null) data['licenseBackUrl'] = backUrl;
    if (data.isNotEmpty) {
      await _usersCollection.doc(uid).update(data);
    }
  }
}
