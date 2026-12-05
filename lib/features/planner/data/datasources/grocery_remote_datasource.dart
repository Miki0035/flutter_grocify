import 'package:grocify/features/planner/data/models/grocery_model.dart';

abstract class GroceryRemoteDatasource {
  Future<GroceryModel> create(GroceryModel grocery);
}



class 