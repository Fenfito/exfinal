import 'package:petshop/core/app_database.dart';
import 'package:sqflite/sqflite.dart';

class FavoriteDao {
  final AppDatabase appDatabase;

  const FavoriteDao({required this.appDatabase});

  Future<List<String>> getFavorites() async {
    final Database database = await appDatabase.database;
    List maps = await database.query('favorites');
    return maps.map((map) => map['id'] as String).toList();
  }

  Future<void> addFavorite(String id) async {
    final Database database = await appDatabase.database;
    await database.insert(
      'favorites',
      {'id': id},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> removeFavorite(String id) async {
    final Database database = await appDatabase.database;
    await database.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }
}
