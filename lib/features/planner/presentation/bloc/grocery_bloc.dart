import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/features/planner/domain/entities/grocery.dart';
import 'package:grocify/features/planner/domain/params/create_grocery_params.dart';
import 'package:grocify/features/planner/domain/usecases/create_grocery.dart';
import 'package:grocify/features/planner/domain/usecases/delete_all_completed_groceries.dart';
import 'package:grocify/features/planner/domain/usecases/get_all_user_groceries.dart';

part 'grocery_event.dart';
part 'grocery_state.dart';

class GroceryBloc extends Bloc<GroceryEvent, GroceryState> {
  // usecases
  final CreateGrocery _createGrocery;
  final GetAllUserGroceries _getAllUserGroceries;
  final DeleteAllCompletedGroceries _deleteAllCompletedGroceries;

  GroceryBloc({
    required CreateGrocery createGrocery,
    required GetAllUserGroceries getAllUserGroceries,
    required DeleteAllCompletedGroceries deleteAllCompletedGroceries,
  }) : _createGrocery = createGrocery,
       _getAllUserGroceries = getAllUserGroceries,
       _deleteAllCompletedGroceries = deleteAllCompletedGroceries,
       super(GroceryInitial()) {
    on<GroceryCreate>(_onCreateGrocery);
    on<GroceryGetAllGroceries>(_onGetAllUserGroceries);
    on<GroceryDeleteAllCompletedGroceries>(_onDeleteAllCompletedGroceries);
  }

  void _onCreateGrocery(GroceryCreate event, Emitter<GroceryState> emit) async {
    emit(GroceryCreating());
    try {
      await _createGrocery(
        CreateGroceryParams(
          name: event.name,
          category: event.category,
          quantity: event.quantity,
          priority: event.priority,
          status: event.status,
          ownerId: event.ownerId,
        ),
      );
      emit(GroceryCreateSuccess());
    } catch (e) {
      emit(GroceryCreateFailure(e.toString()));
    }
  }

  void _onGetAllUserGroceries(
    GroceryGetAllGroceries event,
    Emitter<GroceryState> emit,
  ) async {
    emit(GroceryFetching());
    try {
      final groceries = await _getAllUserGroceries(event.ownerId);
      emit(GroceryGetAllGrocerySuccess(groceries));
    } catch (e) {
      emit(GroceryGetAllGroceryFailure(e.toString()));
    }
  }

  void _onDeleteAllCompletedGroceries(
    GroceryDeleteAllCompletedGroceries event,
    Emitter<GroceryState> emit,
  ) async {
    emit(GroceryDeleting());
    try {
      await _deleteAllCompletedGroceries(event.ownerId);
      emit(GroceryDeleteAllUserCompletedGroceriesSuccess());
    } catch (e) {
      emit(GroceryDeleteCompletedGroceriesFailure(e.toString()));
    }
  }
}
