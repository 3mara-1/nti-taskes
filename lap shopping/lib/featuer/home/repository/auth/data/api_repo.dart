import 'package:dio/dio.dart';
import 'package:learn6/featuer/home/models/products.dart';

class ApiRepo {
  
  getproduct() async {
    final Dio dio = Dio();
    final response = await dio.get(
      'https://elwekala.onrender.com/product/Laptops',
    );
    final List<dynamic> list = response.data['product'];
    // print(list);
    return list.map((e) => ProductsModel.fromJson(e)).toList();
  }

  addToCart({required String Id}) async {
    final Dio dio = Dio();

    final response = await dio.post(
      'https://elwekala.onrender.com/cart/add',
      data: {
        "nationalId": "01210567022258",
        "productId":  Id,
        "quantity": "1",
      },
    );
    print(response.data);
  }
  deletfromCart({required String Id}) async {
    final Dio dio = Dio();

    final response = await dio.delete(
      'https://elwekala.onrender.com/cart/delete',
      data: {
        "nationalId": "01210567022258",
        "productId": Id,
        "quantity": "1",
      },
    );
    // print(response.data);
  }
getCart()async{
    final Dio dio = Dio();
    final response = await dio.get(
      'https://elwekala.onrender.com/cart/allProducts',
      data: {
        "nationalId": "01210567022258"}
        // "nationalId": "01210567022258",
        // "productId": "64666d3a91c71d884185b774",
        // "quantity": "1",
    );
    List incard=response.data['products'];
    List <ProductsModel> list=incard.map((e) => ProductsModel.fromJson(e)).toList();
    return list;

    // print(incard);


  }



}
