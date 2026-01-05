import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/screens/accounts/accounts_screen.dart';
import 'package:ecommerce/screens/accounts/pickup_address_screen.dart';
import 'package:ecommerce/screens/accounts/supplier_detail_screen.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:ecommerce/widgets/custom_text_form_field_widget.dart';
import 'package:flutter/material.dart';

import '../../widgets/custom_btn_widget.dart';
import 'bank_detail_screen.dart';

List<Map<String, dynamic>> account = [
  {"title": "GST Details", "icon": Icons.receipt_long},
  {"title": "Pickup Address", "icon": Icons.location_on},
  {"title": "Bank Details", "icon": Icons.account_balance},
  {"title": "Supplier Details", "icon": Icons.store},
];

class GstDetailScreen extends StatefulWidget {
  const GstDetailScreen({super.key});

  @override
  State<GstDetailScreen> createState() => _GstDetailScreenState();
}

class _GstDetailScreenState extends State<GstDetailScreen> {
  int selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 18.0),
                child: SizedBox(
                  height: 120, // IMPORTANT
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: account.length,
                    itemBuilder: (context, index) {
                      final accountDetail = account[index];
                      final bool isSelected = index == selectedIndex;
                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                          _pageController.animateToPage(index, duration:Duration(milliseconds: 300), curve: Curves.easeInOut);
                        },
                        child: SizedBox(
                          width: 100, // FIXED WIDTH = CLEAN UI
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Material(
                                elevation: 3,
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.transparent,
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: isSelected
                                        ? MyColorConstants.textPrimaryAccent
                                        : Color(0xFFF8F0FE), // Light lavender/purple
                                  ),
                                  child: Icon(
                                    accountDetail['icon'],
                                    color: isSelected
                                        ? Colors.white
                                        : MyColorConstants.textPrimaryAccent.withOpacity(0.5),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                height: 32,
                                child: Text(
                                  accountDetail['title'],
                                  textAlign: TextAlign.center,
                                  maxLines: 2, // IMPORTANT
                                  softWrap: true,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.subHeadingTextStyle
                                      .copyWith(
                                        fontSize: 13,
                                        color: isSelected
                                            ? MyColorConstants.textPrimaryAccent
                                            : Colors.grey[600],
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              Divider(),

              // 👇 Your form content goes here
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    AccountsScreen(),
                    PickupAddressScreen(),
                    BankDetailScreen(),
                    SupplierDetailScreen()
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
