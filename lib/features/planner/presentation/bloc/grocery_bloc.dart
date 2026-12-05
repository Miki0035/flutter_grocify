import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/features/planner/domain/params/create_grocery_params.dart';
import 'package:grocify/features/planner/domain/usecases/create_grocery.dart';

part 'grocery_event.dart';
part 'grocery_state.dart';

class GroceryBloc extends Bloc<GroceryEvent, GroceryState> {
  // usecases
  final CreateGrocery _createGrocery;

  GroceryBloc({required CreateGrocery createGrocery})
    : _createGrocery = createGrocery,
      super(GroceryCreateInitial()) {
    on<GroceryEvent>((event, emit) => emit(GroceryCreateLoading()));
    on<GroceryCreate>(_onCreateGrocery);
  }

  void _onCreateGrocery(GroceryCreate event, Emitter<GroceryState> emit) async {
    try {
      await _createGrocery(
        CreateGroceryParams(
          name: event.name,
          category: event.category,
          quantity: event.quantity,
          priority: event.priority,
          ownerId: event.ownerId,
        ),
      );
      emit(GroceryCreateSuccess());
    } catch (e) {
      emit(GroceryCreateFailure(e.toString()));
    }
  }
}
