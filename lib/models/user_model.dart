import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String profileImageUrl;
  final int savedTrips;
  final int favorites;
  final int reviews;
  final bool isDarkMode;
  final String language;
  final DateTime? createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImageUrl,
    required this.savedTrips,
    required this.favorites,
    required this.reviews,
    required this.isDarkMode,
    required this.language,
    this.createdAt,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      profileImageUrl: data['profileImageUrl'] ?? '',
      savedTrips: data['savedTrips'] ?? 0,
      favorites: data['favorites'] ?? 0,
      reviews: data['reviews'] ?? 0,
      isDarkMode: data['isDarkMode'] ?? false,
      language: data['language'] ?? 'English',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'email': email,
      'profileImageUrl': profileImageUrl,
      'savedTrips': savedTrips,
      'favorites': favorites,
      'reviews': reviews,
      'isDarkMode': isDarkMode,
      'language': language,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? profileImageUrl,
    int? savedTrips,
    int? favorites,
    int? reviews,
    bool? isDarkMode,
    String? language,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      savedTrips: savedTrips ?? this.savedTrips,
      favorites: favorites ?? this.favorites,
      reviews: reviews ?? this.reviews,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      language: language ?? this.language,
      createdAt: createdAt,
    );
  }
}