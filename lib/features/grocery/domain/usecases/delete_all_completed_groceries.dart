import 'package:grocify/features/grocery/domain/repositories/grocery_repository.dart';

class DeleteAllCompletedGroceries {
  final GroceryRepository repository;
  const DeleteAllCompletedGroceries(this.repository);

  Future<void> call(String ownerId) async {
    return await repository.deleteAllCompletedUserGroceries(ownerId: ownerId);
  }
}
