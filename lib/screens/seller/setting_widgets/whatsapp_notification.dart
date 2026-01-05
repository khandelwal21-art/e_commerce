import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_intl_phone_field/flutter_intl_phone_field.dart';

class WhatsappNotification extends StatelessWidget {
  const WhatsappNotification({super.key});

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
          padding: const EdgeInsets.symmetric(vertical: 25.0,horizontal: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/images/apple.png",width: 22,),
                  Text("Receive Notifications on Whatsapp",style: AppTextStyles.homeScreenCategoryHeadingTextStyle.copyWith(fontSize: 20),)
                ],
              ),
              SizedBox(height: 50,),
              IntlPhoneField(
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: MyColorConstants.textPrimaryAccent
                    ),
                  ),
                ),
                initialCountryCode: 'IN',
                onChanged: (phone) {
                  print(phone.completeNumber);
                },
              ),
              Spacer(),
              CustomBtnWidget(name: 'Subscribe', onPressed: (){},btnColor: MyColorConstants.textPrimaryAccent,isActive: true,)
            ],
          ),
        ),
      ),
    );
  }
}
