import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/food.dart';
import '../../repository/food_repository.dart';

part 'food_event.dart';
part 'food_state.dart';

/// Loads the menu through [FoodRepository] and exposes it as a state the
/// widgets can switch on: loading, success or failure.
class FoodBloc extends Bloc<FoodEvent, FoodState> {
  FoodBloc(this._repository) : super(const FoodState()) {
    on<FoodRequested>(_onFoodRequested);
  }

  final FoodRepository _repository;

  Future<void> _onFoodRequested(
    FoodRequested event,
    Emitter<FoodState> emit,
  ) async {
    emit(state.copyWith(status: FoodStatus.loading));
    try {
      final foods = await _repository.fetchFoods();
      emit(state.copyWith(status: FoodStatus.success, foods: foods));
    } catch (e) {
      emit(state.copyWith(status: FoodStatus.failure, error: e.toString()));
    }
  }
}
