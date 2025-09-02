
import 'package:learn4/model/model.dart';
import 'package:dio/dio.dart';



class ApiService {
  final Dio dio = Dio();
  Future <List<Model> > getAllData()async{
    var response =await dio.get('https://dummyjson.com/products?limit=10');
    // log(response.data.toString());
    List data=response.data['products'];
    // log(data.toString());
    List<Model> model =data.map((e) => Model.fromJson(e)).toList();
    return model;

  }

}

  // static const String baseUrl = "https://dummyjson.com/products?limit=10";
  // static final Dio _dio = Dio();

  // static Future<List<Product>> fetchProducts() async {
  //   final response = await _dio.get(baseUrl);
  //   final List products = response.data["products"];
  //   return products.map((e) => Product.fromJson(e)).toList();
  // }
  // 
