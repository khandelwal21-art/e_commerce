class Banner {
  final String eventName;
  final String eventType;
  final String description;
  final String startDate;
  final String endDate;
  final double discount;
  final double maxDiscountAmount;
  final double minPurchaseAmount;
  final String bannerUrl;
  final List<String> categories;
  final int priority;

  Banner({
    required this.eventName,
    required this.eventType,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.discount,
    required this.maxDiscountAmount,
    required this.minPurchaseAmount,
    required this.bannerUrl,
    required this.categories,
    required this.priority,
  });

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
        eventName: json['eventName'],
        eventType: json['eventType'],
        description: json['description'],
        startDate: json['startDate'],
        endDate: json['endDate'],
        discount: json['discount'].toDouble(),
      priority: json["priority"],
        maxDiscountAmount:
            (json['maxDiscountAmount'] as num).toDouble(),
        minPurchaseAmount:
            (json['minPurchaseAmount'] as num).toDouble(),
        bannerUrl: json['bannerUrl'],
        categories:  ( (json["categories"] as List)
            .map((e) => e["Category"].toString())
            .toList()
        ),
        );
  }