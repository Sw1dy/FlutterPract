import 'package:injectable/injectable.dart';

import 'package:drift/drift.dart';
import '../models/dbms_item.dart';
import 'dbms_database.dart';



@lazySingleton
class DbmsRepository {
  final AppDatabase _db;


  DbmsRepository(this._db);


  Future<List<DbmsItem>> getAllItems() async {
    final rows = await _db.select(_db.dbmsItems).get();
    return rows.map(_mapRow).toList();
  }

  Future<DbmsItem?> getItemById(int id) async {
    final row = await (_db.select(_db.dbmsItems)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  
  Future<int> addItem({
    required String title,
    required String description,
    required String fullDescription,
    required String logoAsset,
    required String iconName,
  }) {
    return _db.into(_db.dbmsItems).insert(
          DbmsItemsCompanion.insert(
            title: title,
            description: description,
            fullDescription: fullDescription,
            logoAsset: logoAsset,
            iconName: iconName,
          ),
        );
  }


  Future<bool> updateItem(DbmsItem item) {
    return _db.update(_db.dbmsItems).replace(
          DbmsItemsCompanion(
            id: Value(item.id),
            title: Value(item.title),
            description: Value(item.description),
            fullDescription: Value(item.fullDescription),
            logoAsset: Value(item.logoAsset),
            iconName: Value(item.iconName),
          ),
        );
  }

  
  Future<int> deleteItem(int id) {
    return (_db.delete(_db.dbmsItems)..where((t) => t.id.equals(id))).go();
  }

  
  DbmsItem _mapRow(DbmsItemRow row) => DbmsItem(
        id: row.id,
        title: row.title,
        description: row.description,
        fullDescription: row.fullDescription,
        logoAsset: row.logoAsset,
        iconName: row.iconName,
      );
}