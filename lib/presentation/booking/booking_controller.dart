import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/booking.dart';
import '../../data/models/booking_draft.dart';
import '../../data/models/payment_method.dart';
import '../../data/repositories/rental_repository.dart';

final bookingDraftProvider =
    StateNotifierProvider<BookingDraftController, BookingDraft?>((ref) {
      return BookingDraftController();
    });

final bookingControllerProvider =
    StateNotifierProvider<BookingController, List<Booking>>((ref) {
      final rentals = ref.read(rentalRepositoryProvider).getAllRentals();
      return BookingController(_seedBookings(rentals));
    });

class BookingDraftController extends StateNotifier<BookingDraft?> {
  BookingDraftController() : super(null);

  void saveDraft(BookingDraft draft) {
    state = draft;
  }

  void updatePaymentMethod(PaymentMethod method) {
    final current = state;
    if (current == null) return;
    state = current.copyWith(paymentMethod: method);
  }

  void clear() {
    state = null;
  }
}

class BookingController extends StateNotifier<List<Booking>> {
  BookingController(super.state) : _uuid = const Uuid();

  final Uuid _uuid;

  Booking createBooking({
    required String userId,
    required BookingDraft draft,
    required String transactionReference,
  }) {
    final booking = Booking(
      id: _uuid.v4(),
      userId: userId,
      rental: draft.rental,
      startDate: draft.startDate,
      endDate: draft.endDate,
      guests: draft.guests,
      subtotal: draft.subtotal,
      cleaningFee: draft.cleaningFee,
      serviceFee: draft.serviceFee,
      total: draft.total,
      paymentMethod: draft.paymentMethod,
      transactionReference: transactionReference,
      createdAt: DateTime.now(),
    );
    state = [booking, ...state];
    return booking;
  }
}

List<Booking> _seedBookings(List rentals) {
  final now = DateTime.now();
  final apartment = rentals.first;
  final workspace = rentals[3];
  final villa = rentals[1];

  return [
    Booking(
      id: 'booking-seed-1',
      userId: 'sample-user',
      rental: apartment,
      startDate: now.add(const Duration(days: 5)),
      endDate: now.add(const Duration(days: 8)),
      guests: 2,
      subtotal: apartment.pricePerNight * 3,
      cleaningFee: AppConstants.defaultCleaningFee,
      serviceFee: apartment.pricePerNight * 3 * AppConstants.serviceFeeRate,
      total:
          apartment.pricePerNight * 3 +
          AppConstants.defaultCleaningFee +
          (apartment.pricePerNight * 3 * AppConstants.serviceFeeRate),
      paymentMethod: PaymentMethod.card,
      transactionReference: 'RTR-CAR-260101120000-AB12CD',
      createdAt: now.subtract(const Duration(days: 2)),
    ),
    Booking(
      id: 'booking-seed-2',
      userId: 'sample-user',
      rental: workspace,
      startDate: now.add(const Duration(days: 14)),
      endDate: now.add(const Duration(days: 15)),
      guests: 6,
      subtotal: workspace.pricePerNight,
      cleaningFee: 0,
      serviceFee: workspace.pricePerNight * 0.08,
      total: workspace.pricePerNight + (workspace.pricePerNight * 0.08),
      paymentMethod: PaymentMethod.wallet,
      transactionReference: 'RTR-WAL-260102083000-EF34GH',
      createdAt: now.subtract(const Duration(days: 10)),
    ),
    Booking(
      id: 'booking-seed-3',
      userId: 'sample-user',
      rental: villa,
      startDate: now.subtract(const Duration(days: 20)),
      endDate: now.subtract(const Duration(days: 16)),
      guests: 4,
      subtotal: villa.pricePerNight * 4,
      cleaningFee: AppConstants.defaultCleaningFee,
      serviceFee: villa.pricePerNight * 4 * AppConstants.serviceFeeRate,
      total:
          villa.pricePerNight * 4 +
          AppConstants.defaultCleaningFee +
          (villa.pricePerNight * 4 * AppConstants.serviceFeeRate),
      paymentMethod: PaymentMethod.bankTransfer,
      transactionReference: 'RTR-BAN-251228140500-IJ56KL',
      createdAt: now.subtract(const Duration(days: 35)),
    ),
  ];
}
