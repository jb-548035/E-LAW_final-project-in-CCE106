class CartItemModel {
  final String productId;
  final String productName;
  final int quantity;
  final double price;
  final double subtotal;
  final String imageUrl;
  final String? selectedColor;
  final int stockQuantity;

  CartItemModel({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.subtotal,
    required this.imageUrl,
    this.selectedColor,
    required this.stockQuantity,
  });

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'productName': productName,
    'quantity': quantity,
    'price': price,
    'subtotal': subtotal,
    'imageUrl': imageUrl,
    'selectedColor': selectedColor,
    'stockQuantity': stockQuantity,
  };

  factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(
    productId: json['productId'],
    productName: json['productName'],
    quantity: json['quantity'],
    price: json['price'].toDouble(),
    subtotal: json['subtotal'].toDouble(),
    imageUrl: json['imageUrl'],
    selectedColor: json['selectedColor'],
    stockQuantity: json['stockQuantity'],
  );
}
