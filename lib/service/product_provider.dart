import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:my_api/service/product_api_helper.dart';
import 'package:my_api/model/product_model.dart';

class ProductProvider with ChangeNotifier{

  var titleController= TextEditingController();
  var priceController= TextEditingController();
  var descriptionController= TextEditingController();
  var categoryController= TextEditingController();
  var imageController= TextEditingController();

  List<ProductModel> productsList = [];

  ///get data from api
   getProduct() async{
    var product = await ProductApiHelper.getAllProductApiData();
    if(product!=null){
      productsList.clear();
      productsList.addAll(product);
      notifyListeners();
    }
  }
  ///add data to api
  addProduct(BuildContext context)async{
    var data = {
      "title": titleController.text,
      "price": priceController.text,
      "description":descriptionController.text,
      "category": categoryController.text,
      "image": imageController.text
    };
    var response = await ProductApiHelper.postProductApiData(data);
    if(response != null){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data added successfully")));
      getProduct();
    }
  }

  updateProduct(BuildContext context, int id) async{
    var data = {
      "id": id,
      "title": titleController.text,
      "price": priceController.text,
      "description":descriptionController.text,
      "category": categoryController.text,
      "image": imageController.text
    };
    var response = await ProductApiHelper.updateProductApiData(data,);
    if(response != null){
      Fluttertoast.showToast(msg: "Data updated successfully");
      getProduct();
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong")));
    }
  }
}