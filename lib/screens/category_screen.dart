import 'package:ecommerce/screens/show_product_screen.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';

import '../widgets/product_card_widget.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  int selectedIndex=0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      drawer: Drawer(
        backgroundColor: Color(0xFFF5F0F0),
      ),
      appBar: CommonAppBar(),
      body: SafeArea(
        child:Padding(
          padding: const EdgeInsets.only(top: 12.0),
          child: Row(
            children: [
              Container(
                width: 90,
                height: double.infinity,
                decoration:BoxDecoration(
                  color: Color(0xFFE0DCDC)
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 14.0,left: 2,right: 2),
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                            itemBuilder: (context,index){
                             final category=categories[index];
                             bool isSelected=(index==selectedIndex);
                             return
                               InkWell(
                                 onTap: (){
                                   setState(() {
                                     selectedIndex=index;
                                   });
                                 },
                                 child: Column(
                                   children: [
                                     Material(
                                       elevation: isSelected ? 14 : 0, // elevate when selected
                                       shape: RoundedRectangleBorder(
                                         borderRadius: BorderRadius.circular(50),
                                       ),
                                       child:ClipRRect(
                                         borderRadius: BorderRadius.circular(3),
                                         child: Image.asset(
                                           width: 40,
                                           category['image'],
                                           fit: BoxFit.contain,
                                         ),
                                       ),


                                     ),
                                   Padding(
                                       padding: const EdgeInsets.only(top:6,bottom: 8.0),
                                       child: Text(category['label'],style: TextStyle(fontSize: 13,fontWeight: isSelected?FontWeight.bold:FontWeight.w500,),textAlign: TextAlign.center,),
                                     ),

                                   ],
                                 ),
                               );
                        },
                          itemCount: categories.length,
                        ),
                      )

                    ],
                  ),
                ),

              ),
              Expanded(
                  child:SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6.0),
                      child: GridView.builder(
                          gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 6,
                          childAspectRatio: 2/3.5),
                          itemCount: categories[selectedIndex]['products'].length,
                          itemBuilder: (context,index){

                          final product=  categories[selectedIndex]['products'][index];
                          return InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context)=>ShowProductScreen(
                                  title: product['title'],
                                  subTitle: product['subtitle'],
                                  items:  List<String>.from(product['image']),),
                              ),
                              );

                            },
                            child: ProductCardWidget(
                                imageUrl: product['image'][0]!,
                                title: product['title'],
                                subtitle: product['subtitle'],
                              ),
                          );

                      }),
                    ),

                  )
              )

            ],
          ),
        ),
      ),
    );
  }
}

List<Map<String, dynamic>> categories = [
  {
    'label': 'Traditional Kurtis',
    'image': 'assets/images/kurti_images/long_kurti1.jpg',
    'products': [
      {
        'image':  [
          'assets/images/kurti_images/long_kurti.jpg',
          'assets/images/kurti_images/long_kurti1.jpg',
          'assets/images/kurti_images/Embroidery_kurti.jpg',
        ],
        'title': 'Traditional',
        'subtitle': 'Anarkali Kurti with Trousers And Dupatta',
      },
      {
        'image':[
          'assets/images/kurti_images/Embroidery_kurti.jpg',
          'assets/images/kurti_images/long_kurti1.jpg',
          'assets/images/kurti_images/Embroidery_kurti.jpg',
        ],
        'title': 'Traditional',
        'subtitle': 'Printed Kurti',
      },
      {
        'image':[
        'assets/images/kurti_images/long_kurti.jpg',
          'assets/images/kurti_images/long_kurti1.jpg',
          'assets/images/kurti_images/Embroidery_kurti.jpg',
        ],

        'title': 'Traditional',
        'subtitle': 'Anarkali Kurti',
      },
      {
        'image':[
          'assets/images/kurti_images/long_kurti1.jpg',
          'assets/images/kurti_images/long_kurti1.jpg',
          'assets/images/kurti_images/Embroidery_kurti.jpg',
        ],
        'title': 'Traditional',
        'subtitle': 'Printed Kurti',
      },
      {
        'image': [
          'assets/images/kurti_images/long_kurti.jpg',
          'assets/images/kurti_images/long_kurti1.jpg',
          'assets/images/kurti_images/Embroidery_kurti.jpg',
        ],
        'title': 'Traditional',
        'subtitle': 'Anarkali Kurti',
      },
      {
        'image':[
          'assets/images/kurti_images/long_kurti1.jpg',
          'assets/images/kurti_images/long_kurti1.jpg',
          'assets/images/kurti_images/Embroidery_kurti.jpg',
        ],
        'title': 'Traditional',
        'subtitle': 'Printed Kurti',
      },

    ],
  },
  {
    'label': 'Rayon kurti',
    'image': 'assets/images/kurti_images/rayon_kuri_4.jpg',
    'products': [
      {
        'image': 'assets/images/kurti_images/rayon_kurti.jpg',
        'title': 'Rayon',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/rayon_kurti_2.jpg',
        'title': 'Rayon',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/rayon_kurti_3.jpg',
        'title': 'Rayon',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/rayon_kuri_4.jpg',
        'title': 'Rayon',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/rayon_kurti.jpg',
        'title': 'Rayon',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/rayon_kurti_2.jpg',
        'title': 'Rayon',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/rayon_kurti_3.jpg',
        'title': 'Rayon',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/rayon_kuri_4.jpg',
        'title': 'Rayon',
        'subtitle': 'Crop Top',
      },

    ],
  },
  {
    'label': 'Cotton Kurti',
    'image': 'assets/images/kurti_images/casual_kurti_5.jpg',
    'products': [
      {
        'image': 'assets/images/kurti_images/cotton_kurti.webp',
        'title': 'Cotton',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/cotton_kurti_1.jpg',
        'title': 'Cotton',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/cotton_kurti_2.webp',
        'title': 'Cotton',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/cotton_kurti__3.webp',
        'title': 'Cotton',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/cotton_kurti.webp',
        'title': 'Cotton',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/cotton_kurti_1.jpg',
        'title': 'Cotton',
        'subtitle': 'Crop Top',
      },

    ],
  },
  {
    'label': 'Party Wear',
    'image': 'assets/images/kurti_images/party_wear_img.webp',
    'products': [
      {
        'image': 'assets/images/kurti_images/party_wear_img.webp',
          'title': 'Party',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/party_wear_img_2.webp',
        'title': 'Party',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/party_wear_img_3.webp',
        'title': 'Party',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/party_wear_img_4.webp',
        'title': 'Party',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/party_wear_img.webp',
        'title': 'Party',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/party_wear_img_2.webp',
        'title': 'Party',
        'subtitle': 'Crop Top',
      },
    ],
  },
  {
    'label': 'Casual Kurti',
    'image': 'assets/images/kurti_images/casual_kurti_3.jpg',
    'products': [
      {
        'image': 'assets/images/kurti_images/casual_kurti_2.jpg',
        'title': 'Casual',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_3.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_4.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_5.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },

    ],
  },
  {
    'label': 'Long Kurti',
    'image': 'assets/images/kurti_images/long_kurti.jpg',
    'products': [
      {
        'image': 'assets/images/kurti_images/long_kurti1.jpg',
        'title': 'Long',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/long_kurti.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_4.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_5.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },

    ],
  },
  {
    'label': 'Embroidery Kurti',
    'image': 'assets/images/kurti_images/Embroidery_kurti.jpg',
    'products': [
      {
        'image': 'assets/images/kurti_images/Embroidery_kurti_1.jpg',
        'title': 'Casual',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/Embroidery_kurti.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_3.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_4.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_5.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },

    ],
  },
  {
    'label': 'Casual Kurti',
    'image': 'assets/images/kurti_images/casual_kurti_3.jpg',
    'products': [
      {
        'image': 'assets/images/kurti_images/casual_kurti_2.jpg',
        'title': 'Casual',
        'subtitle': 'Short Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_3.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_4.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },
      {
        'image': 'assets/images/kurti_images/casual_kurti_5.jpg',
        'title': 'Casual',
        'subtitle': 'Crop Top',
      },

    ],
  },

];
