import 'package:flutter/widgets.dart';

class ProductModel{
  int? id;
  String? title;
  String? price;
  String? description;
  String? category;
  String? imageUrl;
  ProductModel(this.id,this.title,this.price,this.description,this.category,this.imageUrl);

  static ProductModel jsonToProduct(Map<String,dynamic> data){
    return ProductModel(data['id'], data['title'], data['price'].toString(), data['description'], data['category'], data['image']);
  }
}