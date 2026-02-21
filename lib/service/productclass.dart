import 'package:appstore_ios/model/productmodel.dart';
import 'package:dio/dio.dart';

Future<List<ProductModel>> products() async {

  final response = await Dio().get("https://fakestoreapi.com/products");
  print(response.data);

  var data = response.data;
  return data.map<ProductModel>((e) => ProductModel.fromJson(e)).toList();


}