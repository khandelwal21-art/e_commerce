import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/screens/cart_screen.dart';
import 'package:ecommerce/screens/category_screen.dart';
import 'package:ecommerce/screens/home_screen.dart';
import 'package:ecommerce/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class BottomNavigationBarWidget extends StatefulWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  State<BottomNavigationBarWidget> createState() =>
      _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState
    extends State<BottomNavigationBarWidget> {
  final PageController _pageController = PageController(initialPage: 0);
  final NotchBottomBarController _notchController =
  NotchBottomBarController(index: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (int index){
          _notchController.jumpTo(index);
        },
        children:pages,
      ),
      bottomNavigationBar: AnimatedNotchBottomBar(
        color: Color(0xFFF5F0F0),
        notchBottomBarController: _notchController,
        onTap: (int index) {
          _pageController.jumpToPage(index);
        },
        bottomBarItems: const [
          BottomBarItem(
            inActiveItem: Icon(
              Icons.home_filled,
              color: Colors.blueGrey,
            ),
            activeItem: Icon(
              Icons.home_filled,
              color:MyColorConstants.textPrimaryAccent,
            ),
            itemLabelWidget:  Text(
              'Home',
              style: TextStyle(
                fontSize: 14, // 👈 works
                fontWeight: FontWeight.w900,
                color: Colors.blueGrey,
              ),
            ),
          ),
          BottomBarItem(
            inActiveItem: Icon(
              Icons.category,
              color: Colors.blueGrey,
            ),
            activeItem: Icon(
              Icons.category,
              color: MyColorConstants.textPrimaryAccent,
            ),
            itemLabelWidget:  Text(
              'Category',
              style: TextStyle(
                fontSize: 14, // 👈 works
                fontWeight: FontWeight.w900,
                color: Colors.blueGrey,
              ),
            ),        ),
          BottomBarItem(
            inActiveItem: Icon(
              Icons.shopping_bag,
              color: Colors.blueGrey,
            ),
            activeItem: Icon(
              Icons.shopping_bag,
              color: MyColorConstants.textPrimaryAccent,
            ),
            itemLabelWidget:  Text(
              'Cart',
              style: TextStyle(
                fontSize: 14, // 👈 works
                fontWeight: FontWeight.w900,
                color: Colors.blueGrey,
              ),
            ),
          ),
          BottomBarItem(
            inActiveItem: Icon(
              Icons.person,
              color: Colors.blueGrey,
            ),
            activeItem: Icon(
              Icons.person,
              color: MyColorConstants.textPrimaryAccent,
            ),
            itemLabelWidget:  Text(
              'Profile',
              style: TextStyle(
                fontSize: 14, // 👈 works
                fontWeight: FontWeight.w900,
                color: Colors.blueGrey,
              ),
            ),
          ),
        ],
        kIconSize: 20, kBottomRadius: 15,
      ),
    ) ;
  }

  List<Widget> pages=[
    HomeScreen(),
    CategoryScreen(),
    CartScreen(),
    ProfileScreen()
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
