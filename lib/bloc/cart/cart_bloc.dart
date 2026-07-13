import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/cart_item.dart';
import '../../models/food.dart';

part 'cart_event.dart';
part 'cart_state.dart';

/// Owns the cart contents. Every screen reads the cart through this bloc, so
/// the badge, the stepper and the totals can never disagree with each other.
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<CartItemAdded>(_onItemAdded);
    on<CartItemRemoved>(_onItemRemoved);
    on<CartQuantityChanged>(_onQuantityChanged);
    on<CartCleared>((_, emit) => emit(const CartState()));
  }

  void _onItemAdded(CartItemAdded event, Emitter<CartState> emit) {
    final items = [...state.items];
    final index = items.indexWhere((item) => item.food.id == event.food.id);

    if (index == -1) {
      items.add(CartItem(food: event.food, quantity: event.quantity));
    } else {
      final existing = items[index];
      items[index] = existing.copyWith(
        quantity: existing.quantity + event.quantity,
      );
    }

    emit(state.copyWith(items: items));
  }

  void _onItemRemoved(CartItemRemoved event, Emitter<CartState> emit) {
    final items = state.items
        .where((item) => item.food.id != event.foodId)
        .toList();
    emit(state.copyWith(items: items));
  }

  void _onQuantityChanged(
    CartQuantityChanged event,
    Emitter<CartState> emit,
  ) {
    if (event.quantity <= 0) {
      add(CartItemRemoved(event.foodId));
      return;
    }

    final items = state.items
        .map(
          (item) => item.food.id == event.foodId
              ? item.copyWith(quantity: event.quantity)
              : item,
        )
        .toList();

    emit(state.copyWith(items: items));
  }
}
