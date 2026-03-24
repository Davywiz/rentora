import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/models/rental.dart';
import 'app_asset_image.dart';

class RentalCard extends StatelessWidget {
  const RentalCard({
    super.key,
    required this.rental,
    required this.onTap,
    required this.heroTag,
    this.compact = false,
  });

  final Rental rental;
  final VoidCallback onTap;
  final String heroTag;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final currency = NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 0,
    );

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: _RentalImage(
                        rental: rental,
                        heroTag: heroTag,
                        height: double.infinity,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      flex: 4,
                      child: _RentalContent(
                        rental: rental,
                        currency: currency,
                        textTheme: textTheme,
                        compact: true,
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    _RentalImage(
                      rental: rental,
                      heroTag: heroTag,
                      height: 118,
                      width: 112,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: SizedBox(
                        height: 118,
                        child: _RentalContent(
                          rental: rental,
                          currency: currency,
                          textTheme: textTheme,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _RentalImage extends StatelessWidget {
  const _RentalImage({
    required this.rental,
    required this.heroTag,
    required this.height,
    this.width,
  });

  final Rental rental;
  final String heroTag;
  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: heroTag,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFDBEDFF), Color(0xFFF6FBFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppAssetImage(assetPath: rental.imageAsset, fit: BoxFit.cover),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF0F2A57).withValues(alpha: 0.08),
                      Colors.transparent,
                      const Color(0xFF0F2A57).withValues(alpha: 0.18),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RentalContent extends StatelessWidget {
  const _RentalContent({
    required this.rental,
    required this.currency,
    required this.textTheme,
    this.compact = false,
  });

  final Rental rental;
  final NumberFormat currency;
  final TextTheme textTheme;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: compact
          ? MainAxisAlignment.start
          : MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF5FF),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            rental.category.label,
            style: textTheme.labelMedium?.copyWith(
              color: const Color(0xFF215EC9),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (compact) SizedBox(height: compact ? 6 : 8),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rental.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                rental.location,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF66758F),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Icon(Icons.star_rounded, size: 18, color: Color(0xFFFFB23F)),
            const SizedBox(width: 4),
            Text(
              rental.rating.toStringAsFixed(1),
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Flexible(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: currency.format(rental.pricePerNight),
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextSpan(
                      text: ' / night',
                      style: textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF66758F),
                      ),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
