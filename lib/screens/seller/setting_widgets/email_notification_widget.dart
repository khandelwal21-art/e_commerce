import 'package:ecommerce/widgets/custom_text_form_field_widget.dart';
import 'package:flutter/material.dart';

import '../../../constants/app_text_styles.dart';
import '../../../constants/my_color_constants.dart';
import '../../../widgets/common_app_bar.dart';
import '../../../widgets/custom_btn_widget.dart';

class EmailNotificationWidget extends StatelessWidget {
  const EmailNotificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController =TextEditingController();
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
              Text("Receive important updates & notifications on Email",style: AppTextStyles.homeScreenCategoryHeadingTextStyle.copyWith(fontSize: 20),),
              SizedBox(height: 50,),
              CustomTextFormFieldWidget(label: 'Enter Your Email', controller: emailController,backgroundColor: Colors.white,),
              Spacer(),
              CustomBtnWidget(name: 'Subscribe', onPressed: (){},btnColor: MyColorConstants.textPrimaryAccent,isActive: true,)
            ],
          ),
        ),
      ),
    );
  }
}
