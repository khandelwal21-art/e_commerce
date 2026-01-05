import 'package:ecommerce/screens/seller/menu_screen.dart';
import 'package:flutter/material.dart';

import '../../constants/app_text_styles.dart';
import '../../constants/my_color_constants.dart';
import '../../widgets/custom_btn_widget.dart';
import '../../widgets/custom_form.dart';
import '../../widgets/custom_text_form_field_widget.dart';

class SupplierDetailScreen extends StatefulWidget {
  const SupplierDetailScreen({super.key});

  @override
  State<SupplierDetailScreen> createState() => _SupplierDetailScreenState();
}

class _SupplierDetailScreenState extends State<SupplierDetailScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final TextEditingController floorController = TextEditingController();
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "“Store Name” is visible on the reseller app with your listed products.",
              style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(
                fontSize: 20,
              ),
            ),

            SizedBox(height: 35),
            CustomForm(
              formKey: _formKey,
              fields: [
                CustomTextFormFieldWidget(
                  label: 'Store Name',
                  controller: floorController,
                  backgroundColor: Colors.white,

                ),
                CustomTextFormFieldWidget(
                  label: 'Your Full Name ',
                  controller: floorController,
                  backgroundColor: Colors.white,

                ),

              ],
            ),

                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top:8.0),
                      child: Container(
                        width: 20,height: 20,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color:  MyColorConstants.textPrimaryAccent,
                        ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0,top: 10),
                      child: Text(
                        "Use address registered on GST",
                        style: AppTextStyles.homeScreenSubHeadingTextStyle.copyWith(
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Divider(),

            CustomBtnWidget(
              name: 'Verify',
              isActive: true,
              btnColor: MyColorConstants.textPrimaryAccent,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MenuScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
