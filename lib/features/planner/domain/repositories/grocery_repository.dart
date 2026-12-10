import 'package:grocify/features/planner/domain/entities/grocery.dart';

abstract interface class GroceryRepository {
  Future<Grocery> create({
    required String ownerId,
    required String name,
    required int quantity,
    required String category,
    required String priority,
    required String status,
  });

  Future<List<Grocery>> getAllUserGroceries({required String ownerId});

  Future<void> deleteAllCompletedUserGroceries({required String ownerId});

  Future<void> updateGroceryStatusById({required String id});
}
