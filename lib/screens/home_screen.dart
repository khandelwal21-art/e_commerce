import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/helper/my_sizedBox_widget.dart';
import 'package:ecommerce/screens/home_pages/banner_widget.dart';
import 'package:ecommerce/screens/home_pages/category_list.dart';
import 'package:ecommerce/screens/home_pages/header.dart';
import 'package:ecommerce/screens/home_pages/product_card.dart';
import 'package:flutter/material.dart';

import '../widgets/common_app_bar.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColorConstants.white,
      appBar:CommonAppBar(),
      drawer: Drawer(
        backgroundColor: Color(0xFFF5F0F0),
      ),
      body: CustomScrollView(
        slivers: [
          // Your top section (heading + buttons)
          Header(),
          SliverToBoxAdapter(child: BannerWidget()),
          MySizedBoxWidget(height: 25,),

          //Best selling kurti text
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    MyStringConstants.bestSellingKurtiText,
                    style: AppTextStyles.homeScreenCategoryHeadingTextStyle,
                    textAlign: TextAlign.center,
                  ),

                ],
              ),
            ),
          ),
          MySizedBoxWidget(height: 5,),

          // Product / Category Grid Section
          ProductCard(),

          // Shop by Category Section
          MySizedBoxWidget(height: 10,),
          // Category  heading section
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12,vertical: 20),
              child: Text(
                MyStringConstants.categoryText,
                style: AppTextStyles.homeScreenCategoryHeadingTextStyle,
                textAlign: TextAlign.center,
              ),
            ),
          ),

          MySizedBoxWidget(height:15,),
          //category sub heading section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                MyStringConstants.homeScreenSubHeadingText,
                style: AppTextStyles.homeScreenSubHeadingTextStyle,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          MySizedBoxWidget(height: 40,),

          // Category List with Animation
           CategoryList(),

          MySizedBoxWidget(height: 40,),


          //service card section
          // ServicesCard(),


        ],
      ),
    );
  }
}

