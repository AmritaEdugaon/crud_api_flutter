import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_api/model/product_model.dart';

class ProductApiHelper {
///get api data
 static Future<List<ProductModel>?>getAllProductApiData() async {
   var response=await http.get(Uri.parse("https://fakestoreapi.com/products"));
   if(response.statusCode==200){
     List<dynamic> jsonBody=jsonDecode(response.body);
     var convertToModel=jsonBody.map((e) => ProductModel.jsonToProduct(e),).toList();
     return convertToModel;
   }
   return null;
 }
 ///post api data
 static Future<ProductModel?>postProductApiData(Map<String,dynamic> data) async {
   var response=await http.post(Uri.parse("https://fakestoreapi.com/products"),body: data);
   if(response.statusCode==201){
    var resBody=response.body;
    dynamic jsonBody=jsonDecode(resBody);
    var convertToModel=ProductModel.jsonToProduct(jsonBody);
    return convertToModel;
   }
   return null;
 }
 ///put api data
 static Future<ProductModel?> updateProductApiData(Map<String, dynamic> data)async{
   var response =await http.put(Uri.parse("https://fakestoreapi.com/products/${data['id']}"),body: data);

   if(response.statusCode == 200){
     var resBody = response.body;
     dynamic jsonBody = jsonDecode(resBody); // convert String data to json for taking value in key and vale
     var convertToModel = ProductModel.jsonToProduct(jsonBody); // converting map
     return convertToModel;
   }
   return null;
 }
}