import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/admin_category_model.dart';

class CategoryService {
  final _col = FirebaseFirestore.instance.collection('categories');

  Stream<List<AdminCategoryModel>> watch() => _col.snapshots().map((snap) {
        final list = snap.docs
            .map((d) => AdminCategoryModel.fromMap(d.id, d.data()))
            .toList();
        list.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        return list;
      });

  Future<void> add(String name) => _col.add({
        'name': name,
        'itemCount': 0,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
      });
}