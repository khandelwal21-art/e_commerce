import 'package:ecommerce/screens/seller/setting_widgets/bank_detail_widget.dart';
import 'package:ecommerce/screens/seller/setting_widgets/email_notification_widget.dart';
import 'package:ecommerce/screens/seller/setting_widgets/gst_detail_widget.dart';
import 'package:ecommerce/screens/seller/setting_widgets/legal_and_policies_widget.dart';
import 'package:ecommerce/screens/seller/setting_widgets/whatsapp_notification.dart';
import 'package:flutter/material.dart';
import '../../constants/my_color_constants.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/custom_btn_widget.dart';
import 'catalog_update_screen.dart';

final List<Map<String, dynamic>> buttons = [
  {
    'title': 'Whatsapp Notifications',
    'icon':Icons.storefront,
    'screen': WhatsappNotification(),
  },
  {
    'title': 'Bank Details',
    'icon':Icons.all_inbox,
    'screen': BankDetailWidget(),
  },
  {
    'title': 'GstIn Details',
    'icon':Icons.groups,
    'screen': GstDetailWidget(),
  },
  {
    'title': 'Legal & Policies',
    'icon':Icons.file_upload_outlined,
    'screen': LegalAndPoliciesWidget(),
  },
  {
    'title': 'Email Notifications',
    'icon':Icons.file_upload_outlined,
    'screen': EmailNotificationWidget(),
  },


];

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
    int selectedIndex=0;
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
            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 22),
            child: Column(
              children: [
          
                Expanded(
                  child: ListView.builder(
                      itemCount: buttons.length,
                      itemBuilder: (context,index){
                        final btn=buttons[index];
                        bool isSelected=(index==selectedIndex);
                        return  Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CustomBtnWidget(
                            isActive: isSelected,
                            prefixIcon:btn['icon'] ,
                            name:btn['title'],
                            height: 63,
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>btn['screen']));
                              setState(() {
                                selectedIndex=index;
                              });
                            },
                            btnColor: isSelected?MyColorConstants.textPrimaryAccent:Colors.white,),
                        );
                      }),
                ),
          
          
              ],
            ),
          ),
        ),
      );
    }
  }

