import 'package:grocify/features/planner/domain/repositories/grocery_repository.dart';

class UpdateGroceryStatusById {
  final GroceryRepository repository;

  const UpdateGroceryStatusById(this.repository);

  Future<void> call(String id) async {
    return await repository.updateGroceryStatusById(id: id);
  }
}
