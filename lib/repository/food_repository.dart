import '../core/app_theme.dart';
import '../models/food.dart';

/// Source of the dishes shown in the app.
///
/// The data is local for now; swapping this for an HTTP call is the only
/// change the rest of the app would need.
class FoodRepository {
  const FoodRepository();

  Future<List<Food>> fetchFoods() async {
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
}
