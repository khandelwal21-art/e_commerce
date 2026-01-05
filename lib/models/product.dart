 class ProductModel {
  String name;
  double price;
  String category; // Category ka ObjectID
  String itemTag;
  String shippingTag;
  int quantity;
  int discount;
  List<String> images;

  ProductModel({
    required this.name,
    required this.price,
    required this.category,
    required this.itemTag,
    required this.shippingTag,
    required this.quantity,
    required this.discount,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      name: json["name"],
      price: (json["price"] as num).toDouble(),
      category: json["category"],
      itemTag: json["itemTag"] ?? "",
      shippingTag: json["shippingTag"] ?? "",
      quantity: json["quantity"] ?? 0,
      discount: json["discount"] ?? 0,
      images: json["images"] != null
          ? List<String>.from(json["images"])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "price": price,
      "category": category,
      "itemTag": itemTag,
      "shippingTag": shippingTag,
      "quantity": quantity,
      "discount": discount,
      "images": images,
    };
  }
}
