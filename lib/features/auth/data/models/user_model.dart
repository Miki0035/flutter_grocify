import 'package:grocify/features/auth/domain/entities/user.dart';
import 'package:appwrite/models.dart' as models;

class UserModel extends AppUser {
  UserModel({required super.id, required super.name, required super.email});

  factory UserModel.fromJson(models.User user) {
    return UserModel(id: user.$id, name: user.name, email: user.email);
  }
}
