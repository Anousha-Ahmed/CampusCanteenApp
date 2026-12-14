class MenuItemModel {
  final String id;
  final String name;
  final String categoryId;
  final String categoryName;
  final int price;
  final int discount; // percent
  final String photoBase64;
  final int createdAt;

  const MenuItemModel({
    this.id = '',
    required this.name,
    required this.categoryId,
    required this.categoryName,
    required this.price,
    this.discount = 0,
    this.photoBase64 = '',
    required this.createdAt,
  });

  bool get hasDiscount => discount > 0;
  int get finalPrice => (price * (100 - discount) / 100).round();

  Map<String, dynamic> toMap() => {
        'name': name,
        'categoryId': categoryId,
        'categoryName': categoryName,
        'price': price,
        'discount': discount,
        'photoBase64': photoBase64,
        'createdAt': createdAt,
      };

  factory MenuItemModel.fromMap(String id, Map<String, dynamic> m) =>
      MenuItemModel(
        id: id,
        name: m['name'] ?? '',
        categoryId: m['categoryId'] ?? '',
        categoryName: m['categoryName'] ?? '',
        price: (m['price'] as num?)?.toInt() ?? 0,
        discount: (m['discount'] as num?)?.toInt() ?? 0,
        photoBase64: m['photoBase64'] ?? '',
        createdAt: (m['createdAt'] as num?)?.toInt() ?? 0,
      );
}