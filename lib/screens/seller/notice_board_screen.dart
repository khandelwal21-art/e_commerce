import 'package:ecommerce/screens/seller/widgets/notice_board_card_widget.dart';
import 'package:ecommerce/screens/seller/widgets/seller_order_card.dart';
import 'package:flutter/material.dart';

import '../../constants/app_text_styles.dart';
import '../../constants/my_color_constants.dart';
import '../../widgets/common_app_bar.dart';


List<Map<String,dynamic>> orders=[
  {
    'name':"ManPower Issue",
    },
  {
    'name':"Product Issue",

  },
  {
    'name':"Local Strike",

  },
  {
    'name':"Sick Leave",

  },

];

class NoticeBoardScreen extends StatelessWidget {
  const NoticeBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
              SizedBox(
                width: double.infinity,
                height: 60,
                child: Card(
                    elevation: 3,
                    color: MyColorConstants.textPrimaryAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Text("Reason for Optional Leave",
                            style: AppTextStyles.homeScreenCategoryHeadingTextStyle.
                            copyWith(color: Colors.white,fontSize: 17),)
                        ],
                      ),
                    )
                ),
              ),
              SizedBox(height: 12,),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top:20.0),
                  child: ListView.builder(
                      itemCount: orders.length,
                      itemBuilder: (context,index){
                        final order=orders[index];
                        return NoticeBoardCardWidget(
                          name: order['name'],
                        );
        
                      }),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
