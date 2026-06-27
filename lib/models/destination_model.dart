import 'package:cloud_firestore/cloud_firestore.dart';

class Destination {
  final String id;
  final String name;
  final String location;
  final String imageUrl;
  final double price;
  final double rating;
  final int reviewCount;
  final bool isPopular;
  final bool isRecommended;
  final String description;
  final List<String> galleryImages;

  Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.isPopular,
    required this.isRecommended,
    required this.description,
    this.galleryImages = const [],
  });

  factory Destination.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Destination(
      id: doc.id,
      name: data['name'] ?? '',
      location: data['location'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: data['reviewCount'] ?? 0,
      isPopular: data['isPopular'] ?? false,
      isRecommended: data['isRecommended'] ?? false,
      description: data['description'] ?? '',
      galleryImages: List<String>.from(data['galleryImages'] ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'location': location,
      'imageUrl': imageUrl,
      'price': price,
      'rating': rating,
      'reviewCount': reviewCount,
      'isPopular': isPopular,
      'isRecommended': isRecommended,
      'description': description,
      'galleryImages': galleryImages,
      'searchTerms': [name.toLowerCase(), location.toLowerCase()],
    };
  }

  // Dummy data for development
  static List<Destination> getDummyPopular() {
    return [
      Destination(
        id: '1',
        name: "Cox's Bazar",
        location: 'Chittagong',
        imageUrl: 'assets/images/cox_bazar.jpg',
        price: 299,
        rating: 4.8,
        reviewCount: 1250,
        isPopular: true,
        isRecommended: true,
        description: "World's longest natural sea beach",
      ),
      Destination(
        id: '2',
        name: 'Sajek Valley',
        location: 'Rangamati',
        imageUrl: 'assets/images/sajek.jpg',
        price: 349,
        rating: 4.7,
        reviewCount: 890,
        isPopular: true,
        isRecommended: true,
        description: 'Queen of Hills & Roof of Rangamati',
      ),
      Destination(
        id: '3',
        name: 'Saint Martin',
        location: "Cox's Bazar",
        imageUrl: 'assets/images/st_martin.jpg',
        price: 199,
        rating: 4.6,
        reviewCount: 670,
        isPopular: true,
        isRecommended: false,
        description: 'Coral Island of Bangladesh',
      ),
      Destination(
        id: '4',
        name: 'Ratargul',
        location: 'Sylhet',
        imageUrl: 'assets/images/ratargul.jpg',
        price: 189,
        rating: 4.5,
        reviewCount: 540,
        isPopular: true,
        isRecommended: false,
        description: 'The Amazon of Bangladesh',
      ),
    ];
  }

  static List<Destination> getDummyRecommended() {
    return [
      Destination(
        id: '5',
        name: 'Paharpur',
        location: 'Naogaon',
        imageUrl: 'assets/images/paharpur.jpg',
        price: 299,
        rating: 4.5,
        reviewCount: 430,
        isPopular: false,
        isRecommended: true,
        description: 'Ancient Buddhist Monastery',
      ),
      Destination(
        id: '6',
        name: 'Ratargul Swamp Forest',
        location: 'Sylhet',
        imageUrl: 'assets/images/ratargul_swamp.jpg',
        price: 189,
        rating: 4.6,
        reviewCount: 380,
        isPopular: false,
        isRecommended: true,
        description: 'Unique swamp forest experience',
      ),
    ];
  }
}