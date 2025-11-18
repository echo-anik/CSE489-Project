import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';

class DatabaseRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // ========== User Operations ==========
  
  Future<Map<String, dynamic>?> getUserByFirebaseUid(String firebaseUid) async {
    final results = await _dbHelper.query(
      'users',
      where: 'firebase_uid = ?',
      whereArgs: [firebaseUid],
      limit: 1,
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<void> insertUser(Map<String, dynamic> user) async {
    await _dbHelper.insert('users', user);
  }

  Future<void> updateUser(String id, Map<String, dynamic> data) async {
    data['updated_at'] = DateTime.now().toIso8601String();
    await _dbHelper.update('users', data, where: 'id = ?', whereArgs: [id]);
  }

  // ========== Component Operations ==========
  
  Future<List<Map<String, dynamic>>> getComponentsByCategory(String category) async {
    return await _dbHelper.query(
      'components',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'brand, name',
    );
  }

  Future<List<Map<String, dynamic>>> searchComponents(String query) async {
    final searchPattern = '%$query%';
    return await _dbHelper.rawQuery('''
      SELECT * FROM components
      WHERE name LIKE ? OR brand LIKE ? OR model LIKE ?
      ORDER BY brand, name
    ''', [searchPattern, searchPattern, searchPattern]);
  }

  Future<List<Map<String, dynamic>>> filterComponents({
    String? category,
    List<String>? brands,
    double? minPrice,
    double? maxPrice,
    String? socketType,
    String? ramType,
    String? performanceTier,
  }) async {
    final where = <String>[];
    final whereArgs = <dynamic>[];

    if (category != null) {
      where.add('category = ?');
      whereArgs.add(category);
    }

    if (brands != null && brands.isNotEmpty) {
      where.add('brand IN (${brands.map((_) => '?').join(', ')})');
      whereArgs.addAll(brands);
    }

    if (minPrice != null) {
      where.add('base_price >= ?');
      whereArgs.add(minPrice);
    }

    if (maxPrice != null) {
      where.add('base_price <= ?');
      whereArgs.add(maxPrice);
    }

    if (socketType != null) {
      where.add('socket_type = ?');
      whereArgs.add(socketType);
    }

    if (ramType != null) {
      where.add('ram_type = ?');
      whereArgs.add(ramType);
    }

    if (performanceTier != null) {
      where.add('performance_tier = ?');
      whereArgs.add(performanceTier);
    }

    return await _dbHelper.query(
      'components',
      where: where.isNotEmpty ? where.join(' AND ') : null,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: 'brand, name',
    );
  }

  Future<Map<String, dynamic>?> getComponentById(String id) async {
    final results = await _dbHelper.query(
      'components',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<void> insertComponent(Map<String, dynamic> component) async {
    await _dbHelper.insert('components', component);
  }

  Future<void> updateComponent(String id, Map<String, dynamic> data) async {
    data['updated_at'] = DateTime.now().toIso8601String();
    await _dbHelper.update('components', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> insertComponentsBatch(List<Map<String, dynamic>> components) async {
    await _dbHelper.batch((batch) {
      for (final component in components) {
        batch.insert('components', component, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
  }

  // ========== Build Operations ==========
  
  Future<List<Map<String, dynamic>>> getBuildsByUser(String userId) async {
    return await _dbHelper.query(
      'builds',
      where: 'user_id = ? AND is_deleted = 0',
      whereArgs: [userId],
      orderBy: 'updated_at DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getTemplateBuild() async {
    return await _dbHelper.query(
      'builds',
      where: 'is_template = 1 AND is_deleted = 0',
      orderBy: 'name',
    );
  }

  Future<Map<String, dynamic>?> getBuildById(String id) async {
    final results = await _dbHelper.query(
      'builds',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<Map<String, dynamic>?> getBuildWithComponents(String buildId) async {
    final build = await getBuildById(buildId);
    if (build == null) return null;

    final components = await _dbHelper.rawQuery('''
      SELECT c.*, bc.category, bc.added_at
      FROM build_components bc
      JOIN components c ON bc.component_id = c.id
      WHERE bc.build_id = ?
      ORDER BY bc.category
    ''', [buildId]);

    build['components'] = components;
    return build;
  }

  Future<String> insertBuild(Map<String, dynamic> build) async {
    await _dbHelper.insert('builds', build);
    return build['id'];
  }

  Future<void> updateBuild(String id, Map<String, dynamic> data) async {
    data['updated_at'] = DateTime.now().toIso8601String();
    await _dbHelper.update('builds', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> softDeleteBuild(String id) async {
    await updateBuild(id, {'is_deleted': 1});
  }

  Future<void> hardDeleteBuild(String id) async {
    await _dbHelper.transaction((txn) async {
      await txn.delete('build_components', where: 'build_id = ?', whereArgs: [id]);
      await txn.delete('builds', where: 'id = ?', whereArgs: [id]);
    });
  }

  // ========== Build Component Operations ==========
  
  Future<void> addComponentToBuild({
    required String buildId,
    required String componentId,
    required String category,
  }) async {
    final buildComponent = {
      'id': '${buildId}_${componentId}',
      'build_id': buildId,
      'component_id': componentId,
      'category': category,
      'added_at': DateTime.now().toIso8601String(),
    };
    await _dbHelper.insert('build_components', buildComponent);
  }

  Future<void> removeComponentFromBuild({
    required String buildId,
    required String category,
  }) async {
    await _dbHelper.delete(
      'build_components',
      where: 'build_id = ? AND category = ?',
      whereArgs: [buildId, category],
    );
  }

  Future<void> replaceComponentInBuild({
    required String buildId,
    required String componentId,
    required String category,
  }) async {
    await _dbHelper.transaction((txn) async {
      await txn.delete(
        'build_components',
        where: 'build_id = ? AND category = ?',
        whereArgs: [buildId, category],
      );
      await txn.insert('build_components', {
        'id': '${buildId}_${componentId}',
        'build_id': buildId,
        'component_id': componentId,
        'category': category,
        'added_at': DateTime.now().toIso8601String(),
      });
    });
  }

  Future<List<Map<String, dynamic>>> getBuildComponents(String buildId) async {
    return await _dbHelper.rawQuery('''
      SELECT c.*, bc.category, bc.added_at
      FROM build_components bc
      JOIN components c ON bc.component_id = c.id
      WHERE bc.build_id = ?
      ORDER BY bc.category
    ''', [buildId]);
  }

  // ========== Price Operations ==========
  
  Future<List<Map<String, dynamic>>> getPricesByComponent(String componentId) async {
    return await _dbHelper.query(
      'prices',
      where: 'component_id = ? AND is_available = 1',
      whereArgs: [componentId],
      orderBy: 'price ASC',
    );
  }

  Future<Map<String, dynamic>?> getLowestPrice(String componentId) async {
    final results = await _dbHelper.query(
      'prices',
      where: 'component_id = ? AND is_available = 1',
      whereArgs: [componentId],
      orderBy: 'price ASC',
      limit: 1,
    );
    return results.isNotEmpty ? results.first : null;
  }

  Future<void> insertPrice(Map<String, dynamic> price) async {
    await _dbHelper.insert('prices', price);
  }

  Future<void> insertPricesBatch(List<Map<String, dynamic>> prices) async {
    await _dbHelper.batch((batch) {
      for (final price in prices) {
        batch.insert('prices', price, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
  }

  Future<void> markPricesUnavailable(String componentId, String retailer) async {
    await _dbHelper.update(
      'prices',
      {'is_available': 0},
      where: 'component_id = ? AND retailer_name = ?',
      whereArgs: [componentId, retailer],
    );
  }

  Future<void> deleteOldPrices(Duration age) async {
    final cutoffDate = DateTime.now().subtract(age).toIso8601String();
    await _dbHelper.delete(
      'prices',
      where: 'scraped_at < ?',
      whereArgs: [cutoffDate],
    );
  }

  // ========== Sync Queue Operations ==========
  
  Future<void> addToSyncQueue({
    required String userId,
    required String operation,
    required String tableName,
    required String recordId,
    String? data,
  }) async {
    final queueItem = {
      'id': '${DateTime.now().millisecondsSinceEpoch}_${recordId}',
      'user_id': userId,
      'operation': operation,
      'table_name': tableName,
      'record_id': recordId,
      'data': data,
      'status': 'pending',
      'retry_count': 0,
      'created_at': DateTime.now().toIso8601String(),
    };
    await _dbHelper.insert('sync_queue', queueItem);
  }

  Future<List<Map<String, dynamic>>> getPendingSyncItems(String userId, {int limit = 50}) async {
    return await _dbHelper.query(
      'sync_queue',
      where: 'user_id = ? AND status = ?',
      whereArgs: [userId, 'pending'],
      orderBy: 'created_at ASC',
      limit: limit,
    );
  }

  Future<void> markSyncItemComplete(String id) async {
    await _dbHelper.update(
      'sync_queue',
      {
        'status': 'completed',
        'synced_at': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> markSyncItemFailed(String id) async {
    await _dbHelper.rawUpdate('''
      UPDATE sync_queue
      SET status = 'failed', retry_count = retry_count + 1
      WHERE id = ?
    ''', [id]);
  }

  Future<void> clearCompletedSyncItems(String userId) async {
    await _dbHelper.delete(
      'sync_queue',
      where: 'user_id = ? AND status = ?',
      whereArgs: [userId, 'completed'],
    );
  }

  // Clear all user data
  Future<void> clearAllData() async {
    await _dbHelper.clearAllData();
  }

  // ========== Analytics & Statistics ==========
  
  Future<Map<String, dynamic>> getDatabaseStats() async {
    final stats = <String, dynamic>{};
    
    final userCount = await _dbHelper.rawQuery('SELECT COUNT(*) as count FROM users');
    stats['users'] = userCount.first['count'];
    
    final componentCount = await _dbHelper.rawQuery('SELECT COUNT(*) as count FROM components');
    stats['components'] = componentCount.first['count'];
    
    final buildCount = await _dbHelper.rawQuery('SELECT COUNT(*) as count FROM builds WHERE is_deleted = 0');
    stats['builds'] = buildCount.first['count'];
    
    final priceCount = await _dbHelper.rawQuery('SELECT COUNT(*) as count FROM prices WHERE is_available = 1');
    stats['prices'] = priceCount.first['count'];
    
    final pendingSyncCount = await _dbHelper.rawQuery('SELECT COUNT(*) as count FROM sync_queue WHERE status = ?', ['pending']);
    stats['pending_sync'] = pendingSyncCount.first['count'];
    
    return stats;
  }

  Future<List<Map<String, dynamic>>> getPopularComponents(String category, {int limit = 10}) async {
    return await _dbHelper.rawQuery('''
      SELECT c.*, COUNT(bc.component_id) as usage_count
      FROM components c
      LEFT JOIN build_components bc ON c.id = bc.component_id
      WHERE c.category = ?
      GROUP BY c.id
      ORDER BY usage_count DESC
      LIMIT ?
    ''', [category, limit]);
  }
}
