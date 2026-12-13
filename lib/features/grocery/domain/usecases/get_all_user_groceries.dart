import 'package:grocify/features/grocery/domain/entities/grocery.dart';
import 'package:grocify/features/grocery/domain/repositories/grocery_repository.dart';

class GetAllUserGroceries {
  final GroceryRepository repository;

  GetAllUserGroceries(this.repository);

  Future<List<Grocery>> call(String ownerId) async {
    return await repository.getAllUserGroceries(ownerId: ownerId);
  }
}
