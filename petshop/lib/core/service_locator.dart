import 'package:get_it/get_it.dart';
import 'package:petshop/core/app_database.dart';
import 'package:petshop/core/session_store.dart';
import 'package:petshop/features/auth/application/login_use_case.dart';
import 'package:petshop/features/auth/domain/auth_repository.dart';
import 'package:petshop/features/auth/infrastructure/auth_repository_impl.dart';
import 'package:petshop/features/auth/infrastructure/remote/auth_api.dart';
import 'package:petshop/features/auth/presentation/login_view_model.dart';
import 'package:petshop/features/cart/presentation/cart_view_model.dart';
import 'package:petshop/features/favorites/application/get_favorites_use_case.dart';
import 'package:petshop/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:petshop/features/favorites/domain/favorite_repository.dart';
import 'package:petshop/features/favorites/infrastructure/favorite_dao.dart';
import 'package:petshop/features/favorites/infrastructure/favorite_repository_impl.dart';
import 'package:petshop/features/products/application/get_products_use_case.dart';
import 'package:petshop/features/products/domain/product_repository.dart';
import 'package:petshop/features/products/infrastructure/product_repository_impl.dart';
import 'package:petshop/features/products/infrastructure/remote/product_api.dart';
import 'package:petshop/features/products/presentation/products_view_model.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<SessionStore>(() => SessionStore());
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // Auth
  getIt.registerLazySingleton<AuthApi>(() => AuthApi());
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      api: getIt<AuthApi>(),
      session: getIt<SessionStore>(),
    ),
  );
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(repository: getIt<AuthRepository>()),
  );
  getIt.registerFactory<LoginViewModel>(
    () => LoginViewModel(login: getIt<LoginUseCase>()),
  );

  // Favorites
  getIt.registerLazySingleton<FavoriteDao>(
    () => FavoriteDao(appDatabase: getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(dao: getIt<FavoriteDao>()),
  );
  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<ToggleFavoriteUseCase>(
    () => ToggleFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );

  // Products
  getIt.registerLazySingleton<ProductApi>(
    () => ProductApi(session: getIt<SessionStore>()),
  );
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(api: getIt<ProductApi>()),
  );
  getIt.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(repository: getIt<ProductRepository>()),
  );

  // Shared view models (created after login, when MainPage first reads them)
  getIt.registerLazySingleton<ProductsViewModel>(
    () => ProductsViewModel(
      getProducts: getIt<GetProductsUseCase>(),
      getFavorites: getIt<GetFavoritesUseCase>(),
      toggleFavorite: getIt<ToggleFavoriteUseCase>(),
    ),
  );
  getIt.registerLazySingleton<CartViewModel>(() => CartViewModel());
}
