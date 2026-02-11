// ignore: depend_on_referenced_packages
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../models/habit_model.dart';
import '../constants/app_strings.dart';

// This constant is used for creating a database and also used for CRUD operations.

class DataBaseHandler {
  /// Open database if does not exist than create table.
  Future<Database> openTable() async {
    final database = openDatabase(
      join(await getDatabasesPath(), 'habit_database.db'),
      // When the database is first created, create a table to store Task.
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE ${AppStrings.tableName}(${AppStrings.columnId} INTEGER PRIMARY KEY, ${AppStrings.habitName} TEXT  , ${AppStrings.habitDisceription} TEXT, ${AppStrings.habitStatus} TEXT)',
        );
      },
      version: 1,
    );
    return database;
  }

  // Define a function that inserts Task into the database
  Future<void> insert(HabitEntry task) async {
    final db = await openTable();
    await db.insert(AppStrings.tableName, task.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// Get all Tasks
  Future<List<Map<String, Object?>>> getList() async {
    try {
      final db = await openTable();
      final rows = await db.query(AppStrings.tableName);
      return rows;
    } catch (e) {
      return [];
    }
  }

  /// Remove the HabitEntry from the database.
  Future<void> delete(int id) async {
    final db = await openTable();
    await db.delete(AppStrings.tableName, where: '${AppStrings.columnId} = ?', whereArgs: [id]);
  }

  /// Update the given HabitEntry.
  Future<void> update(HabitEntry task) async {
    final db = await openTable();
    await db.update(AppStrings.tableName, task.toMap(), where: '${AppStrings.columnId} = ?', whereArgs: [task.id]);
  }
}
