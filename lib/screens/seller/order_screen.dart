import 'package:ecommerce/screens/seller/seller_order/ready_to_ship_screen.dart';
import 'package:flutter/material.dart';

import '../../constants/app_text_styles.dart';
import '../../constants/my_color_constants.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/custom_btn_widget.dart';
import '../profile_screen.dart';
import 'inventory_screen.dart';
import 'seller_order/on_hold_screen.dart';
import 'seller_order/on_pending_screen.dart';

final List<Map<String, dynamic>> orderTabs = [
  {
    'title': 'On Hold',
    'screen': ProfileScreen(),
  },
  {
    'title': 'Pending',
    'screen': OrderScreen(),
  },
  {
    'title': 'Ready to Ship',
    'icon':Icons.groups,
    'screen': InventoryScreen(),
  },

];

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final _pageController=PageController();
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
                            child: Icon(Icons.speaker_notes,color: Colors.white,size: 28,),
                          ),
                          SizedBox(width: 15,),
                          Text("Learn how to process your order",
                            style: AppTextStyles.homeScreenCategoryHeadingTextStyle.
                            copyWith(color: MyColorConstants.black,fontSize: 17),)
                        ],
                      ),
                    )
                ),
              ),
              SizedBox(height: 12,),
              SizedBox(
                height: 55,
                child: ListView.builder (
                  scrollDirection: Axis.horizontal,
                  itemCount: orderTabs.length,
                  itemBuilder: (context, index) {
                    final item = orderTabs[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: SizedBox(
                        width: (item['title'].length * 12.0) + 40,
                        child: CustomBtnWidget(
                          name: item['title'],
                          isActive: selectedIndex == index,
                          btnColor: selectedIndex == index
                              ? MyColorConstants.textPrimaryAccent
                              : Colors.white,
                          onPressed: () {
                            setState(() {
                              selectedIndex = index;
                            });
                            _pageController.animateToPage(
                              index,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
        
              Expanded(
                child: PageView(
                  controller: _pageController,
                  children: [
                    OnHoldScreen(),
                    OnPendingScreen(),
                    ReadyToShipScreen()
                  ],
                )
              ),
        
        
            ],
          ),
        ),
      ),
    );
  }
}
