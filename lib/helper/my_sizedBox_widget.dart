import 'package:flutter/cupertino.dart';

class MySizedBoxWidget extends StatelessWidget {
  final double height;
  const MySizedBoxWidget({super.key,required this.height});

  @override
  Widget build(BuildContext context) {
    return  SliverToBoxAdapter(
        child: SizedBox(height: height)
    );
  }
}
