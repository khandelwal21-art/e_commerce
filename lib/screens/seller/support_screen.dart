
import 'package:ecommerce/screens/seller/support_screen_widgets/help_screen.dart';
import 'package:ecommerce/screens/seller/support_screen_widgets/my_tickets.dart';
import 'package:flutter/material.dart';

import '../../constants/my_color_constants.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/custom_btn_widget.dart';

final List<Map<String, dynamic>> orderTabs = [
  {
    'title': 'Help',
    'screen': HelpScreen(),
  },
  {
    'title': 'My Tickets',
    'screen': MyTickets(),
  },

];

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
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
                height: 55,
                child: ListView.builder (
                  scrollDirection: Axis.horizontal,
                  itemCount: orderTabs.length,
                  itemBuilder: (context, index) {
                    final item = orderTabs[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 34),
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
                      HelpScreen(),
                      MyTickets()
        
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
