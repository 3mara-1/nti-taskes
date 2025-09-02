import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:learn5/featuer/model/lap_model%20.dart';

class LapData {
  getData() async {
 final Dio dio = Dio();
      var response = await dio.get(
        "https://elwekala.onrender.com/product/Laptops",
      );
      List data = response.data['product'];
      log(data.toString());
      List<LaModel> list = data.map((e) => LaModel.fromJson(e)).toList();
      return list; 
  }
}























// class LapData {
//   getData() async {
//     try {
//       final Dio dio = Dio();
//       var response = await dio.get(
//         "https://elwekala.onrender.com/product/Laptops",
//       );
//       List data = response.data['product'];
//       log(data.toString());
//       List<LaModel> list = data.map((e) => LaModel.fromJson(e)).toList();
//       return list; 
//     } catch (e) {
//       log('Error fetching data: $e');
//       throw Exception('Failed to load laptops: $e');
//     } 
//   }
// }
