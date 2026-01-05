import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/constants/my_string_constants.dart';
import 'package:ecommerce/widgets/custom_btn_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController=TextEditingController();
  bool hasError = false;

  @override
  void dispose() {
    otpController.dispose(); // <--- Make sure this is present!
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient,
        ),
        child: SafeArea(
          child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(alignment:Alignment.topLeft,
                    child: IconButton(onPressed: () {  },
                      icon:Icon(Icons.arrow_back_ios,size: 25,
                      color: MyColorConstants.headingColor,),)
                ),
                SizedBox(height: 60,),
                Text(MyStringConstants.otpHeadingText,style: AppTextStyles.headingTextStyle,),
                SizedBox(height: 20,),
                //sub heading
                Text(MyStringConstants.otpSubHeadingText,style: AppTextStyles.headingStyle,),
                SizedBox(height: 50,),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: PinCodeTextField(
                    appContext: context,
                    length: 4,
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(12),
                      fieldHeight: 55,
                      fieldWidth: 60,
                      activeFillColor: Colors.white,
                      selectedFillColor: Color(0xFFD1D3D7),
                      inactiveFillColor: Color(0xFFD1D3D7),
                      activeColor: Colors.blue,
                      selectedColor: Colors.blueAccent,
                      inactiveColor: Colors.grey,
                      fieldOuterPadding: EdgeInsets.symmetric(horizontal: 14),
                    ),
                    cursorColor: Colors.black,
                    enableActiveFill: true,
                    onChanged: (value) {
                      setState(() {
                        hasError = false;
                      });
                    },
                    onCompleted: (value) {
                      print("OTP Completed: $value");
                    },
                  ),
                ),
                Text(MyStringConstants.otpSubHeadingText,style: AppTextStyles.subHeadingTextStyle,),
                SizedBox(height: 40,),
                //Get Start btn
                CustomBtnWidget(name: MyStringConstants.otpBtnText, onPressed: (){},gradient: MyColorConstants.mainBtnGradient,),
                SizedBox(height: 50,),
                //did not receive code text
                Text(MyStringConstants.otpText,style: AppTextStyles.formFieldTextStyle,),
                SizedBox(height: 10,),
                TextButton(onPressed: (){}, child: Text(MyStringConstants.resendNewCodeText,style: AppTextStyles.resendCodeTextStyle,))
              ],
            ),
          ),
        ),

        ),
      ) ,
    );
  }
}
