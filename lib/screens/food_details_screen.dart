import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/cart/cart_bloc.dart';
import '../core/app_theme.dart';
import '../models/food.dart';
import '../widgets/primary_button.dart';
import '../widgets/quantity_stepper.dart';
import 'cart_screen.dart';

class FoodDetailsScreen extends StatefulWidget {
  const FoodDetailsScreen({super.key, required this.food});

  final Food food;

  @override
  State<FoodDetailsScreen> createState() => _FoodDetailsScreenState();
}

class _FoodDetailsScreenState extends State<FoodDetailsScreen> {
  /// Local to this screen: it is the amount the user is about to add, and only
  /// becomes cart state once they press the button.
  int _quantity = 1;

  /// The snackbar outlives this screen, so its action can still fire while the
  /// cart is already on top. Only push when this screen is the visible one,
  /// otherwise a second, identical cart would be stacked on the first.
  void _openCart() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final isVisible = ModalRoute.of(context)?.isCurrent ?? false;
    if (!isVisible) return;

    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const CartScreen()),
    );
  }

  void _addToCart() {
    context.read<CartBloc>().add(
      CartItemAdded(widget.food, quantity: _quantity),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${widget.food.name} added to cart'),
          backgroundColor: AppColors.dark,
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: 'VIEW CART',
            textColor: AppColors.primary,
            onPressed: _openCart,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final food = widget.food;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: Navigator.of(context).pop,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.field,
                borderRadius: BorderRadius.circular(24),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(food.image, fit: BoxFit.contain),
            ),
            const SizedBox(height: 24),
            Text(
              food.restaurant,
              style: const TextStyle(fontSize: 14, color: AppColors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              food.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              food.description,
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.grey,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(Icons.star, color: AppColors.primary, size: 20),
                const SizedBox(width: 6),
                Text(
                  food.rating.toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 24),
                const Icon(
                  Icons.delivery_dining,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 6),
                const Text(
                  'Free',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 24),
                const Icon(
                  Icons.access_time,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 6),
                Text(
                  '${food.deliveryMinutes} min',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${(food.price * _quantity).toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dark,
                  ),
                ),
                QuantityStepper(
                  quantity: _quantity,
                  onChanged: (value) => setState(() => _quantity = value),
                ),
              ],
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Add to cart', onPressed: _addToCart),
          ],
        ),
      ),
    );
  }
}
