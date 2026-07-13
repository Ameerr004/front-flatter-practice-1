import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_theme.dart';
import '../models/food.dart';

/// The reusable dish card from the design.
///
/// It is used on the home list and, in its [FoodCard.compact] form, for the
/// rows inside the cart — one widget, so a change to the dish styling only
/// has to be made in one place.
class FoodCard extends StatelessWidget {
  const FoodCard({super.key, required this.food, this.onTap, this.trailing})
    : _isCompact = false;

  /// Shorter, horizontal variant used by the cart rows.
  const FoodCard.compact({
    super.key,
    required this.food,
    this.onTap,
    this.trailing,
  }) : _isCompact = true;

  final Food food;
  final VoidCallback? onTap;

  /// Optional control shown on the right, e.g. the quantity stepper.
  final Widget? trailing;

  final bool _isCompact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: _isCompact ? _buildCompact() : _buildFull(),
      ),
    );
  }

  Widget _buildFull() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.field,
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias,
          child: food.image?.isNotEmpty == true
              ? Image.asset(food.image ?? '', fit: BoxFit.contain)
              : Container(),
        ),
        const SizedBox(height: 12),
        Text(
          food.name ?? '',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.dark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          food.restaurant ?? '',
          style: const TextStyle(fontSize: 14, color: AppColors.grey),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _Detail(icon: AppAssets.iconStar, label: food.rating.toString()),
            const SizedBox(width: 20),
            _Detail(
              icon: AppAssets.iconWatch,
              label: '${food.deliveryMinutes} min',
            ),
            const Spacer(),
            Text(
              '\$${(food.price ?? 0).toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCompact() {
    return Row(
      children: [
        Container(
          height: 90,
          width: 90,
          decoration: BoxDecoration(
            color: AppColors.field,
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset((food.image ?? ""), fit: BoxFit.contain),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                food.name ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '\$${(food.price ?? 0).toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          icon,
          height: 16,
          colorFilter: const ColorFilter.mode(
            AppColors.primary,
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.dark,
          ),
        ),
      ],
    );
  }
}
