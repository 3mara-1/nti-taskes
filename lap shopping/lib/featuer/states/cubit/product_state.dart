part of 'product_cubit.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

final class Productloading extends ProductState {
   @override
  List<Object> get props => [];
}
class Prodcutloaded extends ProductState{
  final List<ProductsModel> products;
  const Prodcutloaded(this.products);
 @override
  List<Object> get props => [products];
 }
 class ProductError extends ProductState{
  final String error;
  const ProductError(this.error);
  @override
  List<Object> get props => [error];
 }
 

