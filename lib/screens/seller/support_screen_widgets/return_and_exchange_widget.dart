import 'package:ecommerce/screens/seller/support_screen_widgets/return_and_exchange_widget_second.dart';
import 'package:flutter/material.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/my_color_constants.dart';
import '../../../widgets/common_app_bar.dart';
import '../widgets/notice_board_card_widget.dart';

List<Map<String,dynamic>> orders=[
  {
    'name':"I have not receive my Return/RTO shipment",
  },
  {
    'name':"I have receive wrong item",
  },
  {
    'name':"Received a damaged product",
  },

  {
    'name':"Received a defective product",
  },

  {
    'name':"Wrong item delivered",
  },

  {
    'name':"Poor quality / material issue",
  },

  {
    'name':"Different color / design than ordered",
  },

  {
    'name':"Payment issue / duplicate order",
  },

  {
    'name':"Want a replacement instead of refund",
  },

  {
    'name':"Want to exchange for different size",
  },




];
class ReturnAndExchangeWidget extends StatelessWidget {
  const ReturnAndExchangeWidget({super.key});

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
                          Text("Select your Issue",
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
                        return InkWell(
                          onTap: (){
                           Navigator.push(context, MaterialPageRoute(builder: (context)=>ReturnAndExchangeWidgetSecond(title: order['name'], subTitle: "To check for Return /Rto shipment,please provided", orderId: "ABC", awbNumber: "DEF", skuId: "GHI")));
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
      ),
    );
  }
}
