import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../data/models/payment_method.dart';
import '../../data/services/mock_payment_service.dart';
import '../auth/auth_controller.dart';
import '../widgets/section_header.dart';
import 'booking_controller.dart';
import 'booking_success_screen.dart';

final mockPaymentServiceProvider = Provider<MockPaymentService>((ref) {
  return MockPaymentService();
});

class PaymentScreen extends ConsumerStatefulWidget {
  const PaymentScreen({super.key});

  static const routePath = '/payment';

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController(
    text: '4242 4242 4242 4242',
  );
  final _cardNameController = TextEditingController(text: 'Alex Morgan');
  final _expiryController = TextEditingController(text: '12/28');
  final _cvvController = TextEditingController(text: '123');
  final _accountNameController = TextEditingController(text: 'Alex Morgan');
  final _walletIdController = TextEditingController(text: 'rentora-wallet-01');
  bool _isProcessing = false;

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardNameController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _accountNameController.dispose();
    _walletIdController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final draft = ref.read(bookingDraftProvider);
    final auth = ref.read(authControllerProvider);
    if (draft == null || auth.user == null) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final refCode = await ref
          .read(mockPaymentServiceProvider)
          .processPayment(method: draft.paymentMethod, amount: draft.total);

      final booking = ref
          .read(bookingControllerProvider.notifier)
          .createBooking(
            userId: auth.user!.id,
            draft: draft,
            transactionReference: refCode,
          );
      ref.read(bookingDraftProvider.notifier).clear();

      if (!mounted) return;
      context.go(BookingSuccessScreen.routePath, extra: booking);
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(bookingDraftProvider);
    final textTheme = Theme.of(context).textTheme;
    final currency = NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 0,
    );

    if (draft == null) {
      return const Scaffold(
        body: Center(child: Text('Booking details are missing')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: 'Complete payment',
                subtitle: 'Mock checkout for ${draft.rental.title}',
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: PaymentMethod.values.map((method) {
                      final selected = draft.paymentMethod == method;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            ref
                                .read(bookingDraftProvider.notifier)
                                .updatePaymentMethod(method);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFFEAF3FF)
                                  : const Color(0xFFF8FAFD),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: selected
                                    ? Theme.of(context).colorScheme.primary
                                    : Colors.transparent,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(method.icon),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        method.label,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        method.subtitle,
                                        style: textTheme.bodySmall?.copyWith(
                                          color: const Color(0xFF66758F),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (selected)
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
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
                        'Payment details',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (draft.paymentMethod == PaymentMethod.card) ...[
                        TextFormField(
                          controller: _cardNumberController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Card number',
                            prefixIcon: Icon(Icons.credit_card_rounded),
                          ),
                          validator: (value) {
                            final digits = value?.replaceAll(' ', '') ?? '';
                            if (digits.length < 16) {
                              return 'Enter a valid card number';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _cardNameController,
                          decoration: const InputDecoration(
                            labelText: 'Name on card',
                            prefixIcon: Icon(Icons.person_outline_rounded),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Enter the cardholder name';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _expiryController,
                                decoration: const InputDecoration(
                                  labelText: 'Expiry',
                                  hintText: 'MM/YY',
                                ),
                                validator: (value) {
                                  if (value == null ||
                                      value.trim().length < 5) {
                                    return 'Invalid expiry';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextFormField(
                                controller: _cvvController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'CVV',
                                ),
                                validator: (value) {
                                  if (value == null ||
                                      value.trim().length < 3) {
                                    return 'Invalid CVV';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ] else if (draft.paymentMethod ==
                          PaymentMethod.bankTransfer) ...[
                        TextFormField(
                          controller: _accountNameController,
                          decoration: const InputDecoration(
                            labelText: 'Account name',
                            prefixIcon: Icon(Icons.account_balance_rounded),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Enter the account name';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F8FC),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Text(
                            'Bank transfer is mocked. A reference will be generated instantly after review.',
                          ),
                        ),
                      ] else ...[
                        TextFormField(
                          controller: _walletIdController,
                          decoration: const InputDecoration(
                            labelText: 'Wallet ID',
                            prefixIcon: Icon(Icons.wallet_rounded),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().length < 6) {
                              return 'Enter your wallet ID';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F8FC),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Text(
                            'Wallet balance is simulated for this prototype checkout.',
                          ),
                        ),
                      ],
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
                        'Booking summary',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _SummaryRow(label: 'Stay', value: draft.rental.title),
                      const SizedBox(height: 10),
                      _SummaryRow(
                        label: 'Dates',
                        value:
                            '${DateFormat('MMM d').format(draft.startDate)} - ${DateFormat('MMM d, y').format(draft.endDate)}',
                      ),
                      const SizedBox(height: 10),
                      _SummaryRow(label: 'Guests', value: '${draft.guests}'),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Divider(),
                      ),
                      _SummaryRow(
                        label: 'Total payable',
                        value: currency.format(draft.total),
                        emphasize: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isProcessing ? null : _submit,
                child: _isProcessing
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text('Pay ${currency.format(draft.total)}'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(label, style: style)),
        const SizedBox(width: 16),
        Flexible(
          child: Text(value, textAlign: TextAlign.right, style: style),
        ),
      ],
    );
  }
}
