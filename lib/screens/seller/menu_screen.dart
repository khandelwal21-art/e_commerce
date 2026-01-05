import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/screens/seller/advertisement_screen.dart';
import 'package:ecommerce/screens/seller/catalog_update_screen.dart';
import 'package:ecommerce/screens/seller/inventory_screen.dart';
import 'package:ecommerce/screens/seller/notice_board_screen.dart';
import 'package:ecommerce/screens/seller/order_screen.dart';
import 'package:ecommerce/screens/seller/payment_screen.dart';
import 'package:ecommerce/screens/seller/setting_screen.dart';
import 'package:ecommerce/screens/seller/support_screen.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:flutter/material.dart';

import '../profile_screen.dart';

final List<Map<String, dynamic>> buttons = [
  {
    'title': 'My Shop',
    'icon':Icons.storefront,
    'screen': ProfileScreen(),
  },
  {
    'title': 'Orders',
    'icon':Icons.all_inbox,
    'screen': OrderScreen(),
  },
  {
    'title': 'Inventory',
    'icon':Icons.groups,
    'screen': InventoryScreen(),
  },
  {
    'title': 'Catalog Upload',
    'icon':Icons.file_upload_outlined,
    'screen': CatalogUpdateScreen(),
  },
  {
    'title': 'Payments',
    'icon':Icons.credit_card,
    'screen': PaymentScreen(),
  },
  {
    'title': 'Advertisements',
    'icon':Icons.send,
    'screen': AdvertisementScreen(),
  },
  {
    'title': 'Support',
    'icon':Icons.headphones,
    'screen':  SupportScreen(),
  },
  {
    'title': 'Notice Board',
    'icon':Icons.notifications_none,
    'screen': NoticeBoardScreen(),
  },
  {
    'title': 'Settings',
    'icon':Icons.settings,
    'screen': SettingScreen(),
  },
];

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CommonAppBar(),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 22),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 3,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: MyColorConstants.textPrimaryAccent,
                          child: Icon(Icons.home_outlined,color: Colors.white,size: 28,),
                        ),
                        SizedBox(width: 15,),
                        Text("Kurti Chic Store",
                          style: AppTextStyles.homeScreenCategoryHeadingTextStyle.
                          copyWith(color: MyColorConstants.black,fontSize: 19),)
                      ],
                    ),
                  )
                ),

              ),
              SizedBox(height: 12,),
              Expanded(
                child: ListView.builder(
                  itemCount: buttons.length,
                    itemBuilder: (context,index){
                    final btn=buttons[index];
                    bool isSelected=(index==selectedIndex);
                  return  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CustomBtnWidget(
                      isActive: isSelected,
                      prefixIcon:btn['icon'] ,
                      name:btn['title'],
                      height: 63,
                      onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>btn['screen']));
                        setState(() {
                          selectedIndex=index;
                        });
                      },
                      btnColor: isSelected?MyColorConstants.textPrimaryAccent:Colors.white,),
                  );
                }),
              ),


            ],
          ),
        ),
      ),
    );
  }
}
