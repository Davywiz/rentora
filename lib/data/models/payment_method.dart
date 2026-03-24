import 'package:flutter/material.dart';

enum PaymentMethod {
  card('Card', 'Pay with secure card details', Icons.credit_card_rounded),
  bankTransfer(
    'Bank Transfer',
    'Use a direct bank payment reference',
    Icons.account_balance_rounded,
  ),
  wallet('Wallet', 'Charge your saved Rentora wallet balance', Icons.wallet);

  const PaymentMethod(this.label, this.subtitle, this.icon);

  final String label;
  final String subtitle;
  final IconData icon;
}
