import 'package:flutter/material.dart';
import 'package:my_api/add_product_screen.dart';
import 'package:my_api/service/product_provider.dart';
import 'package:my_api/update_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var productProvider=Provider.of<ProductProvider>(context,listen: false);
        productProvider.getProduct();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Consumer<ProductProvider>(builder: (context, value, child){
        if(value.productsList.isEmpty){
          return Center(child: Text("No Data Found"));
        }

        return  ListView.builder(
            itemCount: value.productsList.length,
            itemBuilder: (context, index) {
              var product = value.productsList[index];
              return ListTile(
                trailing: SizedBox(
                  width: 60,
                  child: Row(children: [
                  InkWell(child: Icon(Icons.edit),onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>UpdateScreen(id: product.id??0)));
                  },),
                  SizedBox(width: 12,),
                  Icon(Icons.delete),
                ],),),
                leading: Image.network("${product.imageUrl}"),
                title: Text("${product.title}"),
                subtitle: Text("${product.price}"),
              );
            },
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddProductScreen(),));
      },)
    )
    );
  }
}
