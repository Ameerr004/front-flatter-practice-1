import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_introducation/bloc/cart/cart_bloc.dart';
import 'package:flutter_introducation/models/food.dart';
import 'package:flutter_introducation/screens/cart_screen.dart';
import 'package:flutter_introducation/screens/food_details_screen.dart';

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

/// A stand-in for the real home screen: it is the root route, so the cart's
/// "back to home" behaviour can be observed.
class _FakeHome extends StatelessWidget {
  const _FakeHome();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const FoodDetailsScreen(food: _burger),
            ),
          ),
          child: const Text('HOME'),
        ),
      ),
    );
  }
}

Widget _app(CartBloc cart) => BlocProvider.value(
  value: cart,
  child: const MaterialApp(home: _FakeHome()),
);

void main() {
  testWidgets('VIEW CART on the snackbar opens the cart', (tester) async {
    final cart = CartBloc();
    await tester.pumpWidget(_app(cart));

    await tester.tap(find.text('HOME'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('ADD TO CART'));
    await tester.pumpAndSettle();

    expect(find.text('VIEW CART'), findsOneWidget);

    await tester.tap(find.text('VIEW CART'));
    await tester.pumpAndSettle();

    expect(find.byType(CartScreen), findsOneWidget);
    expect(find.text('My Cart'), findsOneWidget);
  });

  testWidgets('placing an order empties the cart and returns home', (
    tester,
  ) async {
    final cart = CartBloc()..add(const CartItemAdded(_burger, quantity: 2));
    await tester.pumpWidget(_app(cart));
    await tester.pumpAndSettle();

    // Open details, then the cart on top of it.
    await tester.tap(find.text('HOME'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ADD TO CART'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('VIEW CART'));
    await tester.pumpAndSettle();

    expect(find.text('PLACE ORDER'), findsOneWidget);
    await tester.tap(find.text('PLACE ORDER'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    // Both the cart and the details screen are gone: we are back on home.
    expect(find.text('HOME'), findsOneWidget);
    expect(find.byType(CartScreen), findsNothing);
    expect(find.byType(FoodDetailsScreen), findsNothing);
    expect(cart.state.isEmpty, isTrue);
  });
}
