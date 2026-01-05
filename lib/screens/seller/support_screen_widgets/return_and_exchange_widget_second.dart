import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';

import '../../../constants/my_color_constants.dart';
import '../../../widgets/custom_btn_widget.dart';

class ReturnAndExchangeWidgetSecond extends StatefulWidget {
  final String title;
  final String subTitle;
  final String orderId;
  final String awbNumber;
  final String skuId;
  const ReturnAndExchangeWidgetSecond(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.orderId,
      required this.awbNumber,
      required this.skuId});

  @override
  State<ReturnAndExchangeWidgetSecond> createState() => _ReturnAndExchangeWidgetSecondState();
}

class _ReturnAndExchangeWidgetSecondState extends State<ReturnAndExchangeWidgetSecond> {
  bool isSubmitted=false;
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
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: ListView(
            children: [
              Text(
                widget.title,
                style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 20),
              ),
              const SizedBox(height: 20),
              Text(
                widget.subTitle,
                style: AppTextStyles.subHeadingTextStyle.copyWith(
                  color: Colors.black54,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Order Id : ${widget.orderId}",
                style: AppTextStyles.subHeadingTextStyle.copyWith(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "AWB Number : ${widget.awbNumber}",
                style: AppTextStyles.subHeadingTextStyle.copyWith(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "SKU Id : ${widget.skuId}",
                style: AppTextStyles.subHeadingTextStyle.copyWith(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 20),
              CustomBtnWidget(
                name: 'Submit',
                onPressed: () {
                  setState(() {
                    isSubmitted = true;
                  });
                },
                btnColor: MyColorConstants.textPrimaryAccent,
                isActive: true,
              ),
              if (isSubmitted) ...[
                const SizedBox(height: 30),
                Text(
                  "Issue still not resolved?",
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  "Expected response time is 1 day",
                  style: AppTextStyles.subHeadingTextStyle.copyWith(
                    color: Colors.black54,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 25),
                CustomBtnWidget(
                  name: 'Raise a Ticket',
                  onPressed: () {},
                  btnColor: MyColorConstants.textPrimaryAccent,
                  isActive: true,
                ),
                const SizedBox(height: 50),
                Text(
                  "Was this information helpful?",
                  style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 17),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: CustomBtnWidget(
                        name: 'Yes',
                        onPressed: () {},
                        btnColor: Colors.white,
                      ),
                    ),
                    SizedBox(
                      width: 12,
                    ),
                    Expanded(
                      child: CustomBtnWidget(
                        name: 'No',
                        onPressed: () {},
                        btnColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
