  import 'package:ecommerce/constants/app_text_styles.dart';
  import 'package:ecommerce/screens/profile_screen.dart';
  import 'package:ecommerce/widgets/common_app_bar.dart';
  import 'package:flutter/material.dart';
  
  import '../constants/my_color_constants.dart';
  import '../widgets/custom_btn_widget.dart';
  import '../widgets/custom_text_form_field_widget.dart';
  
  final List<Map<String, dynamic>> paymentOptions = [
    {
      'title': 'Cash on Delivery',
      'subtitle': 'Pay when you receive',
      'icon': Icons.delivery_dining_outlined,
    },
    {
      'title': 'Credit/Debit Card',
      'subtitle': 'Visa, Mastercard, Rupay',
      'icon': Icons.credit_card,
    },
    {
      'title': 'UPI',
      'subtitle': 'GPay, PhonePe, Paytm',
      'icon': Icons.account_balance_wallet_outlined,
    },
    {
      'title': 'Net Banking',
      'subtitle': 'All major banks',
      'icon': Icons.account_balance_outlined,
    },
  ];
  
  class BuyScreen extends StatefulWidget {
    final List<Map<String, dynamic>> cartItems;
  
    const BuyScreen({super.key, required this.cartItems});
  
    @override
    State<BuyScreen> createState() => _BuyScreenState();
  }
  
  class _BuyScreenState extends State<BuyScreen> {
    final PageController _pageController = PageController();
    int currentPage = 0;
    int selectedIndex=0;
  
    // Address info
    final TextEditingController nameController = TextEditingController();
    final TextEditingController addressController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController pinCodeController = TextEditingController();
    final TextEditingController lastNameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController cityController = TextEditingController();
    final TextEditingController stateController = TextEditingController();
  
    // Payment info
    String paymentMethod = 'Cash on Delivery';
  
    int get totalPrice {
      int total = 0;
      for (var item in widget.cartItems) {
        int price = item['price'] as int? ?? 0;
        int quantity = item['quantity'] as int? ?? 0;
        total += price * quantity;
      }
      return total;
    }
  
    void nextPage() {
      if (currentPage < 2) {
        _pageController.nextPage(
            duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
      }
    }
  
    void prevPage() {
      if (currentPage > 0) {
        _pageController.previousPage(
            duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
      }
    }
  
    Widget _buildAddressPage() {
      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Shipping Address',
                      style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 24),
                    ),
                    SizedBox(height: 30),
                    // First Name & Last Name in a row

                        CustomTextFormFieldWidget(
                          label: 'First Name',
                          controller: nameController,
                          backgroundColor: Colors.white,

                        ),
                    SizedBox(height: 16),
                        CustomTextFormFieldWidget(
                          label: 'Last Name',
                          controller: lastNameController,
                          backgroundColor: Colors.white,
                        ),

                    SizedBox(height: 16),

                    CustomTextFormFieldWidget(
                      label: 'Email',
                      controller: emailController,
                      backgroundColor: Colors.white,

                    ),
                    SizedBox(height: 16),

                    CustomTextFormFieldWidget(
                      label: 'Phone',
                      controller: phoneController,
                      backgroundColor: Colors.white,
                      suffixIcon: Icons.phone,
                    ),
                    SizedBox(height: 16),

                    CustomTextFormFieldWidget(
                      label: 'Address',
                      controller: addressController,
                      backgroundColor: Colors.white,

                    ),
                    SizedBox(height: 16),

                        CustomTextFormFieldWidget(
                          label: 'City',
                          controller: cityController,
                          backgroundColor: Colors.white,
                        ),
                    SizedBox(height: 16),
                        CustomTextFormFieldWidget(
                          label: 'State',
                          controller: stateController,
                          backgroundColor: Colors.white,
                        ),
                    SizedBox(height: 16),
                    CustomTextFormFieldWidget(
                      label: 'Pin Code',
                      controller: stateController,
                      backgroundColor: Colors.white,
                    ),

                    SizedBox(height: 20),

                    CustomBtnWidget(name: 'Continue',
                      onPressed: (){
                      nextPage();
                      },btnColor: MyColorConstants.textPrimaryAccent,isActive: true,)
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
  
  
    Widget _buildPaymentPage() {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment Method',
              style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 24),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: paymentOptions.length,
                itemBuilder: (context, index) {
                  final option = paymentOptions[index];
                  bool isSelected = selectedIndex == index;
  
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                        paymentMethod = option['title']; // update your payment method variable
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? MyColorConstants.textPrimaryAccent : Colors.grey.shade300,
                          width: 1.5,
                        ),
  
                      ),
                      child: Row(
                        children: [
                          Icon(option['icon'], size: 30, color: isSelected ? MyColorConstants.textPrimaryAccent : Colors.grey),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  option['title'],
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected ? MyColorConstants.textPrimaryAccent : Colors.black87,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  option['subtitle'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isSelected ? MyColorConstants.textPrimaryAccent.withOpacity(0.8) : Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Radio<int>(
                            value: index,
                            groupValue: selectedIndex,
                            activeColor: MyColorConstants.textPrimaryAccent,
                            onChanged: (value) {
                              setState(() {
                                selectedIndex = value!;
                                paymentMethod = option['title'];
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 53  ,
                    child: OutlinedButton(
                      onPressed: prevPage,
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: MyColorConstants.textPrimaryAccent),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('Back', style: TextStyle(color: MyColorConstants.textPrimaryAccent, fontSize: 16)),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: CustomBtnWidget(name: 'Continue', onPressed: nextPage,isActive: true,btnColor: MyColorConstants.textPrimaryAccent,),

                ),
              ],
            )
          ],
        ),
      );
    }
  
    Widget _buildSummaryPage() {
      final billingAddress = '''8/41 Chitrakoot
  Near SBI Bank Vashali Nagar,
  Jaipur,
  Rajasthan
  302021''';
  
      final shippingAddress = '''Pawan Kumar
  8/41 Chitrakoot
  Near SBI Bank Vashali Nagar,
  Jaipur,
  Rajasthan
  302021''';
  
      final itemsCost = totalPrice.toDouble();
      final postage = 0.0; // change as needed
      final totalBeforeTax = itemsCost + postage;
      final tax = 0.0; // change as needed
      final total = totalBeforeTax + tax;
  
      return SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment Details',
              style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(
                fontSize: 24,
                color: MyColorConstants.textPrimaryAccent,
              ),
            ),
            SizedBox(height: 12),
  
            // Payment Method Card
            Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Payment Method: $paymentMethod',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: MyColorConstants.textPrimaryAccent,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
  
            // Billing Address Card
            SizedBox(
              width: double.infinity,
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Billing Address:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: MyColorConstants.textPrimaryAccent,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        billingAddress,
                        style: TextStyle(fontSize: 16, color: MyColorConstants.black),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
  
            // Shipping Address Card
            SizedBox(
              width: double.infinity,
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shipping Address:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: MyColorConstants.textPrimaryAccent,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        shippingAddress,
                        style: TextStyle(fontSize: 16, color: MyColorConstants.black),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
  
            // Items Summary Card
            Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Items Summary',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: MyColorConstants.textPrimaryAccent,
                      ),
                    ),
                    Divider(height: 20, thickness: 1, color: MyColorConstants.textPrimaryAccent.withOpacity(0.4)),
  
                    // List of items
                    ...widget.cartItems.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(item['title'], style: TextStyle(fontSize: 18, color: MyColorConstants.black)),
                            ),
                            Text('Qty: ${item['quantity']}', style: TextStyle(fontSize: 18, color: MyColorConstants.textPrimaryAccent)),
                            SizedBox(width: 10),
                            Text('₹${item['price']}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: MyColorConstants.textPrimaryAccent)),
                          ],
                        ),
                      );
                    }).toList(),
  
                    Divider(height: 30, thickness: 1, color: MyColorConstants.textPrimaryAccent.withOpacity(0.4)),
  
                    _buildCostRow('Items:', '₹${itemsCost.toStringAsFixed(2)}'),
                    _buildCostRow('Postage & Packing:', '₹${postage.toStringAsFixed(2)}'),
                    _buildCostRow('Total Before Tax:', '₹${totalBeforeTax.toStringAsFixed(2)}'),
                    _buildCostRow('Tax:', '₹${tax.toStringAsFixed(2)}'),
  
                    Divider(height: 30, thickness: 1, color: MyColorConstants.textPrimaryAccent.withOpacity(0.4)),
  
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: MyColorConstants.textPrimaryAccent)),
                        Text('₹${total.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: MyColorConstants.textPrimaryAccent)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
  
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Order Placed Successfully!')),
                );
                Navigator.pop(context);
              },
              child: Text('Confirm Order',style: TextStyle(color: Colors.white,fontSize: 18),),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: MyColorConstants.textPrimaryAccent,
              ),
            ),
          ],
        ),
      );
    }
  
    Widget _buildCostRow(String label, String amount) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(fontSize: 18, color: MyColorConstants.black)),
            Text(amount, style: TextStyle(fontSize: 18, color: MyColorConstants.textPrimaryAccent)),
          ],
        ),
      );
    }
  
    Widget buildStepIndicator(int currentPage) {
      List<String> steps = ['Address', 'Payment', 'Review'];
  
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(steps.length, (index) {
            bool isActive = index == currentPage;
            bool isCompleted = index < currentPage;
  
            return Row(
              children: [
                Column(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: isActive || isCompleted
                          ? MyColorConstants.textPrimaryAccent
                          : Colors.grey.shade300,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      steps[index],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                        color: isActive
                            ? MyColorConstants.textPrimaryAccent
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
  
                // Line between steps
                if (index != steps.length - 1)
                  Container(
                    width: 40,
                    height: 2,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    color: isCompleted
                        ? MyColorConstants.textPrimaryAccent
                        : Colors.grey.shade300,
                  ),
              ],
            );
          }),
        ),
      );
    }
  
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Color(0xFFF5F0F0),
        appBar: CommonAppBar(),
        body:Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(gradient: MyColorConstants.mainGradient),
          child: Column(
            children: [
              buildStepIndicator(currentPage),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: NeverScrollableScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  children: [
                    _buildAddressPage(),
                    _buildPaymentPage(),
                    _buildSummaryPage(),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
  
  final List<Map<String, dynamic>> buttons = [
    {
      'title': 'UPI / Net Banking',
      'icon':Icons.arrow_forward,
      'screen': ProfileScreen(),
    },
    {
      'title': 'Debit / Credit / ATM Cards',
      'icon':Icons.arrow_forward,
      'screen': ProfileScreen(),
    },
    {
      'title': 'EMI',
      'icon':Icons.arrow_forward,
      'screen': ProfileScreen(),
    },
    {
      'title': 'Pay on Delivery',
      'icon':Icons.arrow_forward,
      'screen': ProfileScreen(),
    },
  
  ];
