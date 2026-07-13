part of 'cart_bloc.dart';

class CartState extends Equatable {
  const CartState({this.items = const []});

  final List<CartItem> items;

  double get subtotal =>
      items.fold(0, (sum, item) => sum + item.total);

  int get itemCount =>
      items.fold(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => items.isEmpty;

  /// Quantity of [foodId] in the cart, or 0 when it is not there.
  int quantityOf(String foodId) {
    for (final item in items) {
      if (item.food.id == foodId) return item.quantity;
    }
    return 0;
  }

  CartState copyWith({List<CartItem>? items}) =>
      CartState(items: items ?? this.items);

  @override
  List<Object?> get props => [items];
}
