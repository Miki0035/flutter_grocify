part of 'grocery_bloc.dart';

sealed class GroceryState extends Equatable {
  const GroceryState();

  @override
  List<Object?> get props => [];
}

// Creating a Grocery
final class GroceryCreateInitial extends GroceryState {}

final class GroceryLoading extends GroceryState {}

final class GroceryCreateFailure extends GroceryState {
  final String message;

  const GroceryCreateFailure(this.message);
}

final class GroceryCreateSuccess extends GroceryState {}

// Getting all user Grocery
final class GroceryGetAllGroceryInitial extends GroceryState {}

final class GroceryGetAllGroceryFailure extends GroceryState {
  final String message;
  const GroceryGetAllGroceryFailure(this.message);
}

final class GroceryGetAllGrocerySuccess extends GroceryState {
  final List<Grocery> groceries;

  const GroceryGetAllGrocerySuccess(this.groceries);

  @override
  List<Object> get props => [groceries];
}

final class GroceryDeleteCompletedGroceriesInitial extends GroceryState {}

final class GroceryDeleteCompletedGroceriesSuccess extends GroceryState {}

final class GroceryDeleteCompletedGroceriesFailure extends GroceryState {
  final String message;

  const GroceryDeleteCompletedGroceriesFailure(this.message);
}
