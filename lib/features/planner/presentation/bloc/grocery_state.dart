part of 'grocery_bloc.dart';

sealed class GroceryState extends Equatable {
  const GroceryState();

  @override
  List<Object> get props => [];
}

final class GroceryCreateInitial extends GroceryState {}

final class GroceryCreateLoading extends GroceryState {}

final class GroceryCreateFailure extends GroceryState {
  final String message;

  const GroceryCreateFailure(this.message);
}

final class GroceryCreateSuccess extends GroceryState {}
