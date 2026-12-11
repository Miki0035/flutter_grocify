import 'package:grocify/features/planner/domain/entities/grocery.dart';
import 'package:grocify/features/planner/domain/params/create_grocery_params.dart';
import 'package:grocify/features/planner/domain/repositories/grocery_repository.dart';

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
      status: params.status,
    );
  }
}
