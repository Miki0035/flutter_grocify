import 'package:grocify/features/planner/domain/entities/grocery.dart';
import 'package:grocify/features/planner/domain/repositories/grocery_repository.dart';

class GetAllUserGroceries {
  final GroceryRepository repository;

  GetAllUserGroceries(this.repository);

  Future<List<Grocery>> call(String ownerId) async {
    return await repository.getAllUserGroceries(ownerId: ownerId);
  }
}
