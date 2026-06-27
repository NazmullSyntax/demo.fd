import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/destination_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ---------- User ----------
  Future<UserModel?> getUserData(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> updateUserData(String uid, {
    String? name,
    String? email,
    String? profileImageUrl,
  }) async {
    final data = <String, dynamic>{};
    if (name != null) data['name'] = name;
    if (email != null) data['email'] = email;
    if (profileImageUrl != null) data['profileImageUrl'] = profileImageUrl;
    
    await _firestore.collection('users').doc(uid).update(data);
  }

  // ---------- Destinations ----------
  Stream<List<Destination>> getPopularDestinations() {
    return _firestore
        .collection('destinations')
        .where('isPopular', isEqualTo: true)
        .limit(10)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) => 
            Destination.fromFirestore(doc)
          ).toList();
        });
  }

  Stream<List<Destination>> getRecommendedDestinations() {
    return _firestore
        .collection('destinations')
        .where('isRecommended', isEqualTo: true)
        .limit(10)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) => 
            Destination.fromFirestore(doc)
          ).toList();
        });
  }

  Future<Destination?> getDestinationById(String id) async {
    try {
      final doc = await _firestore.collection('destinations').doc(id).get();
      if (doc.exists) {
        return Destination.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // ---------- Favorites ----------
  Future<void> toggleFavorite(String userId, String destinationId) async {
    final userRef = _firestore.collection('users').doc(userId);
    final userDoc = await userRef.get();
    
    if (userDoc.exists) {
      final favorites = List<String>.from(userDoc.data()?['favorites'] ?? []);
      if (favorites.contains(destinationId)) {
        favorites.remove(destinationId);
      } else {
        favorites.add(destinationId);
      }
      await userRef.update({'favorites': favorites});
    }
  }

  Stream<List<String>> getUserFavorites(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((doc) {
          if (doc.exists) {
            return List<String>.from(doc.data()?['favorites'] ?? []);
          }
          return [];
        });
  }
}