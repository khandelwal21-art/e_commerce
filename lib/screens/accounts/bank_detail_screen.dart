import 'package:flutter/material.dart';

import '../../constants/app_text_styles.dart';
import '../../constants/my_color_constants.dart';
import '../../widgets/custom_btn_widget.dart';
import '../../widgets/custom_form.dart';
import '../../widgets/custom_text_form_field_widget.dart';
class BankDetailScreen extends StatefulWidget {
  const BankDetailScreen({super.key});

  @override
  State<BankDetailScreen> createState() => _BankDetailScreenState();
}

class _BankDetailScreenState extends State<BankDetailScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Separate controllers for each field
  final TextEditingController accountController = TextEditingController();
  final TextEditingController confirmAccountController = TextEditingController();
  final TextEditingController ifscController = TextEditingController();

  @override
  void dispose() {
    accountController.dispose();
    confirmAccountController.dispose();
    ifscController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 14),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Unable to fetch your full beneficiary name. Please add Cancelled Cheque/Passbook for verification.",
                        style: AppTextStyles.homeScreenHeadingTextStyle
                            .copyWith(fontSize: 20),
                      ),
                      SizedBox(height: 35),
                      CustomForm(
                        formKey: _formKey,
                        fields: [
                          CustomTextFormFieldWidget(
                            label: 'Account Number',
                            controller: accountController,
                            backgroundColor: Colors.white,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter account number';
                              }
                              return null;
                            },
                          ),
                          CustomTextFormFieldWidget(
                            label: 'Confirm Account Number',
                            controller: confirmAccountController,
                            backgroundColor: Colors.white,
                            validator: (value) {
                              if (value != accountController.text) {
                                return 'Account numbers do not match';
                              }
                              return null;
                            },
                          ),
                          CustomTextFormFieldWidget(
                            label: 'IFSC Code',
                            controller: ifscController,
                            backgroundColor: Colors.white,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter IFSC code';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Divider(),
              CustomBtnWidget(
                name: 'Verify',
                isActive: true,
                btnColor: MyColorConstants.textPrimaryAccent,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Handle verify
                    print("Form is valid");
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
