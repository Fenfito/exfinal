import 'package:petshop/features/favorites/domain/favorite_repository.dart';
import 'package:petshop/features/favorites/infrastructure/favorite_dao.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao dao;

  const FavoriteRepositoryImpl({required this.dao});

  @override
  Future<List<String>> getFavorites() {
    return dao.getFavorites();
  }

  @override
  Future<void> addFavorite(String id) async {
    await dao.addFavorite(id);
  }

  @override
  Future<void> removeFavorite(String id) async {
    await dao.removeFavorite(id);
  }
}
