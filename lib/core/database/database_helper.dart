import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('pc_builder.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final String dbPath = join(appDocDir.path, filePath);
    
    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // Users table
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        firebase_uid TEXT UNIQUE NOT NULL,
        email TEXT NOT NULL,
        display_name TEXT,
        created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        last_synced TEXT
      )
    ''');

    await db.execute('CREATE INDEX idx_users_firebase_uid ON users(firebase_uid)');
    await db.execute('CREATE INDEX idx_users_email ON users(email)');

    // Components table
    await db.execute('''
      CREATE TABLE components (
        id TEXT PRIMARY KEY,
        category TEXT NOT NULL,
        name TEXT NOT NULL,
        brand TEXT NOT NULL,
        model TEXT NOT NULL,
        specifications TEXT NOT NULL,
        image_url TEXT,
        tdp INTEGER,
        base_price REAL,
        socket_type TEXT,
        ram_type TEXT,
        max_ram_speed INTEGER,
        form_factor TEXT,
        length_mm INTEGER,
        height_mm INTEGER,
        generation TEXT,
        performance_tier TEXT,
        created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        last_synced TEXT
      )
    ''');

    await db.execute('CREATE INDEX idx_components_category ON components(category)');
    await db.execute('CREATE INDEX idx_components_brand ON components(brand)');
    await db.execute('CREATE INDEX idx_components_socket_type ON components(socket_type)');
    await db.execute('CREATE INDEX idx_components_ram_type ON components(ram_type)');
    await db.execute('CREATE INDEX idx_components_performance_tier ON components(performance_tier)');
    await db.execute('CREATE INDEX idx_components_name ON components(name)');

    // Builds table
    await db.execute('''
      CREATE TABLE builds (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        name TEXT NOT NULL,
        is_template INTEGER DEFAULT 0,
        compatibility_score INTEGER DEFAULT 0,
        gaming_score INTEGER DEFAULT 0,
        productivity_score INTEGER DEFAULT 0,
        total_price REAL DEFAULT 0,
        total_tdp INTEGER DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        last_synced TEXT,
        is_deleted INTEGER DEFAULT 0,
        FOREIGN KEY (user_id) REFERENCES users (id)
      )
    ''');

    await db.execute('CREATE INDEX idx_builds_user_id ON builds(user_id)');
    await db.execute('CREATE INDEX idx_builds_is_template ON builds(is_template)');
    await db.execute('CREATE INDEX idx_builds_updated_at ON builds(updated_at)');

    // Build components table
    await db.execute('''
      CREATE TABLE build_components (
        id TEXT PRIMARY KEY,
        build_id TEXT NOT NULL,
        component_id TEXT NOT NULL,
        category TEXT NOT NULL,
        added_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (build_id) REFERENCES builds (id) ON DELETE CASCADE,
        FOREIGN KEY (component_id) REFERENCES components (id)
      )
    ''');

    await db.execute('CREATE INDEX idx_build_components_build_id ON build_components(build_id)');
    await db.execute('CREATE INDEX idx_build_components_component_id ON build_components(component_id)');
    await db.execute('CREATE UNIQUE INDEX unique_build_category ON build_components(build_id, category)');

    // Prices table
    await db.execute('''
      CREATE TABLE prices (
        id TEXT PRIMARY KEY,
        component_id TEXT NOT NULL,
        retailer_name TEXT NOT NULL,
        price REAL NOT NULL,
        url TEXT,
        currency TEXT DEFAULT 'USD',
        scraped_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        is_available INTEGER DEFAULT 1,
        FOREIGN KEY (component_id) REFERENCES components (id)
      )
    ''');

    await db.execute('CREATE INDEX idx_prices_component_id ON prices(component_id)');
    await db.execute('CREATE INDEX idx_prices_retailer ON prices(retailer_name)');
    await db.execute('CREATE INDEX idx_prices_scraped_at ON prices(scraped_at)');

    // Sync queue table
    await db.execute('''
      CREATE TABLE sync_queue (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        operation TEXT NOT NULL,
        table_name TEXT NOT NULL,
        record_id TEXT NOT NULL,
        data TEXT,
        status TEXT DEFAULT 'pending',
        retry_count INTEGER DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        synced_at TEXT,
        FOREIGN KEY (user_id) REFERENCES users (id)
      )
    ''');

    await db.execute('CREATE INDEX idx_sync_queue_user_id ON sync_queue(user_id)');
    await db.execute('CREATE INDEX idx_sync_queue_status ON sync_queue(status)');
    await db.execute('CREATE INDEX idx_sync_queue_created_at ON sync_queue(created_at)');
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    // Handle future migrations
    if (oldVersion < 2) {
      // Example: Add new column in version 2
      // await db.execute('ALTER TABLE users ADD COLUMN new_field TEXT');
    }
  }

  // Generic CRUD operations
  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert(table, data, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
    String? orderBy,
    int? limit,
  }) async {
    final db = await database;
    return await db.query(
      table,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
    );
  }

  Future<int> update(
    String table,
    Map<String, dynamic> data, {
    required String where,
    required List<dynamic> whereArgs,
  }) async {
    final db = await database;
    return await db.update(table, data, where: where, whereArgs: whereArgs);
  }

  Future<int> delete(
    String table, {
    required String where,
    required List<dynamic> whereArgs,
  }) async {
    final db = await database;
    return await db.delete(table, where: where, whereArgs: whereArgs);
  }

  Future<List<Map<String, dynamic>>> rawQuery(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawQuery(sql, arguments);
  }

  Future<int> rawInsert(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawInsert(sql, arguments);
  }

  Future<int> rawUpdate(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawUpdate(sql, arguments);
  }

  Future<int> rawDelete(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawDelete(sql, arguments);
  }

  // Transaction support
  Future<T> transaction<T>(Future<T> Function(Transaction txn) action) async {
    final db = await database;
    return await db.transaction(action);
  }

  // Batch operations
  Future<List<dynamic>> batch(Function(Batch batch) operations) async {
    final db = await database;
    final batch = db.batch();
    operations(batch);
    return await batch.commit();
  }

  // Clear all data (for testing/debugging)
  Future<void> clearAllData() async {
    final db = await database;
    await db.delete('sync_queue');
    await db.delete('prices');
    await db.delete('build_components');
    await db.delete('builds');
    await db.delete('components');
    await db.delete('users');
  }

  // Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
  }

  // Delete database (for testing)
  Future<void> deleteDatabase() async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final String dbPath = join(appDocDir.path, 'pc_builder.db');
    await databaseFactory.deleteDatabase(dbPath);
    _database = null;
  }
}
