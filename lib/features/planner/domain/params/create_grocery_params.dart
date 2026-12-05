class CreateGroceryParams {
  final String ownerId;
  final String name;
  final int quantity;
  final String category;
  final String priority;

  CreateGroceryParams({
    required this.name,
    required this.quantity,
    required this.category,
    required this.priority,
    required this.ownerId,
  });
}
