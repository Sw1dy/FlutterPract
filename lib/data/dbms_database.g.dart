// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbms_database.dart';

// ignore_for_file: type=lint
class $DbmsItemsTable extends DbmsItems
    with TableInfo<$DbmsItemsTable, DbmsItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DbmsItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullDescriptionMeta = const VerificationMeta(
    'fullDescription',
  );
  @override
  late final GeneratedColumn<String> fullDescription = GeneratedColumn<String>(
    'full_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logoAssetMeta = const VerificationMeta(
    'logoAsset',
  );
  @override
  late final GeneratedColumn<String> logoAsset = GeneratedColumn<String>(
    'logo_asset',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    fullDescription,
    logoAsset,
    iconName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dbms_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbmsItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('full_description')) {
      context.handle(
        _fullDescriptionMeta,
        fullDescription.isAcceptableOrUnknown(
          data['full_description']!,
          _fullDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fullDescriptionMeta);
    }
    if (data.containsKey('logo_asset')) {
      context.handle(
        _logoAssetMeta,
        logoAsset.isAcceptableOrUnknown(data['logo_asset']!, _logoAssetMeta),
      );
    } else if (isInserting) {
      context.missing(_logoAssetMeta);
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    } else if (isInserting) {
      context.missing(_iconNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbmsItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbmsItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      fullDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_description'],
      )!,
      logoAsset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_asset'],
      )!,
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      )!,
    );
  }

  @override
  $DbmsItemsTable createAlias(String alias) {
    return $DbmsItemsTable(attachedDatabase, alias);
  }
}

class DbmsItemRow extends DataClass implements Insertable<DbmsItemRow> {
  final int id;
  final String title;
  final String description;
  final String fullDescription;
  final String logoAsset;
  final String iconName;
  const DbmsItemRow({
    required this.id,
    required this.title,
    required this.description,
    required this.fullDescription,
    required this.logoAsset,
    required this.iconName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['full_description'] = Variable<String>(fullDescription);
    map['logo_asset'] = Variable<String>(logoAsset);
    map['icon_name'] = Variable<String>(iconName);
    return map;
  }

  DbmsItemsCompanion toCompanion(bool nullToAbsent) {
    return DbmsItemsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      fullDescription: Value(fullDescription),
      logoAsset: Value(logoAsset),
      iconName: Value(iconName),
    );
  }

  factory DbmsItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbmsItemRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      fullDescription: serializer.fromJson<String>(json['fullDescription']),
      logoAsset: serializer.fromJson<String>(json['logoAsset']),
      iconName: serializer.fromJson<String>(json['iconName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'fullDescription': serializer.toJson<String>(fullDescription),
      'logoAsset': serializer.toJson<String>(logoAsset),
      'iconName': serializer.toJson<String>(iconName),
    };
  }

  DbmsItemRow copyWith({
    int? id,
    String? title,
    String? description,
    String? fullDescription,
    String? logoAsset,
    String? iconName,
  }) => DbmsItemRow(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    fullDescription: fullDescription ?? this.fullDescription,
    logoAsset: logoAsset ?? this.logoAsset,
    iconName: iconName ?? this.iconName,
  );
  DbmsItemRow copyWithCompanion(DbmsItemsCompanion data) {
    return DbmsItemRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      fullDescription: data.fullDescription.present
          ? data.fullDescription.value
          : this.fullDescription,
      logoAsset: data.logoAsset.present ? data.logoAsset.value : this.logoAsset,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbmsItemRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('fullDescription: $fullDescription, ')
          ..write('logoAsset: $logoAsset, ')
          ..write('iconName: $iconName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, description, fullDescription, logoAsset, iconName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbmsItemRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.fullDescription == this.fullDescription &&
          other.logoAsset == this.logoAsset &&
          other.iconName == this.iconName);
}

class DbmsItemsCompanion extends UpdateCompanion<DbmsItemRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> fullDescription;
  final Value<String> logoAsset;
  final Value<String> iconName;
  const DbmsItemsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.fullDescription = const Value.absent(),
    this.logoAsset = const Value.absent(),
    this.iconName = const Value.absent(),
  });
  DbmsItemsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String description,
    required String fullDescription,
    required String logoAsset,
    required String iconName,
  }) : title = Value(title),
       description = Value(description),
       fullDescription = Value(fullDescription),
       logoAsset = Value(logoAsset),
       iconName = Value(iconName);
  static Insertable<DbmsItemRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? fullDescription,
    Expression<String>? logoAsset,
    Expression<String>? iconName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (fullDescription != null) 'full_description': fullDescription,
      if (logoAsset != null) 'logo_asset': logoAsset,
      if (iconName != null) 'icon_name': iconName,
    });
  }

  DbmsItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? description,
    Value<String>? fullDescription,
    Value<String>? logoAsset,
    Value<String>? iconName,
  }) {
    return DbmsItemsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      fullDescription: fullDescription ?? this.fullDescription,
      logoAsset: logoAsset ?? this.logoAsset,
      iconName: iconName ?? this.iconName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (fullDescription.present) {
      map['full_description'] = Variable<String>(fullDescription.value);
    }
    if (logoAsset.present) {
      map['logo_asset'] = Variable<String>(logoAsset.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DbmsItemsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('fullDescription: $fullDescription, ')
          ..write('logoAsset: $logoAsset, ')
          ..write('iconName: $iconName')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DbmsItemsTable dbmsItems = $DbmsItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [dbmsItems];
}

typedef $$DbmsItemsTableCreateCompanionBuilder = DbmsItemsCompanion Function({
  Value<int> id,
  required String title,
  required String description,
  required String fullDescription,
  required String logoAsset,
  required String iconName,
});
typedef $$DbmsItemsTableUpdateCompanionBuilder = DbmsItemsCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> description,
  Value<String> fullDescription,
  Value<String> logoAsset,
  Value<String> iconName,
});

class $$DbmsItemsTableFilterComposer
    extends Composer<_$AppDatabase, $DbmsItemsTable> {
  $$DbmsItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoAsset => $composableBuilder(
    column: $table.logoAsset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DbmsItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $DbmsItemsTable> {
  $$DbmsItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoAsset => $composableBuilder(
    column: $table.logoAsset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DbmsItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DbmsItemsTable> {
  $$DbmsItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logoAsset =>
      $composableBuilder(column: $table.logoAsset, builder: (column) => column);

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);
}

class $$DbmsItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DbmsItemsTable,
          DbmsItemRow,
          $$DbmsItemsTableFilterComposer,
          $$DbmsItemsTableOrderingComposer,
          $$DbmsItemsTableAnnotationComposer,
          $$DbmsItemsTableCreateCompanionBuilder,
          $$DbmsItemsTableUpdateCompanionBuilder,
          (
            DbmsItemRow,
            BaseReferences<_$AppDatabase, $DbmsItemsTable, DbmsItemRow>,
          ),
          DbmsItemRow,
          PrefetchHooks Function()
        > {
  $$DbmsItemsTableTableManager(_$AppDatabase db, $DbmsItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DbmsItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DbmsItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DbmsItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> fullDescription = const Value.absent(),
                Value<String> logoAsset = const Value.absent(),
                Value<String> iconName = const Value.absent(),
              }) => DbmsItemsCompanion(
                id: id,
                title: title,
                description: description,
                fullDescription: fullDescription,
                logoAsset: logoAsset,
                iconName: iconName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String description,
                required String fullDescription,
                required String logoAsset,
                required String iconName,
              }) => DbmsItemsCompanion.insert(
                id: id,
                title: title,
                description: description,
                fullDescription: fullDescription,
                logoAsset: logoAsset,
                iconName: iconName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DbmsItemsTable, DbmsItemRow>(table),
                  BaseReferences<_$AppDatabase, $DbmsItemsTable, DbmsItemRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DbmsItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DbmsItemsTable,
      DbmsItemRow,
      $$DbmsItemsTableFilterComposer,
      $$DbmsItemsTableOrderingComposer,
      $$DbmsItemsTableAnnotationComposer,
      $$DbmsItemsTableCreateCompanionBuilder,
      $$DbmsItemsTableUpdateCompanionBuilder,
      (
        DbmsItemRow,
        BaseReferences<_$AppDatabase, $DbmsItemsTable, DbmsItemRow>,
      ),
      DbmsItemRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DbmsItemsTableTableManager get dbmsItems =>
      $$DbmsItemsTableTableManager(_db, _db.dbmsItems);
}
