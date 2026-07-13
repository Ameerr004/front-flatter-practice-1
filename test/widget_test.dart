import 'package:flutter_introducation/bloc/cart/cart_bloc.dart';
import 'package:flutter_introducation/models/food.dart';
import 'package:flutter_test/flutter_test.dart';

const _burger = Food(
  id: 'burger-1',
  name: 'Beef Burger',
  restaurant: 'Uttora Coffee House',
  description: 'Double beef patty.',
  price: 8.5,
  rating: 4.7,
  deliveryMinutes: 20,
  image: 'assets/images/burger.png',
);

void main() {
  group('CartBloc', () {
    test('adding the same dish twice bumps quantity instead of adding a row',
        () async {
      final bloc = CartBloc()
        ..add(const CartItemAdded(_burger))
        ..add(const CartItemAdded(_burger, quantity: 2));
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.items.length, 1);
      expect(bloc.state.quantityOf('burger-1'), 3);
      expect(bloc.state.subtotal, 25.5);
    });

    test('dropping the quantity to zero removes the item', () async {
      final bloc = CartBloc()..add(const CartItemAdded(_burger));
      await Future<void>.delayed(Duration.zero);

      bloc.add(const CartQuantityChanged('burger-1', 0));
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.isEmpty, isTrue);
      expect(bloc.state.subtotal, 0);
    });
  });
}
