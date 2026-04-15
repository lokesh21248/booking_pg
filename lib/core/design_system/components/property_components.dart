import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../foundations/app_colors.dart';
import '../foundations/app_radius.dart';
import '../foundations/app_shadows.dart';
import '../foundations/app_spacing.dart';

/// Amenity Chip component
class AmenityChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const AmenityChip({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          color: selected ? AppColors.primaryBackground : AppColors.white,
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: selected ? AppShadows.soft : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? AppColors.primary : AppColors.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color:
                    selected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Review card component
class ReviewCard extends StatelessWidget {
  final String authorName;
  final String authorImage;
  final double rating;
  final String reviewText;
  final String date;

  const ReviewCard({
    required this.authorName,
    required this.authorImage,
    required this.rating,
    required this.reviewText,
    required this.date,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.md),
        color: AppColors.white,
        boxShadow: AppShadows.soft,
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row: Avatar, Name, Date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.surfaceMuted,
                    backgroundImage: NetworkImage(authorImage),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        authorName,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        date,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    Icons.star_rounded,
                    size: 14,
                    color: index < rating.toInt()
                        ? Color(0xFFFFD700)
                        : AppColors.gray300,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          // Review text
          Text(
            reviewText,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ];
      ),
    );
  }
}

/// Price summary component
class PriceSummary extends StatelessWidget {
  final double pricePerNight;
  final int numberOfNights;
  final double serviceFee;
  final double taxAmount;

  const PriceSummary({
    required this.pricePerNight,
    required this.numberOfNights,
    this.serviceFee = 15.0,
    this.taxAmount = 0.0,
    Key? key,
  }) : super(key: key);

  double get subtotal => pricePerNight * numberOfNights;
  double get total => subtotal + serviceFee + taxAmount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.md),
        color: AppColors.surfaceMuted,
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Heading
          Text(
            'Price Breakdown',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          // Price items
          _PriceItem(
            label: '\$${pricePerNight.toStringAsFixed(2)} × $numberOfNights nights',
            value: '\$${subtotal.toStringAsFixed(2)}',
          ),
          const SizedBox(height: AppSpacing.sm),
          _PriceItem(
            label: 'Service Fee',
            value: '\$${serviceFee.toStringAsFixed(2)}',
          ),
          if (taxAmount > 0) ...[
            const SizedBox(height: AppSpacing.sm),
            _PriceItem(
              label: 'Tax',
              value: '\$${taxAmount.toStringAsFixed(2)}',
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Container(
            height: 1,
            color: AppColors.border,
          ),
          const SizedBox(height: AppSpacing.md),
          // Total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PriceItem extends StatelessWidget {
  final String label;
  final String value;

  const _PriceItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

/// Rating bar with label
class RatingBar extends StatefulWidget {
  final double initialRating;
  final Function(double) onRatingChanged;
  final int itemCount;

  const RatingBar({
    this.initialRating = 0,
    required this.onRatingChanged,
    this.itemCount = 5,
    Key? key,
  }) : super(key: key);

  @override
  State<RatingBar> createState() => _RatingBarState();
}

class _RatingBarState extends State<RatingBar> {
  late double _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.initialRating;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        widget.itemCount,
        (index) {
          final starValue = index + 1.0;
          return GestureDetector(
            onTap: () {
              setState(() {
                _rating = starValue;
              });
              widget.onRatingChanged(_rating);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Icon(
                _rating >= starValue ? Icons.star_rounded : Icons.star_outline_rounded,
                color:
                    _rating >= starValue
                        ? Color(0xFFFFD700)
                        : AppColors.gray400,
                size: 28,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Status indicator
class StatusIndicator extends StatelessWidget {
  final String label;
  final Color color;
  final bool isActive;

  const StatusIndicator({
    required this.label,
    required this.color,
    this.isActive = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        color: isActive ? color.withValues(alpha: 0.2) : AppColors.gray100,
        border: Border.all(
          color: isActive ? color : AppColors.gray300,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: color,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Progress indicator step
class ProgressStep extends StatelessWidget {
  final int stepNumber;
  final String title;
  final bool isCompleted;
  final bool isActive;

  const ProgressStep({
    required this.stepNumber,
    required this.title,
    this.isCompleted = false,
    this.isActive = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            color:
                isCompleted
                    ? AppColors.success
                    : isActive
                    ? AppColors.primary
                    : AppColors.gray100,
          ),
          child: Center(
            child: isCompleted
                ? const Icon(
                  Icons.check_rounded,
                  color: AppColors.white,
                  size: 20,
                )
                : Text(
                  stepNumber.toString(),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color:
                        isActive ? AppColors.white : AppColors.textSecondary,
                  ),
                ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isActive ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
