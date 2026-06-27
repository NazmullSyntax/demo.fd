import 'package:flutter/material.dart';
import '../models/destination_model.dart';
import '../services/firestore_service.dart';

class DestinationProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  List<Destination> _popularDestinations = [];
  List<Destination> _recommendedDestinations = [];
  bool _isLoading = false;
  String? _error;

  List<Destination> get popularDestinations => _popularDestinations;
  List<Destination> get recommendedDestinations => _recommendedDestinations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  DestinationProvider() {
    loadPopularDestinations();
    loadRecommendedDestinations();
  }

  void loadPopularDestinations() {
    _isLoading = true;
    notifyListeners();
    
    _firestoreService.getPopularDestinations().listen(
      (destinations) {
        _popularDestinations = destinations;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  void loadRecommendedDestinations() {
    _isLoading = true;
    notifyListeners();
    
    _firestoreService.getRecommendedDestinations().listen(
      (destinations) {
        _recommendedDestinations = destinations;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}