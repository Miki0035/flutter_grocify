class Grocery {
  final String id;
  final String name;
  final int quantity;
  final String category;
  final String priority;
  final String status;
  final String ownerId;
  final DateTime? createdAt;
  final DateTime updatedAt;

  const Grocery({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
    required this.priority,
    required this.status,
    required this.ownerId,
    this.createdAt,
    required this.updatedAt,
  });
}
