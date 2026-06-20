import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // =========================
  // FAVORITES
  // =========================

  Future<void> addFavorite(String userId, Map<String, dynamic> article) async {
    await _db
        .collection('favorites')
        .doc(userId)
        .collection('items')
        .add(article);
  }

  Stream<QuerySnapshot> getFavorites(String userId) {
    return _db
        .collection('favorites')
        .doc(userId)
        .collection('items')
        .snapshots();
  }

  // =========================
  // USER PROFILE (SAVE)
  // =========================

  Future<void> saveUserProfile({
    required String name,
    required String instagram,
    required String email,
  }) async {
    final user = _auth.currentUser;

    if (user == null) return;

    await _db.collection('users').doc(user.uid).set({
      'name': name,
      'instagram': instagram,
      'email': email,
      'uid': user.uid,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // =========================
  // GET PROFILE
  // =========================

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    final doc = await _db.collection('users').doc(userId).get();

    if (!doc.exists) return null;

    return doc.data() as Map<String, dynamic>;
  }

  // =========================
  // UPDATE PROFILE
  // =========================

  Future<void> updateUserProfile({
    String? name,
    String? instagram,
    String? email,
  }) async {
    final user = _auth.currentUser;

    if (user == null) return;

    await _db.collection('users').doc(user.uid).set({
      if (name != null) 'name': name,
      if (instagram != null) 'instagram': instagram,
      if (email != null) 'email': email,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
