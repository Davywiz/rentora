import 'package:flutter/material.dart';

class AppConstants {
  const AppConstants._();

  static const appName = 'Rentora';
  static const supportEmail = 'hello@rentora.app';
  static const defaultCleaningFee = 45.0;
  static const serviceFeeRate = 0.12;
  static const minGuests = 1;
  static const maxGuests = 12;
}

enum RentalCategory {
  apartment('Apartment', Icons.apartment_rounded),
  vacationHome('Vacation Home', Icons.villa_rounded),
  workspace('Workspace', Icons.work_outline_rounded),
  eventVenue('Event Venue', Icons.celebration_rounded),
  car('Car', Icons.directions_car_filled_rounded);

  const RentalCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}
