abstract interface class GroceryRepository {
  Future<void> create({
    required String id,
    required String name,
    required int quantity,
    required String category,
    required String priority,
  });
}
