import 'package:ecommerce/widgets/custom_form.dart';
import 'package:ecommerce/widgets/custom_text_form_field_widget.dart';
import 'package:flutter/material.dart';

import '../../constants/app_text_styles.dart';
import '../../constants/my_color_constants.dart';
import '../../widgets/custom_btn_widget.dart';

class PickupAddressScreen extends StatefulWidget {
  const PickupAddressScreen({super.key});

  @override
  State<PickupAddressScreen> createState() => _PickupAddressScreenState();
}

class _PickupAddressScreenState extends State<PickupAddressScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Separate controllers for each field
  final TextEditingController roomController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController pinController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();

  @override
  void dispose() {
    roomController.dispose();
    streetController.dispose();
    pinController.dispose();
    cityController.dispose();
    stateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.transparent,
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
                        "Product will be picked up from this location for delivery",
                        style: AppTextStyles.homeScreenHeadingTextStyle
                            .copyWith(fontSize: 25),
                      ),
                      SizedBox(height: 19),
                      Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: MyColorConstants.textPrimaryAccent,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Use address registered on GST",
                            style: AppTextStyles.homeScreenSubHeadingTextStyle
                                .copyWith(fontSize: 17),
                          ),
                        ],
                      ),
                      SizedBox(height: 35),

                      // Form with proper controllers
                      CustomForm(
                        formKey: _formKey,
                        fields: [
                          CustomTextFormFieldWidget(
                            label: 'Room/Floor/Building Number',
                            controller: roomController,
                            backgroundColor: Colors.white,
                          ),
                          CustomTextFormFieldWidget(
                            label: 'Street/Locality/Landmark',
                            controller: streetController,
                            backgroundColor: Colors.white,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextFormFieldWidget(
                                  label: 'PinCode',
                                  controller: pinController,
                                  backgroundColor: Colors.white,
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: CustomTextFormFieldWidget(
                                  label: 'City',
                                  controller: cityController,
                                  backgroundColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          CustomTextFormFieldWidget(
                            label: 'State',
                            controller: stateController,
                            backgroundColor: Colors.white,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Divider(),
              CustomBtnWidget(
                name: 'Continue',
                isActive: true,
                btnColor: MyColorConstants.textPrimaryAccent,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // handle continue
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
