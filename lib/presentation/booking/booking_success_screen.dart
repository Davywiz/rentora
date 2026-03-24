import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_assets.dart';
import '../../data/models/booking.dart';
import '../bookings/bookings_screen.dart';
import '../home/home_screen.dart';

class BookingSuccessScreen extends StatelessWidget {
  const BookingSuccessScreen({super.key, this.booking});

  static const routePath = '/booking-success';

  final Booking? booking;

  @override
  Widget build(BuildContext context) {
    final currentBooking = booking;

    if (currentBooking == null) {
      return const Scaffold(
        body: Center(child: Text('Booking confirmation unavailable')),
      );
    }

    final currency = NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 0,
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              SvgPicture.asset(AppAssets.bookingSuccess, height: 180),
              const SizedBox(height: 24),
              Text(
                'Booking confirmed',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Your reservation for ${currentBooking.rental.title} is ready. We generated a mock payment reference for the prototype flow.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFF66758F),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _Item(
                        label: 'Reference',
                        value: currentBooking.transactionReference,
                      ),
                      const SizedBox(height: 12),
                      _Item(
                        label: 'Dates',
                        value:
                            '${DateFormat('MMM d').format(currentBooking.startDate)} - ${DateFormat('MMM d, y').format(currentBooking.endDate)}',
                      ),
                      const SizedBox(height: 12),
                      _Item(
                        label: 'Total',
                        value: currency.format(currentBooking.total),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => context.go(BookingsScreen.routePath),
                child: const Text('View My Bookings'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.go(HomeScreen.routePath),
                child: const Text('Back to Explore'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: const Color(0xFF66758F)),
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}
