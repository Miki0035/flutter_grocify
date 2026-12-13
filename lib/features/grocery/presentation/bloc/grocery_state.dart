part of 'grocery_bloc.dart';

class GroceryState extends Equatable {
  final List<Grocery> groceries;

  final bool isFetching;
  final bool isCreating;
  final bool isDeleting;

  final bool hasLoadedGroceries;

  final String? updatingGroceryId;

  final String? errorMessage;
  final String? successMessage;

  const GroceryState({
    this.groceries = const [],
    this.isFetching = false,
    this.isCreating = false,
    this.isDeleting = false,
    this.hasLoadedGroceries = false,
    this.updatingGroceryId,
    this.errorMessage,
    this.successMessage,
  });

  GroceryState copyWith({
    List<Grocery>? groceries,
    bool? isFetching,
    bool? isCreating,
    bool? isDeleting,
    bool? hasLoadedGroceries,
    String? updatingGroceryId,
    bool clearUpdatingGroceryId = false,
    String? errorMessage,
    String? successMessage,
    bool clearMessages = false,
  }) {
    return GroceryState(
      groceries: groceries ?? this.groceries,
      isFetching: isFetching ?? this.isFetching,
      isCreating: isCreating ?? this.isCreating,
      isDeleting: isDeleting ?? this.isDeleting,
      hasLoadedGroceries: hasLoadedGroceries ?? this.hasLoadedGroceries,
      updatingGroceryId: clearUpdatingGroceryId
          ? null
          : updatingGroceryId ?? this.updatingGroceryId,
      errorMessage: clearMessages ? null : errorMessage,
      successMessage: clearMessages ? null : successMessage,
    );
  }

  @override
  List<Object?> get props => [
    groceries,
    isFetching,
    isCreating,
    isDeleting,
    updatingGroceryId,
    errorMessage,
    successMessage,
  ];
}

final class GroceryInitial extends GroceryState {}

// Creating operation
final class GroceryCreating extends GroceryState {}

final class GroceryCreateSuccess extends GroceryState {}

final class GroceryCreateFailure extends GroceryState {
  final String message;

  const GroceryCreateFailure(this.message);
}

// Fetching all user Grocery

final class GroceryFetching extends GroceryState {}

final class GroceryGetAllGroceryFailure extends GroceryState {
  final String message;
  const GroceryGetAllGroceryFailure(this.message);
}

// final class GroceryGetAllGrocerySuccess extends GroceryState {
//   final List<Grocery> groceries;

//   const GroceryGetAllGrocerySuccess(this.groceries);

//   @override
//   List<Object> get props => [groceries];
// }

// Deleting Completed Grocery operation

final class GroceryDeleting extends GroceryState {}

final class GroceryDeleteUserStatusCompletedSuccess extends GroceryState {}

final class GroceryDeleteCompletedStatusFailure extends GroceryState {
  final String message;

  const GroceryDeleteCompletedStatusFailure(this.message);
}

// Updating Single Grocery operation

final class GroceryUpdatingStatus extends GroceryState {}

final class GroceryUpdateStatusSuccess extends GroceryState {}

final class GroceryUpdatingGroceryStatusFailure extends GroceryState {
  final String message;

  const GroceryUpdatingGroceryStatusFailure(this.message);
}
