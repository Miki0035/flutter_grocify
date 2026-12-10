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

  Grocery copyWith({
    final String? id,
    final String? name,
    final int? quantity,
    final String? category,
    final String? priority,
    final String? status,
    final String? ownerId,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) {
    return Grocery(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      ownerId: ownerId ?? this.ownerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
