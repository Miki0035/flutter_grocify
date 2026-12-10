import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/features/planner/domain/entities/grocery.dart';
import 'package:grocify/features/planner/domain/params/create_grocery_params.dart';
import 'package:grocify/features/planner/domain/usecases/create_grocery.dart';
import 'package:grocify/features/planner/domain/usecases/delete_all_completed_groceries.dart';
import 'package:grocify/features/planner/domain/usecases/get_all_user_groceries.dart';
import 'package:grocify/features/planner/domain/usecases/update_grocery_status_by_id.dart';

part 'grocery_event.dart';
part 'grocery_state.dart';

class GroceryBloc extends Bloc<GroceryEvent, GroceryState> {
  // usecases
  final CreateGrocery _createGrocery;
  final GetAllUserGroceries _getAllUserGroceries;
  final DeleteAllCompletedGroceries _deleteAllCompletedGroceries;
  final UpdateGroceryStatusById _updateGroceryStatusById;

  GroceryBloc({
    required CreateGrocery createGrocery,
    required GetAllUserGroceries getAllUserGroceries,
    required DeleteAllCompletedGroceries deleteAllCompletedGroceries,
    required UpdateGroceryStatusById updateGroceryStatusById,
  }) : _updateGroceryStatusById = updateGroceryStatusById,
       _createGrocery = createGrocery,
       _getAllUserGroceries = getAllUserGroceries,
       _deleteAllCompletedGroceries = deleteAllCompletedGroceries,
       super(GroceryInitial()) {
    on<GroceryCreate>(_onCreateGrocery);
    on<GroceryGetAllGroceries>(_onGetAllUserGroceries);
    on<GroceryDeleteAllCompletedGroceries>(_onDeleteAllCompletedGroceries);
    on<GroceryUpdateUserGroceryStatus>(_onUpdateUserGroceryStatus);
  }

  void _onCreateGrocery(GroceryCreate event, Emitter<GroceryState> emit) async {
    // emit(GroceryCreating());
    emit(state.copyWith(isCreating: true, clearMessages: true));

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
      emit(
        state.copyWith(
          isCreating: false,
          successMessage: 'Grocery successfully created.',
        ),
      );

      // emit(GroceryCreateSuccess());
    } catch (e) {
      // emit(GroceryCreateFailure(e.toString()));
      emit(state.copyWith(isCreating: false, errorMessage: e.toString()));
    }
  }

  void _onGetAllUserGroceries(
    GroceryGetAllGroceries event,
    Emitter<GroceryState> emit,
  ) async {
    // emit(GroceryFetching());
    emit(state.copyWith(isFetching: true, clearMessages: true));

    try {
      final groceries = await _getAllUserGroceries(event.ownerId);
      emit(
        state.copyWith(
          groceries: groceries,
          isFetching: false,
          hasLoadedGroceries: true,
        ),
      );

      // emit(GroceryGetAllGrocerySuccess(groceries));
    } catch (e) {
      // emit(GroceryGetAllGroceryFailure(e.toString()));
      emit(
        state.copyWith(
          groceries: [],
          isFetching: false,
          hasLoadedGroceries: true,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onDeleteAllCompletedGroceries(
    GroceryDeleteAllCompletedGroceries event,
    Emitter<GroceryState> emit,
  ) async {
    // emit(GroceryDeleting());
    emit(state.copyWith(isDeleting: true, clearMessages: true));

    try {
      await _deleteAllCompletedGroceries(event.ownerId);
      emit(GroceryDeleteUserStatusCompletedSuccess());
      emit(
        state.copyWith(
          isDeleting: false,
          successMessage: 'Cleared all completed groceries',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isDeleting: false, errorMessage: e.toString()));
      // emit(GroceryDeleteCompletedStatusFailure(e.toString()));
    }
  }

  void _onUpdateUserGroceryStatus(
    GroceryUpdateUserGroceryStatus event,
    Emitter<GroceryState> emit,
  ) async {
    emit(state.copyWith(updatingGroceryId: event.id, clearMessages: true));

    // emit(GroceryUpdatingStatus());
    try {
      await _updateGroceryStatusById(event.id);
      final updatedGroceries = state.groceries
          .where((grocery) => grocery.id != event.id)
          .toList();
      // emit(GroceryUpdateStatusSuccess());
      emit(
        state.copyWith(
          groceries: updatedGroceries,
          clearUpdatingGroceryId: true,
          successMessage: 'Grocery completed',
        ),
      );
    } catch (e) {
      // emit(GroceryUpdatingGroceryStatusFailure(e.toString()));
      emit(
        state.copyWith(
          clearUpdatingGroceryId: true,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
