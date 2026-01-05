import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';

import '../../../constants/my_color_constants.dart';
import '../../../widgets/custom_btn_widget.dart';

class BankDetailWidget extends StatelessWidget {
  const BankDetailWidget({super.key});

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
              Text("Verification in Progress , we will notify you once we have verified your details",style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 18),),
              SizedBox(height: 50,),
              Row(
                children: [
                  Container(
                    width: 15,
                    height: 15,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(14)
                    ),
                  ),
                  SizedBox(width: 10,),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Beneficary Name",style: AppTextStyles.subHeadingTextStyle.copyWith(color: Colors.black,fontSize: 17),),
                      Text("Kumar Sanjay",style: AppTextStyles.subHeadingTextStyle.copyWith(color: Colors.grey,fontSize: 15),),
          
                    ],
                  )
                ],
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
