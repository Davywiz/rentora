import 'dart:async';

import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../models/payment_method.dart';

class MockPaymentService {
  MockPaymentService() : _uuid = const Uuid();

  final Uuid _uuid;

  Future<String> processPayment({
    required PaymentMethod method,
    required double amount,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));

    final timePart = DateFormat('yyMMddHHmmss').format(DateTime.now());
    final methodCode = method.name.substring(0, 3).toUpperCase();
    final ref = _uuid.v4().replaceAll('-', '').substring(0, 6).toUpperCase();
    return 'RTR-$methodCode-$timePart-$ref';
  }
}
