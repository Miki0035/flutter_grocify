part of 'grocery_bloc.dart';

sealed class GroceryEvent extends Equatable {
  const GroceryEvent();

  @override
  List<Object> get props => [];
}

// Creating grocery
final class GroceryCreate extends GroceryEvent {
  final String name;
  final String category;
  final int quantity;
  final String priority;
  final String status;
  final String ownerId;

  const GroceryCreate({
    required this.name,
    required this.category,
    required this.quantity,
    required this.priority,
    required this.ownerId,
    required this.status,
  });
}

// Getting all grocery
final class GroceryGetAllGroceries extends GroceryEvent {
  final String ownerId;

  const GroceryGetAllGroceries({required this.ownerId});
}

// Clearing completed grocery
final class GroceryDeleteAllCompletedGroceries extends GroceryEvent {
  final String ownerId;

  const GroceryDeleteAllCompletedGroceries({required this.ownerId});
}
