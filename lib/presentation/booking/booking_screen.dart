import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/booking_draft.dart';
import '../../data/repositories/rental_repository.dart';
import '../widgets/section_header.dart';
import 'booking_controller.dart';
import 'payment_screen.dart';

class BookingScreen extends ConsumerStatefulWidget {
  const BookingScreen({super.key, required this.rentalId});

  static const routePath = '/booking';

  final String rentalId;

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  DateTimeRange? _dateRange;
  int _guests = 2;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _dateRange = DateTimeRange(
      start: now.add(const Duration(days: 7)),
      end: now.add(const Duration(days: 10)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rental = ref
        .watch(rentalRepositoryProvider)
        .getRentalById(widget.rentalId);
    final textTheme = Theme.of(context).textTheme;
    final currency = NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 0,
    );

    if (rental == null) {
      return const Scaffold(body: Center(child: Text('Listing not found')));
    }

    final range = _dateRange!;
    final nights = range.duration.inDays;
    final subtotal = rental.pricePerNight * nights;
    final cleaningFee = AppConstants.defaultCleaningFee;
    final serviceFee = subtotal * AppConstants.serviceFeeRate;
    final total = subtotal + cleaningFee + serviceFee;

    return Scaffold(
      appBar: AppBar(title: const Text('Review booking')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: rental.title, subtitle: rental.location),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dates',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () async {
                        final picked = await showDateRangePicker(
                          context: context,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                          initialDateRange: range,
                        );
                        if (picked != null && mounted) {
                          setState(() {
                            _dateRange = picked;
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F8FC),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_today_outlined),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                '${DateFormat('MMM d').format(range.start)} - ${DateFormat('MMM d, y').format(range.end)}',
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text('$nights nights'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Guests',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F8FC),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: _guests > AppConstants.minGuests
                                ? () => setState(() => _guests--)
                                : null,
                            icon: const Icon(Icons.remove_rounded),
                          ),
                          Expanded(
                            child: Text(
                              '$_guests guests',
                              textAlign: TextAlign.center,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: _guests < AppConstants.maxGuests
                                ? () => setState(() => _guests++)
                                : null,
                            icon: const Icon(Icons.add_rounded),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Price breakdown',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _PriceRow(
                      label:
                          '${currency.format(rental.pricePerNight)} x $nights nights',
                      value: currency.format(subtotal),
                    ),
                    const SizedBox(height: 10),
                    _PriceRow(
                      label: 'Cleaning fee',
                      value: currency.format(cleaningFee),
                    ),
                    const SizedBox(height: 10),
                    _PriceRow(
                      label: 'Service fee',
                      value: currency.format(serviceFee),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Divider(),
                    ),
                    _PriceRow(
                      label: 'Total',
                      value: currency.format(total),
                      emphasize: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                final draft = BookingDraft(
                  rental: rental,
                  startDate: range.start,
                  endDate: range.end,
                  guests: _guests,
                  subtotal: subtotal,
                  cleaningFee: cleaningFee,
                  serviceFee: serviceFee,
                  total: total,
                );
                ref.read(bookingDraftProvider.notifier).saveDraft(draft);
                context.push(PaymentScreen.routePath);
              },
              child: const Text('Continue to Payment'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final style = emphasize
        ? Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)
        : Theme.of(context).textTheme.bodyLarge;

    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: style),
      ],
    );
  }
}
