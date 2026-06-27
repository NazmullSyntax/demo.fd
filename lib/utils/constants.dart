import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'DeshExplorer';
  
  // Bottom navigation items
  static const List<String> navLabels = [
    'Home',
    'Explore',
    'Bookings',
    'Favorites',
    'Profile',
  ];
  
  static const List<IconData> navIcons = [
    Icons.home_rounded,
    Icons.explore_rounded,
    Icons.bookmark_rounded,
    Icons.favorite_rounded,
    Icons.person_rounded,
  ];

  static const List<String> categories = [
    'All',
    'Beach',
    'Mountain',
    'Culture',
    'Food',
    'Adventure',
  ];
}