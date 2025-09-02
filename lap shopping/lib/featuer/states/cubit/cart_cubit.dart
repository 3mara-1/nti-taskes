import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:learn6/featuer/home/models/products.dart';
import 'package:learn6/featuer/home/repository/auth/data/api_repo.dart';

part 'cart_state.dart';
class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  ApiRepo api = ApiRepo();

  addCart({required String id}) async {
    try {
      await api.addToCart(Id: id);
      emit(AddSuccess());
      // إعادة تحميل السلة تلقائياً
      await getfinalCart();
    } catch (e) {
      // معالجة الأخطاء
      emit(CartError("Failed to add item"));
    }
  }

  deleteCart({required String id}) async {
    try {
      await api.deletfromCart(Id: id); // تأكد من استخدام الدالة الصحيحة
      emit(DeleteSuccess());
      // إعادة تحميل السلة تلقائياً
      await getfinalCart();
    } catch (e) {
      // معالجة الأخطاء
      emit(CartError("Failed to delete item"));
    }
  }

  getfinalCart() async {
    try {
      emit(CartLoading()); // حالة تحميل جديدة
      final List<ProductsModel> product = await api.getCart();
      emit(Success(product));
    } catch (e) {
      emit(CartError("Failed to load cart"));
    }
  }
}
