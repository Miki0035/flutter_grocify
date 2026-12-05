import 'package:grocify/features/planner/domain/entities/grocery.dart';

class GroceryModel extends Grocery {
  GroceryModel({
    required super.id,
    required super.name,
    required super.quantity,
    required super.category,
    required super.priority,
    required super.ownerId,
  });

  factory GroceryModel.fromJson(Map<String, dynamic> map) {
    return GroceryModel(
      id: map['id'] as String,
      name: map['name'] as String,
      quantity: map['quantity'] as int,
      category: map['category'] as String,
      priority: map['priority'] as String,
      ownerId: map['owner_id'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'category': category,
      'priority': priority,
      'owner_id': ownerId,
    };
  }
}
