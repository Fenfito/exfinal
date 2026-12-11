import 'package:petshop/features/favorites/domain/favorite_repository.dart';

class ToggleFavoriteUseCase {
  final FavoriteRepository repository;
  const ToggleFavoriteUseCase({required this.repository});

  Future<void> execute(String id) async {
    final List<String> favoriteIds = await repository.getFavorites();
    favoriteIds.contains(id)
        ? await repository.removeFavorite(id)
        : await repository.addFavorite(id);
  }
}
