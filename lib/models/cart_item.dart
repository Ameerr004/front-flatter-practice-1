import 'package:equatable/equatable.dart';

import 'food.dart';

/// A dish in the cart together with how many of it were ordered.
class CartItem extends Equatable {
  const CartItem({required this.food, this.quantity = 1});

  final Food food;
  final int quantity;

  double get total => (food.price ?? 0) * quantity;

  CartItem copyWith({int? quantity}) =>
      CartItem(food: food, quantity: quantity ?? this.quantity);

  @override
  List<Object?> get props => [food, quantity];
}
