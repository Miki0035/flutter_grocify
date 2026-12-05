part of 'grocery_bloc.dart';

sealed class GroceryEvent extends Equatable {
  const GroceryEvent();

  @override
  List<Object> get props => [];
}

final class GroceryCreate extends GroceryEvent {
  final String name;
  final String category;
  final int quantity;
  final String priority;
  final String ownerId;

  const GroceryCreate({
    required this.name,
    required this.category,
    required this.quantity,
    required this.priority,
    required this.ownerId,
  });
}
