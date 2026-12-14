import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/menu_item_model.dart';

class MenuService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _items =>
      _db.collection('menu_items');

  DocumentReference<Map<String, dynamic>> _cat(String id) =>
      _db.collection('categories').doc(id);

  List<MenuItemModel> _parse(QuerySnapshot<Map<String, dynamic>> snap) {
    final list =
        snap.docs.map((d) => MenuItemModel.fromMap(d.id, d.data())).toList();
    list.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return list;
  }

  Stream<List<MenuItemModel>> watchByCategory(String categoryId) => _items
      .where('categoryId', isEqualTo: categoryId)
      .snapshots()
      .map(_parse);

  Stream<List<MenuItemModel>> watchAll() => _items.snapshots().map(_parse);

  Future<void> add(MenuItemModel m) async {
    final batch = _db.batch();
    batch.set(_items.doc(), m.toMap());
    batch.update(_cat(m.categoryId), {'itemCount': FieldValue.increment(1)});
    await batch.commit();
  }

  Future<void> update(MenuItemModel old, MenuItemModel updated) async {
    final batch = _db.batch();
    batch.update(_items.doc(updated.id), updated.toMap());
    if (old.categoryId != updated.categoryId) {
      batch.update(
          _cat(old.categoryId), {'itemCount': FieldValue.increment(-1)});
      batch.update(
          _cat(updated.categoryId), {'itemCount': FieldValue.increment(1)});
    }
    await batch.commit();
  }

  Future<void> delete(MenuItemModel m) async {
    final batch = _db.batch();
    batch.delete(_items.doc(m.id));
    batch.update(_cat(m.categoryId), {'itemCount': FieldValue.increment(-1)});
    await batch.commit();
  }

  Future<void> addDeal(Map<String, dynamic> data) =>
      _db.collection('deals').add(data);
}