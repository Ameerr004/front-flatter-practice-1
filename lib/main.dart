import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/cart/cart_bloc.dart';
import 'bloc/food/food_bloc.dart';
import 'core/app_theme.dart';
import 'repository/food_repository.dart';
import 'screens/splash_screen.dart';

void main() => runApp(const FoodDeliveryApp());

class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => const FoodRepository(),
      child: MultiBlocProvider(
        providers: [
          // The menu is fetched once, up front; the cart lives for the whole
          // session so every screen sees the same contents.
          BlocProvider(
            create: (context) =>
                FoodBloc(context.read<FoodRepository>())
                  ..add(const FoodRequested()),
          ),
          BlocProvider(create: (_) => CartBloc()),
        ],
        child: MaterialApp(
          title: 'Food Delivery',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(),
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
