import 'package:appwrite/appwrite.dart';
import 'package:grocify/features/planner/data/datasources/grocery_remote_datasource.dart';
import 'package:grocify/features/planner/data/models/grocery_model.dart';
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
    required String ownerId,
  }) async {
    try {
      GroceryModel model = GroceryModel(
        id: ID.unique(),
        name: name,
        quantity: quantity,
        category: category,
        priority: priority,
        ownerId: ownerId,
      );

      final response = await groceryRemoteDataSource.create(model);
      return response;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
