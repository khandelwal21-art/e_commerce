import 'package:flutter/material.dart';

class RatingWidget extends StatelessWidget {
  final int rating;
  const RatingWidget( {super.key,required this.rating});

  @override
  Widget build(BuildContext context) {
     return Row(
      children: List.generate(
        5,
            (index) => Icon(
          Icons.star,
          size: 16,
          color: index < rating
              ? Colors.amber
              : Colors.grey.shade300,
        ),
      ),
    );
  }
}
