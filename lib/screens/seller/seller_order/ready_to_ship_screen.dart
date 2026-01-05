import 'package:ecommerce/screens/seller/widgets/seller_order_card.dart';
import 'package:flutter/material.dart';
List<Map<String,dynamic>> orders=[
  {
    'name':"Chanchal",
    'subHeading':"Credit card",
    'price':500.0
  },
  {
    'name':"Chanchal",
    'subHeading':"Credit card",
    'price':500.0
  },
  {
    'name':"Chanchal",
    'subHeading':"Credit card",
    'price':500.0
  },
  {
    'name':"Chanchal",
    'subHeading':"Credit card",
    'price':500.0
  },
  {
    'name':"Chanchal",
    'subHeading':"Credit card",
    'price':500.0
  }
];
class ReadyToShipScreen extends StatelessWidget {
  const ReadyToShipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.only(top:20.0),
          child: ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context,index){
                final order=orders[index];
                return SellerOrderCard(
                  name: order['name'],
                  subTitle: order['subHeading'],
                  price: order['price'],

                );

              }),
        )
    );
  }
}
