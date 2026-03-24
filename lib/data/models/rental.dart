import '../../core/constants/app_constants.dart';

class Rental {
  const Rental({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.rating,
    required this.pricePerNight,
    required this.description,
    required this.features,
    required this.imageAsset,
    required this.isFeatured,
  });

  final String id;
  final String title;
  final RentalCategory category;
  final String location;
  final double rating;
  final double pricePerNight;
  final String description;
  final List<String> features;
  final String imageAsset;
  final bool isFeatured;
}
