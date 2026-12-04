import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'dbms_database.g.dart';

/// Таблица элементов справочника СУБД.
/// @DataClassName защищает от конфликта имён с доменной моделью DbmsItem.
@DataClassName('DbmsItemRow')
class DbmsItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get fullDescription => text()();
  TextColumn get logoAsset => text()(); // путь к изображению в assets
  TextColumn get iconName => text()(); // имя иконки для UI-слоя
}

/// Локальная база данных приложения.
@lazySingleton
@DriftDatabase(tables: [DbmsItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(driftDatabase(
          name: 'dbms_drift',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ));

  @override
  int get schemaVersion => 1;

  /// Стратегия миграций и первичное заполнение.
  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          // Создаём все таблицы
          await m.createAll();

          // Начальное заполнение — бывшие моковые данные из dbms_data.dart
          await batch((b) {
            b.insertAll(dbmsItems, [
              DbmsItemsCompanion.insert(
                title: 'SQL',
                description: 'Стандартный язык запросов к реляционным СУБД',
                fullDescription:
                    'SQL (Structured Query Language) — декларативный язык '
                    'описания и манипулирования данными в реляционных базах данных. '
                    'В отличие от языков программирования общего назначения, SQL '
                    'описывает не процедуру выполнения операций, а тот результат, '
                    'который необходимо получить.\n\n'
                    'Язык включает несколько групп команд: DDL (CREATE, ALTER, DROP) '
                    'для определения структур данных, DML (SELECT, INSERT, UPDATE, '
                    'DELETE) для манипулирования данными и DCL (GRANT, REVOKE) для '
                    'управления правами доступа. Стандарт SQL утверждён ANSI и ISO и '
                    'поддерживается практически всеми реляционными СУБД: PostgreSQL, '
                    'MySQL, Oracle, Microsoft SQL Server, SQLite.\n\n'
                    'Благодаря декларативности СУБД сама выбирает оптимальный план '
                    'выполнения запроса, а стандартизация языка делает знания '
                    'переносимыми между различными системами управления базами данных.',
                logoAsset: 'assets/images/sql_logo.png',
                iconName: 'data_object',
              ),
              DbmsItemsCompanion.insert(
                title: 'PostgreSQL',
                description: 'Объектно-реляционная СУБД с открытым исходным кодом',
                fullDescription:
                    'PostgreSQL — мощная объектно-реляционная система '
                    'управления базами данных с более чем тридцатилетней историей '
                    'активной разработки. Распространяется под свободной лицензией и '
                    'славится надёжностью, богатым функционалом и строгим следованием '
                    'стандарту SQL.\n\n'
                    'Ключевые особенности: полная поддержка ACID, многоверсионное '
                    'управление параллельным доступом (MVCC), сложные типы данных '
                    '(JSON/JSONB, массивы, геометрические типы), расширяемость через '
                    'пользовательские типы, функции и расширения (PostGIS, pgcrypto), '
                    'а также триггеры, хранимые процедуры и оконные функции.\n\n'
                    'PostgreSQL применяется в проектах любого масштаба — от небольших '
                    'приложений до высоконагруженных систем с репликацией и '
                    'партиционированием, где выступает основным хранилищем данных.',
                logoAsset: 'assets/images/postgres_logo.png',
                iconName: 'storage',
              ),
              DbmsItemsCompanion.insert(
                title: 'Redis',
                description: 'Высокопроизводительная СУБД типа «ключ-значение»',
                fullDescription:
                    'Redis (Remote Dictionary Server) — '
                    'высокопроизводительная СУБД типа «ключ-значение», работающая '
                    'в оперативной памяти. Данные хранятся в ОЗУ, что обеспечивает '
                    'рекордную скорость чтения и записи, а механизмы персистентности '
                    'позволяют сохранять состояние на диск.\n\n'
                    'Redis поддерживает богатые структуры данных: строки, списки, '
                    'множества, хеш-таблицы, отсортированные множества и потоки. '
                    'Благодаря этому он используется не только как кэш, но и как '
                    'брокер сообщений, хранилище сессий, система аналитики в реальном '
                    'времени и сервер лидербордов.\n\n'
                    'Репликация, Pub/Sub, транзакции и скрипты на Lua делают Redis '
                    'универсальным инструментом для построения высокопроизводительных '
                    'распределённых систем.',
                logoAsset: 'assets/images/redis_logo.png',
                iconName: 'memory',
              ),
            ]);
          });
        },
      );
}