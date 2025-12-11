import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  List<Lists>products=[
  Lists('iPhone' ,'iPhone is more greet prpduct', 'price 300'),
    Lists('iPad' ,'iPad is more greet prpduct', 'price 200'),
    Lists('Nokya' ,'Nokya is more greet prpduct', 'price 548'),
    Lists('Redmy' ,'Redmy is more greet prpduct', 'price 155'),
    Lists('Samsung' ,'Samsung is more greet prpduct', 'price 505'),

  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Product listing'),
          backgroundColor: Colors.redAccent,
        ),
        body:
        ListView.builder(
            itemCount: products.length,
            itemBuilder: (context,index){
              return    Padding(
                padding: EdgeInsetsDirectional.all(10.0),
                child: Column(
                  children: [


                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Container(

                            height: 150,
                            color: Colors.redAccent,
                            child: Center(
                              child: Text(products[index].mainText),
                            ),
                          ),
                        ),


                        Expanded(
                          flex: 2,
                          child: Container(
                            padding: EdgeInsetsDirectional.all(26.0),
                            height: 150,

                            child: Center(
                              child: Column(

                                children: [
                                  Text(products[index].mainText),
                                  SizedBox(height: 12,),
                                  Text(products[index].subText),
                                  SizedBox(height: 12,),
                                  Text(products[index].price)

                                ],
                              ),
                            ),
                          ),)
                      ],
                    ),
                    SizedBox(height: 15,),




                  ],
                ),
              );


            }



        ),

 ),


    );
  }
}

class Lists{
 final String mainText;
 final String subText;
 final String price;

  Lists(this.mainText, this.subText, this.price);

}
