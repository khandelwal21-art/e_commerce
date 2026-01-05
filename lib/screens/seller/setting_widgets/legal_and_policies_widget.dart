import 'package:flutter/material.dart';
import '../../../constants/my_color_constants.dart';
import '../../../widgets/common_app_bar.dart';
import '../widgets/notice_board_card_widget.dart';

List<Map<String,dynamic>> orders=[
  {
    'name':"Anti Phishing Policy ",
  },
  {
    'name':"Privacy Policy",

  },
  {
    'name':"Intellectual Property Policy ",

  },
  {
    'name':"Anti Phishing Policy ",
  },
  {
    'name':"Privacy Policy",

  },
  {
    'name':"Intellectual Property Policy ",

  },


];
class LegalAndPoliciesWidget extends StatelessWidget {
  const LegalAndPoliciesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.transparent,
      appBar: CommonAppBar(),
      body:  Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: MyColorConstants.mainGradient,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 22),
          child: Column(
            children: [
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
