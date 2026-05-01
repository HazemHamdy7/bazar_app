import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/dio_client.dart';
import '../routing/navigation_service.dart';
import '../../feature/auth/data/datasources/auth_local_data_source.dart';
import '../../feature/auth/data/datasources/auth_remote_data_source.dart';
import '../../feature/auth/data/repositories/auth_repository_impl.dart';
import '../../feature/auth/domain/repositories/auth_repository.dart';
import '../../feature/auth/domain/usecases/auth_usecases.dart';
import '../../feature/auth/presentation/cubit/auth_cubit.dart';
import '../../feature/home/data/datasources/home_remote_data_source.dart';
import '../../feature/home/data/repositories/home_repository_impl.dart';
import '../../feature/home/domain/repositories/home_repository.dart';
import '../../feature/home/domain/usecases/get_home_data_use_case.dart';
import '../../feature/home/presentation/cubit/home_cubit.dart';
import '../../feature/profile/data/datasources/profile_remote_data_source.dart';
import '../../feature/profile/data/repositories/profile_repository_impl.dart';
import '../../feature/profile/domain/repositories/profile_repository.dart';
import '../../feature/profile/domain/usecases/profile_usecases.dart';
import '../../feature/profile/presentation/cubit/profile_cubit.dart';

/// Main GetIt container for all app dependencies
class AppGetIt {
  static final GetIt _instance = GetIt.instance;

  static void _ensureProfileRegistered() {
    if (!_instance.isRegistered<ProfileRemoteDataSource>()) {
      _instance.registerFactory<ProfileRemoteDataSource>(
        () => ProfileRemoteDataSourceImpl(dio: _instance.get<Dio>()),
      );
    }
    if (!_instance.isRegistered<ProfileRepository>()) {
      _instance.registerFactory<ProfileRepository>(
        () => ProfileRepositoryImpl(
          remoteDataSource: _instance.get<ProfileRemoteDataSource>(),
        ),
      );
    }
    if (!_instance.isRegistered<GetUsersUseCase>()) {
      _instance.registerFactory<GetUsersUseCase>(
        () => GetUsersUseCase(_instance.get<ProfileRepository>()),
      );
    }
    if (!_instance.isRegistered<GetUserByIdUseCase>()) {
      _instance.registerFactory<GetUserByIdUseCase>(
        () => GetUserByIdUseCase(_instance.get<ProfileRepository>()),
      );
    }
    if (!_instance.isRegistered<ProfileCubit>()) {
      _instance.registerFactory<ProfileCubit>(
        () => ProfileCubit(
          getUserByIdUseCase: _instance.get<GetUserByIdUseCase>(),
          getUsersUseCase: _instance.get<GetUsersUseCase>(),
        ),
      );
    }
  }

  /// Initialize all dependencies
  static Future<void> init() async {
    // 1. External dependencies
    final sharedPreferences = await SharedPreferences.getInstance();
    final dioClient = DioClient();
    final navigationService = NavigationService();

    _instance
      ..registerSingleton<SharedPreferences>(sharedPreferences)
      ..registerSingleton<Dio>(dioClient.dio)
      ..registerSingleton<DioClient>(dioClient)
      ..registerSingleton<NavigationService>(navigationService);

    // 2. Data Sources
    _instance.registerFactory<AuthLocalDataSource>(
      () => AuthLocalDataSource(prefs: _instance.get<SharedPreferences>()),
    );
    _instance.registerFactory<AuthRemoteDataSource>(
      () => AuthRemoteDataSource(dio: _instance.get<Dio>()),
    );

    // 3. Repository
    _instance.registerFactory<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: _instance.get<AuthRemoteDataSource>(),
        localDataSource: _instance.get<AuthLocalDataSource>(),
      ),
    );

    // 4. Use Cases
    _instance.registerFactory<LoginUseCase>(
      () => LoginUseCase(_instance.get<AuthRepository>()),
    );
    _instance.registerFactory<RegisterUseCase>(
      () => RegisterUseCase(_instance.get<AuthRepository>()),
    );
    _instance.registerFactory<LogoutUseCase>(
      () => LogoutUseCase(_instance.get<AuthRepository>()),
    );
    _instance.registerFactory<CheckLoggedInUseCase>(
      () => CheckLoggedInUseCase(_instance.get<AuthRepository>()),
    );
    _instance.registerFactory<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(dio: _instance.get<Dio>()),
    );
    _instance.registerFactory<HomeRepository>(
      () => HomeRepositoryImpl(
        remoteDataSource: _instance.get<HomeRemoteDataSource>(),
      ),
    );
    _instance.registerFactory<GetHomeDataUseCase>(
      () => GetHomeDataUseCase(_instance.get<HomeRepository>()),
    );
    _instance.registerFactory<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(dio: _instance.get<Dio>()),
    );
    _instance.registerFactory<ProfileRepository>(
      () => ProfileRepositoryImpl(
        remoteDataSource: _instance.get<ProfileRemoteDataSource>(),
      ),
    );
    _instance.registerFactory<GetUsersUseCase>(
      () => GetUsersUseCase(_instance.get<ProfileRepository>()),
    );
    _instance.registerFactory<GetUserByIdUseCase>(
      () => GetUserByIdUseCase(_instance.get<ProfileRepository>()),
    );

    // 5. Cubits
    _instance.registerFactory<AuthCubit>(
      () => AuthCubit(
        loginUseCase: _instance.get<LoginUseCase>(),
        registerUseCase: _instance.get<RegisterUseCase>(),
        logoutUseCase: _instance.get<LogoutUseCase>(),
        checkLoggedInUseCase: _instance.get<CheckLoggedInUseCase>(),
      ),
    );
    _instance.registerFactory<HomeCubit>(
      () => HomeCubit(getHomeDataUseCase: _instance.get<GetHomeDataUseCase>()),
    );
    _instance.registerFactory<ProfileCubit>(
      () => ProfileCubit(
        getUserByIdUseCase: _instance.get<GetUserByIdUseCase>(),
        getUsersUseCase: _instance.get<GetUsersUseCase>(),
      ),
    );
  }

  // Getters
  static AuthCubit get authCubit => _instance.get<AuthCubit>();
  static LoginUseCase get loginUseCase => _instance.get<LoginUseCase>();
  static RegisterUseCase get registerUseCase =>
      _instance.get<RegisterUseCase>();
  static LogoutUseCase get logoutUseCase => _instance.get<LogoutUseCase>();
  static CheckLoggedInUseCase get checkLoggedInUseCase =>
      _instance.get<CheckLoggedInUseCase>();
  static HomeCubit get homeCubit => _instance.get<HomeCubit>();
  static ProfileCubit get profileCubit {
    _ensureProfileRegistered();
    return _instance.get<ProfileCubit>();
  }
  static GetHomeDataUseCase get getHomeDataUseCase =>
      _instance.get<GetHomeDataUseCase>();
  static GetUserByIdUseCase get getUserByIdUseCase {
    _ensureProfileRegistered();
    return _instance.get<GetUserByIdUseCase>();
  }

  static GetUsersUseCase get getUsersUseCase {
    _ensureProfileRegistered();
    return _instance.get<GetUsersUseCase>();
  }

  static AuthRepository get authRepository => _instance.get<AuthRepository>();
  static HomeRepository get homeRepository => _instance.get<HomeRepository>();
  static ProfileRepository get profileRepository {
    _ensureProfileRegistered();
    return _instance.get<ProfileRepository>();
  }
  static Dio get dio => _instance.get<Dio>();
  static NavigationService get navigationService =>
      _instance.get<NavigationService>();
}
