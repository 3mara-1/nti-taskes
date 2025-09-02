import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:learn6/featuer/home/models/products.dart';
import 'package:learn6/featuer/home/repository/auth/data/api_repo.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(Productloading());
  ApiRepo api = ApiRepo();
  getfinalProducts() async {
    final List<ProductsModel> product = await api.getproduct();
    emit(Prodcutloaded(product));
    // print(product);
  }
}
