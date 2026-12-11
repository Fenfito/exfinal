import 'package:petshop/features/favorites/domain/favorite_repository.dart';

class GetFavoritesUseCase {
  final FavoriteRepository repository;
  const GetFavoritesUseCase({required this.repository});

  Future<List<String>> execute() {
    return repository.getFavorites();
  }
}
