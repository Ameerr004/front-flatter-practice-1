part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

/// Adds [food] to the cart, or bumps its quantity if it is already there.
class CartItemAdded extends CartEvent {
  const CartItemAdded(this.food, {this.quantity = 1});

  final Food food;
  final int quantity;

  @override
  List<Object?> get props => [food, quantity];
}

/// Removes a dish from the cart entirely, whatever its quantity.
class CartItemRemoved extends CartEvent {
  const CartItemRemoved(this.foodId);

  final String foodId;

  @override
  List<Object?> get props => [foodId];
}

/// Empties the cart, e.g. once an order has been placed.
class CartCleared extends CartEvent {
  const CartCleared();
}

/// Changes the quantity of a dish already in the cart.
///
/// Dropping to zero removes the item, which is what the design's stepper does.
class CartQuantityChanged extends CartEvent {
  const CartQuantityChanged(this.foodId, this.quantity);

  final String foodId;
  final int quantity;

  @override
  List<Object?> get props => [foodId, quantity];
}
