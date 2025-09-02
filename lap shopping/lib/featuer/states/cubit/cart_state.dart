part of 'cart_cubit.dart';

sealed class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

final class CartInitial extends CartState {}

final class CartLoading extends CartState {}

final class AddSuccess extends CartState {}

final class DeleteSuccess extends CartState {}

final class Success extends CartState {
  final List<ProductsModel> list;
  Success(this.list);
  
  @override
  List<Object> get props => [list];
}

final class CartError extends CartState {
  final String message;
  CartError(this.message);
  
  @override
  List<Object> get props => [message];
}