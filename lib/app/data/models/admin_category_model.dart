class AdminCategoryModel {
  final String id;
  final String name;
  final int itemCount;
  final int createdAt;

  const AdminCategoryModel({
    required this.id,
    required this.name,
    required this.itemCount,
    required this.createdAt,
  });

  factory AdminCategoryModel.fromMap(String id, Map<String, dynamic> m) =>
      AdminCategoryModel(
        id: id,
        name: m['name'] ?? '',
        itemCount: (m['itemCount'] as num?)?.toInt() ?? 0,
        createdAt: (m['createdAt'] as num?)?.toInt() ?? 0,
      );
}