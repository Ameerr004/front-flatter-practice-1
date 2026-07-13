part of 'food_bloc.dart';

sealed class FoodEvent extends Equatable {
  const FoodEvent();

  @override
  List<Object?> get props => [];
}

/// Asks the repository for the list of dishes.
class FoodRequested extends FoodEvent {
  const FoodRequested();
}
