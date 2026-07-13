import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/app_theme.dart';
import '../../models/food.dart';

part 'food_event.dart';
part 'food_state.dart';

/// Loads the menu and exposes it as a state the widgets can switch on:
/// loading, success or failure.
class FoodBloc extends Bloc<FoodEvent, FoodState> {
  FoodBloc() : super(const FoodState()) {
    on<FoodRequested>(_onFoodRequested);
  }

  /// The menu is local for now. If this ever comes from an API, this is the
  /// method that changes; nothing else in the app has to.
  Future<List<Food>> _fetchFoods() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return const [
      Food(
        id: 'burger-1',
        name: 'Beef Burger',
        restaurant: 'Uttora Coffee House',
        description:
            'Double beef patty with bacon, cheddar, fresh lettuce and tomato, '
            'stacked in a toasted sesame bun.',
        price: 8.5,
        rating: 4.7,
        deliveryMinutes: 20,
        image: AppAssets.burger,
      ),
      Food(
        id: 'pizza-1',
        name: 'Pizza Calzone European',
        restaurant: 'Rose Garden Restaurant',
        description:
            'Prosciutto e funghi is a pizza variety topped with tomato sauce, '
            'mozzarella, mushrooms and ham.',
        price: 12.0,
        rating: 4.5,
        deliveryMinutes: 25,
        image: AppAssets.pizza,
      ),
      Food(
        id: 'burger-2',
        name: 'Cheese Burger',
        restaurant: 'Café de Noir',
        description:
            'Classic cheeseburger with melted cheddar, pickles and our house '
            'sauce.',
        price: 6.75,
        rating: 4.3,
        deliveryMinutes: 15,
        image: AppAssets.burger,
      ),
    ];
  }

  Future<void> _onFoodRequested(
    FoodRequested event,
    Emitter<FoodState> emit,
  ) async {
    emit(state.copyWith(status: FoodStatus.loading));
    try {
      final foods = await _fetchFoods();
      emit(state.copyWith(status: FoodStatus.success, foods: foods));
    } catch (e) {
      emit(state.copyWith(status: FoodStatus.failure, error: e.toString()));
    }
  }
}
