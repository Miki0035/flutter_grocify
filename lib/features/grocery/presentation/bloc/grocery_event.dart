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

// Fetching grocery
final class GroceryGetAllGroceries extends GroceryEvent {
  final String ownerId;

  const GroceryGetAllGroceries({required this.ownerId});
}

// Deleting completed grocery
final class GroceryDeleteAllCompletedGroceries extends GroceryEvent {
  final String ownerId;

  const GroceryDeleteAllCompletedGroceries({required this.ownerId});
}

// Updating grocery status
final class GroceryUpdateUserGroceryStatus extends GroceryEvent {
  final String id;

  const GroceryUpdateUserGroceryStatus({required this.id});
}
