# Rentora

Rentora is a polished Flutter rental booking prototype built as an interview submission. It demonstrates a complete guest-facing happy path for discovering listings, reviewing booking details, completing a mocked checkout, and managing reservations from a single Android and iOS codebase.

## Project Overview

The app is intentionally backend-free for this submission, but it is structured to feel realistic and production-oriented. Authentication, payment, and booking persistence are mocked in app state so the experience can be reviewed end to end without external services.

## Feature List

- Splash screen with branded entry experience
- Onboarding screen with product positioning
- Mock authentication flow:
  - sign in
  - sign up
  - forgot password UI
- Home screen with:
  - greeting header
  - search
  - category filters
  - featured rentals
  - full listings feed
- Rental detail screen with pricing, amenities, and description
- Booking flow with date range selection, guest count, and price breakdown
- Mock payment flow with Card, Bank Transfer, and Wallet options
- Booking success screen with generated transaction reference
- Bookings screen split into upcoming and past reservations
- Profile screen with user details, settings UI, and logout
- Seeded rental inventory across apartments, vacation homes, workspaces, event venues, and cars

## Architecture Summary

The codebase is organized into lightweight layers so business logic stays out of widgets where practical:

- `lib/core`
  - app-wide constants
  - Material 3 theme
  - routing configuration
- `lib/data`
  - immutable models
  - repositories for rental data
  - mock services for auth and payment
- `lib/presentation`
  - feature folders for auth, home, details, booking, bookings, and profile
  - reusable shared widgets

State management uses `flutter_riverpod` with simple providers and `StateNotifier`s for:

- onboarding flow state
- authentication session state
- booking draft state
- confirmed bookings state

This keeps the mocked implementation easy to follow while making it straightforward to swap repositories or services for real backend integrations later.

## Packages Used

- `flutter_riverpod`
- `go_router`
- `intl`
- `uuid`
- `flutter_svg`
- `cupertino_icons`

## Setup Instructions

1. Ensure a recent Flutter SDK is installed.
2. Run `flutter pub get`
3. Run `flutter run`

Optional quality checks:

1. Run `dart format lib test`
2. Run `flutter analyze`
3. Run `flutter test`

## Assumptions

- No backend or API contract was provided, so authentication and checkout are mocked locally.
- Listing imagery is represented using the provided SVG placeholder assets.
- Bookings are stored in Riverpod-managed in-memory state for the prototype session.
- A few sample bookings are pre-seeded so the bookings screen feels populated during review.

Payment in this submission is implemented as a prototype checkout flow. In a production system, transaction initialization and verification would be handled securely via backend services.

## Notes

- The project replaces the default `flutter create` counter app entirely.
- The UI is optimized for a strong interview demo and prioritizes a polished happy path over unsupported backend features.
