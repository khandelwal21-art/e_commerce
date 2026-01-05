import 'package:ecommerce/widgets/category_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:visibility_detector/visibility_detector.dart';

final List<Map<String, String>> categories = [
  {
    'image': 'assets/images/kurti_images/casual_kurti_4.jpg',
    'title': 'Casual Kurtis',
    'subtitle': 'Everyday Wear',
  },
  {
    'image': 'assets/images/kurti_images/party_wear_img.webp',
    'title': 'Party Wear',
    'subtitle': 'Shine Bright',
  },
  {
    'image': 'assets/images/kurti_images/rayon_kuri_4.jpg',
    'title': 'Rayon',
    'subtitle': 'Ethnic Collection',
  },
  {
    'image': 'assets/images/kurti_images/cotton_kurti.webp',
    'title': 'Cotton',
    'subtitle': 'Trendy & Chic',
  },
];

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return  SliverList(
      delegate: SliverChildBuilderDelegate((context, index)
      {
        final category = categories[index];
        final fromLeft = index % 2 == 0;

        return _AnimatedCategoryCard(
          imageUrl: category['image']!,
          title: category['title']!,
          subtitle: category['subtitle']!,
          fromLeft: fromLeft,
        );
      }, childCount: categories.length),
    );
  }
}

class _AnimatedCategoryCard extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final bool fromLeft;

  const _AnimatedCategoryCard({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.fromLeft = true,
  });

  @override
  State<_AnimatedCategoryCard> createState() => _AnimatedCategoryCardState();
}

class _AnimatedCategoryCardState extends State<_AnimatedCategoryCard>
    with SingleTickerProviderStateMixin

{
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(widget.fromLeft ? -0.2 : 0.2, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (!_isVisible && info.visibleFraction > 0.1) {
      _controller.forward();
      _isVisible = true;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.title),
      onVisibilityChanged: _onVisibilityChanged,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: CategoryCard(
              imageUrl: widget.imageUrl,
              title: widget.title,
              subtitle: widget.subtitle,
            ),
          ),
        ),
      ),
    );
  }
}

