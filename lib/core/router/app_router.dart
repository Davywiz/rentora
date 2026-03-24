import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/booking.dart';
import '../../presentation/auth/forgot_password_screen.dart';
import '../../presentation/auth/onboarding_screen.dart';
import '../../presentation/auth/sign_in_screen.dart';
import '../../presentation/auth/sign_up_screen.dart';
import '../../presentation/auth/splash_screen.dart';
import '../../presentation/booking/booking_screen.dart';
import '../../presentation/booking/booking_success_screen.dart';
import '../../presentation/booking/payment_screen.dart';
import '../../presentation/bookings/bookings_screen.dart';
import '../../presentation/details/rental_details_screen.dart';
import '../../presentation/home/home_screen.dart';
import '../../presentation/profile/profile_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: SplashScreen.routePath,
    routes: [
      GoRoute(
        path: SplashScreen.routePath,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: OnboardingScreen.routePath,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: SignInScreen.routePath,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: SignUpScreen.routePath,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: ForgotPasswordScreen.routePath,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: HomeScreen.routePath,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '${RentalDetailsScreen.routePath}/:rentalId',
        builder: (context, state) => RentalDetailsScreen(
          rentalId: state.pathParameters['rentalId']!,
          heroTag: state.extra is String
              ? state.extra! as String
              : state.pathParameters['rentalId']!,
        ),
      ),
      GoRoute(
        path: '${BookingScreen.routePath}/:rentalId',
        builder: (context, state) =>
            BookingScreen(rentalId: state.pathParameters['rentalId']!),
      ),
      GoRoute(
        path: PaymentScreen.routePath,
        builder: (context, state) => const PaymentScreen(),
      ),
      GoRoute(
        path: BookingSuccessScreen.routePath,
        builder: (context, state) {
          final booking = state.extra;
          return BookingSuccessScreen(
            booking: booking is Booking ? booking : null,
          );
        },
      ),
      GoRoute(
        path: BookingsScreen.routePath,
        builder: (context, state) => const BookingsScreen(),
      ),
      GoRoute(
        path: ProfileScreen.routePath,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text(state.error?.toString() ?? 'Page not found')),
    ),
  );
});
