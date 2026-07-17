class ProductModel {
  final int? id;
  final String name;
  final double price;
  final int stock;
  final int? categoryId;

  ProductModel({
    this.id,
    required this.name,
    required this.price,
    required this.stock,
    this.categoryId,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['ProductID'],
      name: map['ProductName'],
      price: (map['Price'] as num).toDouble(),
      stock: map['Stock'],
      categoryId: map['CategoryID'],
    );
  }
}