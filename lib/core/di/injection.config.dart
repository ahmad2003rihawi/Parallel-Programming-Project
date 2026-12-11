// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/auth/data/datasources/auth_remote_datasource.dart'
    as _i161;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/auth/domain/usecases/register_usecase.dart' as _i941;
import '../../features/auth/presentation/bloc/auth_cubit.dart' as _i52;
import '../../features/home/data/datasources/home_remote_datasource.dart'
    as _i278;
import '../../features/home/data/repositories/home_repository_impl.dart'
    as _i76;
import '../../features/home/domain/repositories/home_repository.dart' as _i0;
import '../../features/home/domain/usecases/get_home_data_usecase.dart'
    as _i1033;
import '../../features/home/presentation/bloc/home_cubit.dart' as _i816;
import '../../features/my_bookings/data/datasources/bookings_remote_datasource.dart'
    as _i246;
import '../../features/my_bookings/data/repositories/bookings_repository_impl.dart'
    as _i567;
import '../../features/my_bookings/domain/repositories/bookings_repository.dart'
    as _i1013;
import '../../features/my_bookings/domain/usecases/cancel_booking_usecase.dart'
    as _i735;
import '../../features/my_bookings/domain/usecases/create_booking_usecase.dart'
    as _i839;
import '../../features/my_bookings/domain/usecases/delete_booking_usecase.dart'
    as _i154;
import '../../features/my_bookings/domain/usecases/get_bookings_usecase.dart'
    as _i10;
import '../../features/my_bookings/presentation/bloc/bookings_cubit.dart'
    as _i657;
import '../../features/my_favorites/data/datasources/favorites_remote_datasource.dart'
    as _i803;
import '../../features/my_favorites/data/repositories/favorites_repository_impl.dart'
    as _i1071;
import '../../features/my_favorites/domain/repositories/favorites_repository.dart'
    as _i912;
import '../../features/my_favorites/domain/usecases/get_favorites_usecase.dart'
    as _i993;
import '../../features/my_favorites/domain/usecases/toggle_favorite_usecase.dart'
    as _i26;
import '../../features/my_favorites/presentation/bloc/favorites_cubit.dart'
    as _i500;
import '../routing/app_router.dart' as _i282;
import 'network_module.dart' as _i568;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final networkModule = _$NetworkModule();
  await gh.factoryAsync<_i460.SharedPreferences>(
    () => networkModule.prefs,
    preResolve: true,
  );
  gh.singleton<_i282.AppRouter>(() => _i282.AppRouter());
  gh.lazySingleton<_i361.Dio>(() => networkModule.dio);
  gh.lazySingleton<_i912.FavoritesRepository>(
    () => _i1071.FavoritesRepositoryImpl(gh<_i803.FavoritesRemoteDataSource>()),
  );
  gh.lazySingleton<_i161.AuthRemoteDataSource>(
    () => _i161.AuthRemoteDataSourceImpl(gh<_i361.Dio>()),
  );
  gh.lazySingleton<_i278.HomeRemoteDataSource>(
    () => _i278.HomeRemoteDataSourceImpl(gh<_i361.Dio>()),
  );
  gh.lazySingleton<_i787.AuthRepository>(
    () => _i153.AuthRepositoryImpl(
      remoteDataSource: gh<_i161.AuthRemoteDataSource>(),
      prefs: gh<_i460.SharedPreferences>(),
    ),
  );
  gh.lazySingleton<_i246.BookingsRemoteDataSource>(
    () => _i246.BookingsRemoteDataSourceImpl(gh<_i361.Dio>()),
  );
  gh.lazySingleton<_i0.HomeRepository>(
    () => _i76.HomeRepositoryImpl(gh<_i278.HomeRemoteDataSource>()),
  );
  gh.lazySingleton<_i993.GetFavoritesUseCase>(
    () => _i993.GetFavoritesUseCase(gh<_i912.FavoritesRepository>()),
  );
  gh.lazySingleton<_i26.ToggleFavoriteUseCase>(
    () => _i26.ToggleFavoriteUseCase(gh<_i912.FavoritesRepository>()),
  );
  gh.factory<_i500.FavoritesCubit>(
    () => _i500.FavoritesCubit(
      getFavoritesUseCase: gh<_i993.GetFavoritesUseCase>(),
      toggleFavoriteUseCase: gh<_i26.ToggleFavoriteUseCase>(),
    ),
  );
  gh.lazySingleton<_i188.LoginUseCase>(
    () => _i188.LoginUseCase(gh<_i787.AuthRepository>()),
  );
  gh.lazySingleton<_i941.RegisterUseCase>(
    () => _i941.RegisterUseCase(gh<_i787.AuthRepository>()),
  );
  gh.lazySingleton<_i1013.BookingsRepository>(
    () => _i567.BookingsRepositoryImpl(gh<_i246.BookingsRemoteDataSource>()),
  );
  gh.lazySingleton<_i1033.GetHomeDataUseCase>(
    () => _i1033.GetHomeDataUseCase(gh<_i0.HomeRepository>()),
  );
  gh.lazySingleton<_i735.CancelBookingUseCase>(
    () => _i735.CancelBookingUseCase(gh<_i1013.BookingsRepository>()),
  );
  gh.lazySingleton<_i839.CreateBookingUseCase>(
    () => _i839.CreateBookingUseCase(gh<_i1013.BookingsRepository>()),
  );
  gh.lazySingleton<_i154.DeleteBookingUseCase>(
    () => _i154.DeleteBookingUseCase(gh<_i1013.BookingsRepository>()),
  );
  gh.lazySingleton<_i10.GetBookingsUseCase>(
    () => _i10.GetBookingsUseCase(gh<_i1013.BookingsRepository>()),
  );
  gh.factory<_i816.HomeCubit>(
    () => _i816.HomeCubit(gh<_i1033.GetHomeDataUseCase>()),
  );
  gh.factory<_i52.AuthCubit>(
    () => _i52.AuthCubit(
      loginUseCase: gh<_i188.LoginUseCase>(),
      registerUseCase: gh<_i941.RegisterUseCase>(),
      authRepository: gh<_i787.AuthRepository>(),
    ),
  );
  gh.factory<_i657.BookingsCubit>(
    () => _i657.BookingsCubit(
      gh<_i10.GetBookingsUseCase>(),
      gh<_i735.CancelBookingUseCase>(),
      gh<_i839.CreateBookingUseCase>(),
      gh<_i154.DeleteBookingUseCase>(),
    ),
  );
  return getIt;
}

class _$NetworkModule extends _i568.NetworkModule {}
