import 'package:grocify/features/planner/domain/repositories/grocery_repository.dart';

class CreateGroceryParams {
  final String id;
  final String name;
  final int quantity;
  final String category;
  final String priority;

  CreateGroceryParams({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
    required this.priority,
  });
}

class CreateGrocery {
  final GroceryRepository repository;

  const CreateGrocery(this.repository);

  Future<void> call(CreateGroceryParams params) async {
    return await repository.create(
      id: params.id,
      name: params.name,
      quantity: params.quantity,
      category: params.category,
      priority: params.priority,
    );
  }
}
