// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:clean_architecture_bloc_pattern/core/injection.dart' as _i480;
import 'package:clean_architecture_bloc_pattern/features/auth/data/datasources/data_source.dart'
    as _i187;
import 'package:clean_architecture_bloc_pattern/features/auth/data/repositories/repo_data_source.dart'
    as _i1002;
import 'package:clean_architecture_bloc_pattern/features/auth/domain/repositories/auth_repo.dart'
    as _i883;
import 'package:clean_architecture_bloc_pattern/features/auth/domain/usecases/auth_use_case.dart'
    as _i116;
import 'package:clean_architecture_bloc_pattern/features/favorites/data/datasorce/favorites_data_source.dart'
    as _i1037;
import 'package:clean_architecture_bloc_pattern/features/favorites/data/repo/fav_repo.dart'
    as _i259;
import 'package:clean_architecture_bloc_pattern/features/favorites/domain/repo/favorites_repo.dart'
    as _i848;
import 'package:clean_architecture_bloc_pattern/features/favorites/domain/usecase/favorite_usecase.dart'
    as _i308;
import 'package:clean_architecture_bloc_pattern/features/songs/data/datasources/songs_data_source.dart'
    as _i214;
import 'package:clean_architecture_bloc_pattern/features/songs/data/repositories/song_repo.dart'
    as _i393;
import 'package:clean_architecture_bloc_pattern/features/songs/domain/repositories/songs_repo.dart'
    as _i999;
import 'package:clean_architecture_bloc_pattern/features/songs/domain/usecase/song_use_case.dart'
    as _i71;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i454.SupabaseClient>(() => registerModule.supabaseClient);
    gh.lazySingleton<_i187.BaseDataSource>(
      () => _i187.DatabaseDataSource(supabase: gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i1037.FavoritesDataSource>(
      () => _i1037.DatabaseFavoritesDataSource(
        supabase: gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i214.SongsDataSource>(
      () => _i214.DatabaseSongsDataSource(supabase: gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i999.SongRepositoryDomain>(
      () => _i393.SongsRepository(dataSource: gh<_i214.SongsDataSource>()),
    );
    gh.factory<_i71.SongUseCase>(
      () => _i71.SongUseCase(songRepo: gh<_i999.SongRepositoryDomain>()),
    );
    gh.lazySingleton<_i848.FavoritesRepositoryDomain>(
      () => _i259.FavoritesRepository(
        dataSource: gh<_i1037.FavoritesDataSource>(),
      ),
    );
    gh.lazySingleton<_i883.AuthRepositoryDomain>(
      () => _i1002.RepoDateSource(dataSource: gh<_i187.BaseDataSource>()),
    );
    gh.factory<_i116.AuthUseCase>(
      () => _i116.AuthUseCase(authRepo: gh<_i883.AuthRepositoryDomain>()),
    );
    gh.factory<_i308.FavoritesUseCase>(
      () => _i308.FavoritesUseCase(repo: gh<_i848.FavoritesRepositoryDomain>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i480.RegisterModule {}
