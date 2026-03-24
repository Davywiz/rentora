import 'payment_method.dart';
import 'rental.dart';

class BookingDraft {
  const BookingDraft({
    required this.rental,
    required this.startDate,
    required this.endDate,
    required this.guests,
    required this.subtotal,
    required this.cleaningFee,
    required this.serviceFee,
    required this.total,
    this.paymentMethod = PaymentMethod.card,
  });

  final Rental rental;
  final DateTime startDate;
  final DateTime endDate;
  final int guests;
  final double subtotal;
  final double cleaningFee;
  final double serviceFee;
  final double total;
  final PaymentMethod paymentMethod;

  int get nights => endDate.difference(startDate).inDays;

  BookingDraft copyWith({
    Rental? rental,
    DateTime? startDate,
    DateTime? endDate,
    int? guests,
    double? subtotal,
    double? cleaningFee,
    double? serviceFee,
    double? total,
    PaymentMethod? paymentMethod,
  }) {
    return BookingDraft(
      rental: rental ?? this.rental,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      guests: guests ?? this.guests,
      subtotal: subtotal ?? this.subtotal,
      cleaningFee: cleaningFee ?? this.cleaningFee,
      serviceFee: serviceFee ?? this.serviceFee,
      total: total ?? this.total,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}
