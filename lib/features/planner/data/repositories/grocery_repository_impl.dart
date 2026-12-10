import 'package:grocify/features/planner/data/datasources/grocery_remote_datasource.dart';
import 'package:grocify/features/planner/domain/entities/grocery.dart';
import 'package:grocify/features/planner/domain/repositories/grocery_repository.dart';

class GroceryRepositoryImpl implements GroceryRepository {
  final GroceryRemoteDatasource groceryRemoteDataSource;

  const GroceryRepositoryImpl(this.groceryRemoteDataSource);

  @override
  Future<Grocery> create({
    required String name,
    required int quantity,
    required String category,
    required String priority,
    required String status,
    required String ownerId,
  }) async {
    try {
      final response = await groceryRemoteDataSource.create(
        name: name,
        quantity: quantity,
        category: category,
        priority: priority,
        status: status,
        ownerId: ownerId,
      );
      return response;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<Grocery>> getAllUserGroceries({required String ownerId}) async {
    try {
      return await groceryRemoteDataSource.getAllUserGroceries(
        ownerId: ownerId,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> deleteAllCompletedUserGroceries({
    required String ownerId,
  }) async {
    try {
      return await groceryRemoteDataSource.deleteAllUserCompletedGroceries(
        ownerId: ownerId,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> updateGroceryStatusById({required String id}) async {
    try {
      return await groceryRemoteDataSource.updateGroceryStatusById(id: id);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
