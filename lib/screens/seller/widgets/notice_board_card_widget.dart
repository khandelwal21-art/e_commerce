import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:flutter/material.dart';

class NoticeBoardCardWidget extends StatelessWidget {
  final String name;
  const NoticeBoardCardWidget(
      {super.key,
        required this.name,
      });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 12),
        child: Row(crossAxisAlignment: .start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child:
                    Text(
                      maxLines: 2,
                      name,style: AppTextStyles.subHeadingTextStyle.copyWith(color: Colors.black,fontSize: 18),),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: MyColorConstants.textPrimaryAccent
                  )
              ),
            ),

          ],
        ),
      ),
    );
  }
}
