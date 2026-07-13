part of 'food_bloc.dart';

enum FoodStatus { initial, loading, success, failure }

class FoodState extends Equatable {
  const FoodState({
    this.status = FoodStatus.initial,
    this.foods = const [],
    this.error,
  });

  final FoodStatus status;
  final List<Food> foods;
  final String? error;

  FoodState copyWith({
    FoodStatus? status,
    List<Food>? foods,
    String? error,
  }) {
    return FoodState(
      status: status ?? this.status,
      foods: foods ?? this.foods,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, foods, error];
}
