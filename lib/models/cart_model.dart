class CartModel {
  final String menuId;
  final String name;
  final double price;
  final int quantity;
  final String size;
  final int sugar;
  final String imageUrl;

  CartModel({
    required this.menuId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.size,
    required this.sugar,
    required this.imageUrl,
  });

  factory CartModel.fromMap(Map<String, dynamic> data) {
    return CartModel(
      menuId: data['menuId'] ?? '',
      name: data['name'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      quantity: data['quantity'] ?? 1,
      size: data['size'] ?? 'Medium',
      sugar: data['sugar'] ?? 100,
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'menuId': menuId,
      'name': name,
      'price': price,
      'quantity': quantity,
      'size': size,
      'sugar': sugar,
      'imageUrl': imageUrl,
    };
  }
}