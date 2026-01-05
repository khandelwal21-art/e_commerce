import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constants/app_text_styles.dart';
import '../../constants/my_color_constants.dart';
import '../../widgets/custom_btn_widget.dart';
import '../../widgets/custom_text_form_field_widget.dart';

class GstVerifiedScreen extends StatelessWidget {
  const GstVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController gstController=TextEditingController();

    return  Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.transparent,
        child:Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0,horizontal: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Gst Number is required to sell",style:AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 25),),
              SizedBox(height: 19,),
              Text("Because the Government needs all suppliers to provide their GST number to sell online.",style:AppTextStyles.homeScreenSubHeadingTextStyle.copyWith(fontSize: 17)),
              SizedBox(height: 55,),
              Row(
                children: [
                  Expanded(child: CustomTextFormFieldWidget(
                    label: 'GstIn',
                    controller: gstController,
                    backgroundColor: Colors.white,)),
                  SizedBox(width: 12,),

                  SizedBox(
                    width: 120,
                    height: 55,
                    child: TextButton(onPressed: (){},
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          side: BorderSide(
                              color:MyColorConstants.textPrimaryAccent,
                              width: 1
                          )),
                      child: Text('Verified',style: AppTextStyles.formFieldTextStyle,),),
                  )

                ],
              ),
              Expanded(child:Column(
                children: [
                  Text('GSTIN'),
                ],
              ) ),
              Expanded(child: Divider()),
              CustomBtnWidget(name: 'Continue',  isActive: true,btnColor:MyColorConstants.textPrimaryAccent,onPressed: () {  },)
            ],
          ),
        )
    );
  }
}
