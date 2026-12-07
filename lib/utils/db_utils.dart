import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;
import 'package:sqflite/sql.dart';

class DbUtils {
  static Future<sql.Database> database() async {
    final dbPath = await sql.getDatabasesPath();
    return sql.openDatabase(
      path.join(dbPath, 'places.db'),
      onCreate: (sql.Database db, int version) async {
        //  // Criação do zero: já inclui as colunas de localização
        await db.execute(
          'CREATE TABLE places ('
          'id TEXT PRIMARY KEY, '
          'title TEXT, '
          'image TEXT, '
          'lat REAL, '
          'lng REAL, '
          'address TEXT)',
        );
      },
      // Para quem já tem a tabela antiga no aparelho:
      // roda quando a versão sobe de 1 para 2
      onUpgrade: (sql.Database db, int oldVersion, int newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE places ADD COLUMN lat REAL');
          await db.execute('ALTER TABLE places ADD COLUMN lng REAL');
          await db.execute('ALTER TABLE places ADD COLUMN address TEXT');
        }
      },
      // Subiu de 1 para 2 por causa das colunas novas
      version: 2,
    );
  }

  static Future<void> insert(String table, Map<String, Object> data) async {
    final db = await DbUtils.database();
    await db.insert(table, data, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<Map<String, dynamic>>> getData(String table) async {
    final db = await DbUtils.database();
    return await db.query(table);
  }
}
