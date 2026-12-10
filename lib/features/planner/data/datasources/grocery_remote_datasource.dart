import 'package:appwrite/appwrite.dart';
import 'package:grocify/config/env/env.dart';
import 'package:grocify/features/planner/data/models/grocery_model.dart';

// Abstraction layer for datasource
abstract class GroceryRemoteDatasource {
  Future<GroceryModel> create({
    required String name,
    required int quantity,
    required String category,
    required String priority,
    required String status,
    required String ownerId,
  });

  Future<List<GroceryModel>> getAllUserGroceries({required String ownerId});
  Future<void> deleteAllUserCompletedGroceries({required String ownerId});
  Future<void> updateGroceryStatusById({required String id});
}

class GroceryRemoteDataSourceImpl implements GroceryRemoteDatasource {
  final TablesDB db;

  GroceryRemoteDataSourceImpl(this.db);

  @override
  Future<GroceryModel> create({
    required String name,
    required int quantity,
    required String category,
    required String priority,
    required String status,
    required String ownerId,
  }) async {
    try {
      final groceryData = await db.createRow(
        databaseId: Env.databaseId,
        tableId: Env.tableId,
        rowId: ID.unique(),
        data: {
          "name": name,
          "quantity": quantity,
          "category": category,
          "priority": priority,
          "status": status,
          "owner_id": ownerId,
        },
      );
      return GroceryModel.fromJson(groceryData);
    } on AppwriteException catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<GroceryModel>> getAllUserGroceries({
    required String ownerId,
  }) async {
    try {
      final allGroceries = await db.listRows(
        databaseId: Env.databaseId,
        tableId: Env.tableId,
        queries: [
          Query.equal('owner_id', ownerId),
          Query.equal('status', 'pending'),
        ],
      );

      final listGroceryModel = allGroceries.rows
          .map((grocery) => GroceryModel.fromJson(grocery))
          .toList();

      return listGroceryModel;
    } on AppwriteException catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> deleteAllUserCompletedGroceries({
    required String ownerId,
  }) async {
    try {
      final allCompleteGroceries = await db.listRows(
        databaseId: Env.databaseId,
        tableId: Env.tableId,
        queries: [
          Query.equal('owner_id', ownerId),
          Query.equal('status', 'completed'),
        ],
      );

      await Future.wait(
        allCompleteGroceries.rows.map((grocery) {
          return db.deleteRow(
            databaseId: Env.databaseId,
            tableId: Env.tableId,
            rowId: grocery.$id,
          );
        }),
      );
    } on AppwriteException catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> updateGroceryStatusById({required String id}) async {
    try {
      await db.updateRow(
        databaseId: Env.databaseId,
        tableId: Env.tableId,
        rowId: id,
        data: {'status': 'completed'},
      );
    } on AppwriteException catch (_) {
      rethrow;
    }
  }
}
