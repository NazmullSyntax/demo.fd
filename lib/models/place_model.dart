class Place {
  final String id;
  final String name;
  final String location;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String distance;
  final String category;
  final String description;
  final String historicalBackground;
  final Map<String, String> visitorInfo;
  final List<String> safetyTips;
  final List<String> galleryImages;
  final bool isFavorite;

  Place({
    required this.id,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.distance,
    required this.category,
    required this.description,
    required this.historicalBackground,
    required this.visitorInfo,
    required this.safetyTips,
    required this.galleryImages,
    this.isFavorite = false,
  });

  // Dummy data for Lalbagh Fort
  static Place lalbaghFort = Place(
    id: '1',
    name: 'Lalbagh Fort',
    location: 'Dhaka, Bangladesh',
    imageUrl: 'assets/images/lalbagh_fort.jpg',
    rating: 4.8,
    reviewCount: 2847,
    distance: '12 km away',
    category: 'Historical Site',
    description:
        'Lalbagh Fort is an incomplete Mughal fortress dating from the 17th century. '
        'This magnificent structure stands as a testament to the architectural prowess '
        'of the Mughal era. The fort complex includes notable monuments such as the '
        'Diwan-i-Aam and the tomb of Pari Bibi, showcasing intricate marble work and '
        'beautiful gardens that transport visitors back in time.',
    historicalBackground:
        'Construction of the fort began in 1678 during the reign of Prince Muhammad Azam, '
        'son of Emperor Aurangzeb. The fort was never completed, partly due to the untimely '
        'death of Pari Bibi, daughter of Nawab Shaista Khan. Today, it serves as one of the '
        'most significant Mughal architectural sites in Bangladesh.',
    visitorInfo: {
      'Visiting Hours': '8:00 AM - 6:00 PM',
      'Entry Fee': '500 BDT/person',
      'Best Season': 'November - March',
      'Duration': '2-3 Hours',
    },
    safetyTips: [
      'Carry sufficient drinking water and stay hydrated',
      'Respect local customs and heritage site rules',
      'Keep valuables secure and be aware of surroundings',
      'Follow designated pathways and restricted areas',
    ],
    galleryImages: [
      'assets/images/gallery1.jpg',
      'assets/images/gallery2.jpg',
      'assets/images/gallery3.jpg',
      'assets/images/gallery4.jpg',
      'assets/images/gallery5.jpg',
      'assets/images/gallery6.jpg',
    ],
  );
}