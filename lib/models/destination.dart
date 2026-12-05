import 'category.dart';

class Destination {
  final String id;
  final String name;
  final String country;
  final Category category;
  final String description;
  final String imagePath;
  final double? latitude;
  final double? longitude;
  final double rating;
  final String bestPeriod;
  final String budget;
  bool isFavorite;
  bool isPriority;

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.category,
    required this.description,
    required this.imagePath,
    this.latitude,
    this.longitude,
    this.rating = 4.0,
    this.bestPeriod = 'Toute l\'année',
    this.budget = 'À définir',
    this.isFavorite = false,
    this.isPriority = false,
  });

  /// Texte utilisé pour la recherche sur la carte.
  String get mapQuery => (latitude != null && longitude != null)
      ? '$latitude,$longitude'
      : '$name, $country';
}