import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductDetails extends StatefulWidget {

  var ti , price , img , dis;
   ProductDetails({super.key , this.ti, this.price , this.img , this.dis});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child:
     SingleChildScrollView(
       child: CupertinoPageScaffold(child:
       Column(
        children: [
          Container(
            width: double.infinity,
            height: 300,
            color: CupertinoColors.activeBlue,
            child: Image.network("${widget.img}"),
            
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${widget.ti}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 20,),
                Text("${widget.dis}", style: const TextStyle(fontSize: 16, color: CupertinoColors.systemGrey)),
       
                SizedBox(height: 20,),
                Center(
                  child: CupertinoButton(
                    color: CupertinoColors.link,
                    child: Text("Buy Now",style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),), onPressed: (){
                    showCupertinoDialog(
                  
                      context: context,
                      builder: (context) {
                        return CupertinoAlertDialog(
                          actions: [
                            CupertinoDialogAction(child: Text("Cancel"), onPressed: (){
                              Navigator.pop(context);
                            }),
                            CupertinoDialogAction(child: Text("ok"), onPressed: (){
                              Navigator.pop(context);
                            }),
                          ],
                          title: Text("Coming Soon..."),
                        );
                      },
                    );
                  }),
                )
              ],
            ),
          )
        ],
       )
        ),
     ));
  }
}