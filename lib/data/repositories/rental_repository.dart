import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_constants.dart';
import '../models/rental.dart';

final rentalRepositoryProvider = Provider<RentalRepository>((ref) {
  return const RentalRepository();
});

class RentalRepository {
  const RentalRepository();

  List<Rental> getAllRentals() {
    return const [
      Rental(
        id: 'rental-001',
        title: 'Harbour Edge Apartment',
        category: RentalCategory.apartment,
        location: 'Victoria Island, Lagos',
        rating: 4.9,
        pricePerNight: 46000,
        description:
            'A calm, sunlit apartment with hotel-grade finishes, fast Wi-Fi, and a tucked-away balcony that makes business trips feel effortless.',
        features: [
          '2 bedrooms',
          'Dedicated workspace',
          'Ocean-view balcony',
          'Self check-in',
        ],
        imageAsset: 'assets/images/brynlld-ExSD4PNx-_Y-unsplash.jpg',
        isFeatured: true,
      ),
      Rental(
        id: 'rental-002',
        title: 'Palm Grove Weekend Villa',
        category: RentalCategory.vacationHome,
        location: 'Lekki Peninsula, Lagos',
        rating: 4.8,
        pricePerNight: 56000,
        description:
            'A relaxed private villa with a compact pool, lush courtyard, and enough room for a celebratory weekend without feeling overdone.',
        features: [
          'Private pool',
          '3 bedrooms',
          'Chef-ready kitchen',
          'Outdoor lounge',
        ],
        imageAsset: 'assets/images/pexels-artbovich-7587878.jpg',
        isFeatured: true,
      ),
      Rental(
        id: 'rental-003',
        title: 'North Quarter Studio Loft',
        category: RentalCategory.apartment,
        location: 'Ikoyi, Lagos',
        rating: 4.7,
        pricePerNight: 59000,
        description:
            'Designed for solo stays and quick city escapes, this studio balances quiet textures with a polished, functional layout.',
        features: ['Smart lock', 'Coffee bar', 'Laundry access', 'Gym entry'],
        imageAsset: 'assets/images/pexels-artbovich-8134817.jpg',
        isFeatured: false,
      ),
      Rental(
        id: 'rental-004',
        title: 'Atlas Boardroom Suite',
        category: RentalCategory.workspace,
        location: 'Yaba, Lagos',
        rating: 4.6,
        pricePerNight: 32000,
        description:
            'A flexible meeting and focus space for teams that need a clean setup, fast internet, and a host-ready professional atmosphere.',
        features: [
          '12-seat boardroom',
          '4K display',
          'High-speed Wi-Fi',
          'Coffee service',
        ],
        imageAsset: AppAssets.propertyPlaceholder,
        isFeatured: true,
      ),
      Rental(
        id: 'rental-005',
        title: 'Crescent Event Gallery',
        category: RentalCategory.eventVenue,
        location: 'Maitama, Abuja',
        rating: 4.9,
        pricePerNight: 30000,
        description:
            'A refined venue for launches, private dinners, and intimate celebrations with warm lighting and elegant hosting flow.',
        features: [
          '80 guest capacity',
          'Ambient lighting',
          'Catering prep zone',
          'Valet support',
        ],
        imageAsset: AppAssets.propertyPlaceholder,
        isFeatured: false,
      ),
      Rental(
        id: 'rental-006',
        title: 'Blue Mile Executive SUV',
        category: RentalCategory.car,
        location: 'Airport Road, Abuja',
        rating: 4.5,
        pricePerNight: 61000,
        description:
            'A premium SUV rental with a smooth ride, generous boot space, and a dependable finish for airport pickups or client meetings.',
        features: [
          'Automatic',
          'Full-day hire',
          'Driver option',
          'Fuel efficient',
        ],
        imageAsset: AppAssets.propertyPlaceholder,
        isFeatured: false,
      ),
      Rental(
        id: 'rental-007',
        title: 'Canvas Creator Loft',
        category: RentalCategory.workspace,
        location: 'GRA, Port Harcourt',
        rating: 4.8,
        pricePerNight: 58000,
        description:
            'A visually warm studio loft tailored for content teams, brand shoots, and focused creative sessions with flexible styling zones.',
        features: [
          'Natural light',
          'Backdrop wall',
          'Quiet AC',
          'Flexible layout',
        ],
        imageAsset: AppAssets.propertyPlaceholder,
        isFeatured: false,
      ),
      Rental(
        id: 'rental-008',
        title: 'Tidewater Family Retreat',
        category: RentalCategory.vacationHome,
        location: 'Ilashe, Lagos',
        rating: 4.9,
        pricePerNight: 28000,
        description:
            'A breezy waterfront home with soft interiors, open dining, and just enough privacy to make family stays feel intentional.',
        features: ['Beach access', '4 bedrooms', 'Boat pickup', 'Sunset deck'],
        imageAsset: 'assets/images/pexels-sacha-moreau-334685363-16933844.jpg',
        isFeatured: true,
      ),
    ];
  }

  Rental? getRentalById(String id) {
    for (final rental in getAllRentals()) {
      if (rental.id == id) {
        return rental;
      }
    }
    return null;
  }
}
