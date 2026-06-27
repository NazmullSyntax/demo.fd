class District {
  final String id;
  final String name;
  final String division;
  final String imageUrl;
  final String description;
  final int attractions;
  final double rating;
  final bool isFavorite;
  final bool isPopular;
  final bool isMostVisited;

  District({
    required this.id,
    required this.name,
    required this.division,
    required this.imageUrl,
    required this.description,
    required this.attractions,
    required this.rating,
    this.isFavorite = false,
    this.isPopular = false,
    this.isMostVisited = false,
  });

  static List<District> getAllDistricts() {
    return [
      // Dhaka Division - 13 districts
      District(
        id: '1',
        name: 'Dhaka',
        division: 'Dhaka',
        imageUrl: 'assets/images/districts/dhaka.jpg',
        description: 'Capital city with rich Mughal heritage and modern attractions',
        attractions: 25,
        rating: 4.7,
        isPopular: true,
        isMostVisited: true,
      ),
      District(
        id: '2',
        name: 'Gazipur',
        division: 'Dhaka',
        imageUrl: 'assets/images/districts/gazipur.jpg',
        description: 'Industrial hub with natural parks and historical sites',
        attractions: 8,
        rating: 4.2,
      ),
      District(
        id: '3',
        name: 'Narayanganj',
        division: 'Dhaka',
        imageUrl: 'assets/images/districts/narayanganj.jpg',
        description: 'Riverside city known for textile industry and heritage',
        attractions: 6,
        rating: 4.0,
      ),
      District(
        id: '4',
        name: 'Tangail',
        division: 'Dhaka',
        imageUrl: 'assets/images/districts/tangail.jpg',
        description: 'Famous for handloom sarees and natural beauty',
        attractions: 10,
        rating: 4.3,
      ),
      
      // Chittagong Division - 11 districts
      District(
        id: '14',
        name: "Cox's Bazar",
        division: 'Chittagong',
        imageUrl: 'assets/images/districts/cox_bazar.jpg',
        description: "World's longest natural sandy beach",
        attractions: 12,
        rating: 4.9,
        isPopular: true,
        isMostVisited: true,
      ),
      District(
        id: '15',
        name: 'Chittagong',
        division: 'Chittagong',
        imageUrl: 'assets/images/districts/chittagong.jpg',
        description: 'Port city with hills and coastal attractions',
        attractions: 18,
        rating: 4.6,
        isPopular: true,
      ),
      District(
        id: '16',
        name: 'Bandarban',
        division: 'Chittagong',
        imageUrl: 'assets/images/districts/bandarban.jpg',
        description: 'Highest peaks and stunning hill landscapes',
        attractions: 15,
        rating: 4.8,
        isPopular: true,
      ),
      
      // Sylhet Division - 4 districts
      District(
        id: '25',
        name: 'Sylhet',
        division: 'Sylhet',
        imageUrl: 'assets/images/districts/sylhet.jpg',
        description: 'Land of tea gardens and spiritual destinations',
        attractions: 18,
        rating: 4.7,
        isPopular: true,
        isMostVisited: true,
      ),
      
      // Khulna Division - 10 districts
      District(
        id: '29',
        name: 'Khulna',
        division: 'Khulna',
        imageUrl: 'assets/images/districts/khulna.jpg',
        description: 'Gateway to Sundarbans mangrove forest',
        attractions: 14,
        rating: 4.5,
        isPopular: true,
      ),
      
      // Rajshahi Division - 8 districts
      District(
        id: '39',
        name: 'Rajshahi',
        division: 'Rajshahi',
        imageUrl: 'assets/images/districts/rajshahi.jpg',
        description: 'Silk city with mango orchards and heritage',
        attractions: 13,
        rating: 4.4,
        isPopular: true,
      ),
      
      // Add remaining districts for all 8 divisions
      // For brevity, I've shown sample data
    ];
  }

  static List<String> getDivisions() {
    return [
      'Dhaka',
      'Chittagong',
      'Sylhet',
      'Khulna',
      'Rajshahi',
      'Barishal',
      'Rangpur',
      'Mymensingh',
    ];
  }

  static Map<String, List<District>> getDistrictsGroupedByDivision() {
    final Map<String, List<District>> grouped = {};
    for (var division in getDivisions()) {
      grouped[division] = getAllDistricts()
          .where((district) => district.division == division)
          .toList();
    }
    return grouped;
  }
}