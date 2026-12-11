import 'package:appwrite/models.dart';
import 'package:grocify/features/planner/domain/entities/grocery.dart';

class GroceryModel extends Grocery {
  const GroceryModel({
    required super.id,
    required super.name,
    required super.quantity,
    required super.category,
    required super.priority,
    required super.status,
    required super.ownerId,
    required super.createdAt,
    required super.updatedAt,
  });

  factory GroceryModel.fromJson(Row record) {
    return GroceryModel(
      id: record.$id,
      name: record.data['name'] as String,
      quantity: record.data['quantity'] as int,
      category: record.data['category'] as String,
      priority: record.data['priority'] as String,
      status: record.data['status'] as String,
      ownerId: record.data['owner_id'] as String,
      createdAt: DateTime.parse(record.$createdAt),
      updatedAt: record.data['\$updatedAt'] == null
          ? DateTime.now()
          : DateTime.parse(record.data['\$updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'category': category,
      'priority': priority,
      'status': status,
      'owner_id': ownerId,
      '\$createdAt': createdAt,
      '\$updatedAt': updatedAt,
    };
  }
}
