import 'package:injectable/injectable.dart';

import 'package:drift/drift.dart';
import '../models/dbms_item.dart';
import 'dbms_database.dart';


/// Репозиторий элементов справочника.
/// Единственное место, где знают о существовании Drift:
/// BLoC и UI работают только с доменной моделью DbmsItem.
@lazySingleton
class DbmsRepository {
  final AppDatabase _db;

  // Зависимость приходит извне (через конструктор) — это и есть DI.
  DbmsRepository(this._db);

  /// READ: все элементы списка
  Future<List<DbmsItem>> getAllItems() async {
    final rows = await _db.select(_db.dbmsItems).get();
    return rows.map(_mapRow).toList();
  }

  /// READ: один элемент по id (null, если не найден)
  Future<DbmsItem?> getItemById(int id) async {
    final row = await (_db.select(_db.dbmsItems)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  /// CREATE: добавить элемент, возвращает выданный автоинкрементом id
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

  /// UPDATE: заменить элемент целиком по его id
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

  /// DELETE: удалить элемент по id, возвращает число удалённых строк
  Future<int> deleteItem(int id) {
    return (_db.delete(_db.dbmsItems)..where((t) => t.id.equals(id))).go();
  }

  /// Преобразование строки таблицы (DbmsItemRow) в доменную модель (DbmsItem).
  /// Ключевая обязанность репозитория: наружу типы Drift не утекают.
  DbmsItem _mapRow(DbmsItemRow row) => DbmsItem(
        id: row.id,
        title: row.title,
        description: row.description,
        fullDescription: row.fullDescription,
        logoAsset: row.logoAsset,
        iconName: row.iconName,
      );
}