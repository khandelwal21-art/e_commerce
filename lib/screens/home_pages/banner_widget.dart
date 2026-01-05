import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class BannerWidget extends StatelessWidget {
 final  CarouselController  buttonCarouselController = CarouselController();
 BannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
        children: <Widget>[
          CarouselSlider(
            items: items,
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 0.9,
              aspectRatio: 2.1,
              initialPage: 2,
            ),
          ),

        ]
    );
  }
}

final List<Widget> items = [
  ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Image.asset(
     'assets/Banners/fashion-collection-facebook-template_23-2149966301.jpg',      fit: BoxFit.cover,
      width: double.infinity,
    ),
  ),
  ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Image.asset(
      'assets/Banners/fashion-template-design_23-2151198045.jpg',
      fit: BoxFit.cover,
      width: double.infinity,
    ),
  ),
  ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Image.asset(
      'assets/Banners/young-woman-beautiful-dress_1303-17512.jpg',
      fit: BoxFit.cover,
      width: double.infinity,
    ),
  ),
  ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Image.asset(
      'assets/Banners/young-woman-with-shopping-bags-beautiful-dress_1303-17550(1).jpg',
      fit: BoxFit.cover,
      width: double.infinity,
    ),
  ),
];
