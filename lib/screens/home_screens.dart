import 'package:appstore_ios/model/productmodel.dart' show ProductModel;
import 'package:appstore_ios/screens/product_details.dart';
import 'package:appstore_ios/service/productclass.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
@override


List<ProductModel> productList = [];
bool isLoading = true;
  void initState() {
    // TODO: implement initState
    super.initState();
   fetchData();


  }
void fetchData() async {
  productList = await products();
  setState(() {
    isLoading = false;
  });
}

  @override
  Widget build(BuildContext context) {
   return CupertinoPageScaffold(
    backgroundColor: CupertinoColors.white,
  child: Column(
    children: [
      Container(
        height: 120,
        color: const Color.fromARGB(255, 200, 197, 197),
        alignment: Alignment.bottomLeft,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: const Text(
            "Cupertino Store",
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 30,
              color: CupertinoColors.black,
            ),
          ),
        ),
      ),
    Expanded(
  child: 
  
   isLoading
      ? const Center(child: CupertinoActivityIndicator())
      : productList.isEmpty
          ? const Center(child: Text("No Products Found"))
          : Container( color: CupertinoColors.white,height: double.infinity,width: double.infinity,
    child: ListView(
      children: [
        CupertinoListSection.insetGrouped(
        
          backgroundColor: CupertinoColors.white,
         // border: null,
         separatorColor: CupertinoColors.transparent,
          children: 
          
productList.map((product){
  return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(height: 70,width: 70,clipBehavior: Clip.antiAlias,
                          
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5))
                                      ],
borderRadius: BorderRadius.circular(5),
                                    ),

                                            
                                        child: Image.network(height: 70,width: 70, fit: BoxFit.fill, "${product.image}"),
                                          ),
                        ),
                      Expanded(
                        child: CupertinoListTile(
                         onTap: (){
                            Navigator.push(context, CupertinoPageRoute(builder: (context) => ProductDetails
                            (ti: product.title,price: product.price,img: product.image, dis: product.description,)));
                         },
                          
                          title: Text(
                            "${product.title}",
                            style: const TextStyle(color: Colors.black),
                          ),
                          subtitle: Text(
                            "\$${product.price}",
                            style: const TextStyle(color: Colors.black),
                          ),
                          trailing:
                              const Icon(CupertinoIcons.add_circled),
                        ),
                      ),
                    ],
                  ),
                ),
                 Padding(
            padding: const EdgeInsets.only(left: 100),
            child: Container(
              height: 1,
              color: CupertinoColors.systemGrey4,
            ),)
              ],
            );


}).toList()

          // List.generate(10, (index) {
          //   return 
            
            
          // }
          
         // ),
        ),
      ],
    ),
  ),
)
    ],
  ),
);
  }
}
