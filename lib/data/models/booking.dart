import 'payment_method.dart';
import 'rental.dart';

class Booking {
  const Booking({
    required this.id,
    required this.userId,
    required this.rental,
    required this.startDate,
    required this.endDate,
    required this.guests,
    required this.subtotal,
    required this.cleaningFee,
    required this.serviceFee,
    required this.total,
    required this.paymentMethod,
    required this.transactionReference,
    required this.createdAt,
  });

  final String id;
  final String userId;
  final Rental rental;
  final DateTime startDate;
  final DateTime endDate;
  final int guests;
  final double subtotal;
  final double cleaningFee;
  final double serviceFee;
  final double total;
  final PaymentMethod paymentMethod;
  final String transactionReference;
  final DateTime createdAt;

  int get nights => endDate.difference(startDate).inDays;
  bool get isPast => endDate.isBefore(DateTime.now());
}
