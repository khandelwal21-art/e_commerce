import 'package:ecommerce/screens/seller/support_screen_widgets/return_and_exchange_widget.dart';
import 'package:ecommerce/screens/seller/widgets/notice_board_card_widget.dart';
import 'package:flutter/material.dart';
import '../../../../../../../constants/app_text_styles.dart';
List<Map<String,dynamic>> orders=[
  {
    'name':"Return/RTO & Exchange",
    'screen':ReturnAndExchangeWidget()
  },
  {
    'name':"Cataloging & Pricing",

  },
  {
    'name':"Orders & Delivery",

  },
  {
    'name':"Payments",

  },
  {
    'name':"Inventory",

  },
  {
    'name':"Account",

  },

  {
    'name':"Others",

  },



];
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      color: Colors.transparent,
      child:  Padding(
        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 22),
        child: Column(
          children: [
            Align(alignment:Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 7.0),
                  child: Text("Select issue Category",style: AppTextStyles.homeScreenHeadingTextStyle.copyWith(fontSize: 25,),),
                )),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top:20.0),
                child: ListView.builder(
                    itemCount: orders.length,
                    itemBuilder: (context,index){
                      final order=orders[index];
                      return InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>order['screen']));
                        },
                        child: NoticeBoardCardWidget(
                          name: order['name'],
                        ),
                      );
        
                    }),
              ),
            )
          ],
        ),
      ),
    );
  }
}
