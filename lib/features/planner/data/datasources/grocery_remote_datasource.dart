import 'package:appwrite/appwrite.dart';
import 'package:grocify/config/env/env.dart';
import 'package:grocify/features/planner/data/models/grocery_model.dart';

// Abstraction layer for datasource
abstract class GroceryRemoteDatasource {
  Future<GroceryModel> create(GroceryModel grocery);
}

class GroceryRemoteDataSourceImpl implements GroceryRemoteDatasource {
  final TablesDB db;

  GroceryRemoteDataSourceImpl(this.db);

  @override
  Future<GroceryModel> create(GroceryModel grocery) async {
    try {
      final groceryData = await db.createRow(
        databaseId: Env.databaseId,
        tableId: Env.tableId,
        rowId: grocery.id,
        data: grocery.toJson(),
      );
      return GroceryModel.fromJson(groceryData.data);
    } on AppwriteException catch (_) {
      rethrow;
    }
  }
}
