part of 'grocery_bloc.dart';

sealed class GroceryState extends Equatable {
  const GroceryState();

  @override
  List<Object?> get props => [];
}

final class GroceryInitial extends GroceryState {}

// Creating operation
final class GroceryCreating extends GroceryState {}

final class GroceryCreateSuccess extends GroceryState {}

final class GroceryCreateFailure extends GroceryState {
  final String message;

  const GroceryCreateFailure(this.message);
}

// Fetching all user Grocery

final class GroceryFetching extends GroceryState {}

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

// Deleting operation

final class GroceryDeleting extends GroceryState {}

final class GroceryDeleteAllUserCompletedGroceriesSuccess
    extends GroceryState {}

final class GroceryDeleteCompletedGroceriesFailure extends GroceryState {
  final String message;

  const GroceryDeleteCompletedGroceriesFailure(this.message);
}
