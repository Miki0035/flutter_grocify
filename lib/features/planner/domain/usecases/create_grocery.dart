import 'package:grocify/features/planner/domain/entities/grocery.dart';
import 'package:grocify/features/planner/domain/repositories/grocery_repository.dart';

class CreateGroceryParams {
  final String ownerId;
  final String name;
  final int quantity;
  final String category;
  final String priority;

  CreateGroceryParams({
    required this.name,
    required this.quantity,
    required this.category,
    required this.priority,
    required this.ownerId,
  });
}

class CreateGrocery {
  final GroceryRepository repository;

  const CreateGrocery(this.repository);

  Future<Grocery> call(CreateGroceryParams params) async {
    return await repository.create(
      name: params.name,
      quantity: params.quantity,
      category: params.category,
      priority: params.priority,
      ownerId: params.ownerId,
    );
  }
}
