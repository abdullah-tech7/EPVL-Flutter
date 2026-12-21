import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart' as sql;

import '../../app/app_assets.dart';

class SqliteDatabaseService {
  /// Increase this when adding a numbered SQL migration under
  /// `assets/database/migrations/`.
  static const int currentDbVersion = 1;

  sql.Database? _db;

  bool get isInitialized => _db != null;

  sql.Database get database {
    if (_db == null) {
      throw StateError(
        'SQLite database is not initialized. '
        'Call init() before accessing database.',
      );
    }
    return _db!;
  }

  Future<void> init() async {
    if (_db != null) return;

    final dbPath = await _prepareDatabaseFile();
    _db = await sql.openDatabase(dbPath);

    await _ensureMetaTable();
    await _runMigrationsIfNeeded();
  }

  // ---------------------------------------------------------------------------
  // Database file handling
  // ---------------------------------------------------------------------------

  Future<String> _prepareDatabaseFile() async {
    final Directory dir = await getApplicationDocumentsDirectory();
    final String dbPath = join(dir.path, 'appdb.db');

    if (!await File(dbPath).exists()) {
      final data = await rootBundle.load(AppAssets.appDatabase);
      final bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      await File(dbPath).writeAsBytes(bytes, flush: true);
    }

    return dbPath;
  }

  Future<void> close() async {
    final db = _db;
    if (db == null) return;
    await db.close();
    _db = null;
  }

  // ---------------------------------------------------------------------------
  // Meta & versioning
  // ---------------------------------------------------------------------------

  Future<void> _ensureMetaTable() async {
    await _db!.execute('''
      CREATE TABLE IF NOT EXISTS meta (
        key TEXT PRIMARY KEY,
        value TEXT
      );
    ''');

    final result = await _db!.query(
      'meta',
      where: 'key = ?',
      whereArgs: ['db_version'],
      limit: 1,
    );

    if (result.isEmpty) {
      throw StateError(
        'Baseline database is missing db_version in meta table.',
      );
    }
  }

  Future<int> _getDbVersion() async {
    final result = await _db!.query(
      'meta',
      where: 'key = ?',
      whereArgs: ['db_version'],
      limit: 1,
    );

    if (result.isEmpty) {
      throw StateError('db_version not found in meta table.');
    }

    return int.parse(result.first['value'] as String);
  }

  // ---------------------------------------------------------------------------
  // Migration engine
  // ---------------------------------------------------------------------------

  Future<void> _runMigrationsIfNeeded() async {
    final int dbVersion = await _getDbVersion();

    if (dbVersion > currentDbVersion) {
      throw StateError(
        'Database version ($dbVersion) is newer than '
        'supported version ($currentDbVersion).',
      );
    }

    if (dbVersion == currentDbVersion) {
      return;
    }

    await _db!.transaction((txn) async {
      for (int v = dbVersion + 1; v <= currentDbVersion; v++) {
        await _runMigration(txn, v);
      }

      await txn.update(
        'meta',
        {'value': currentDbVersion.toString()},
        where: 'key = ?',
        whereArgs: ['db_version'],
      );
    });
  }

  Future<void> _runMigration(sql.DatabaseExecutor txn, int version) async {
    final String path = AppAssets.migration(version);

    late final String sqlScript;
    try {
      sqlScript = await rootBundle.loadString(path);
    } catch (_) {
      throw StateError('Migration file not found: $path');
    }

    final statements = _splitSqlStatements(sqlScript);

    for (final stmt in statements) {
      if (stmt.trim().isEmpty) continue;
      await txn.execute(stmt);
    }
  }

  // ---------------------------------------------------------------------------
  // Utils
  // ---------------------------------------------------------------------------

  List<String> _splitSqlStatements(String script) {
    return script
        .split(';')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }
}
