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

/// Main GetIt container for all app dependencies
class AppGetIt {
  static final GetIt _instance = GetIt.instance;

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

    // 5. Cubits
    _instance.registerFactory<AuthCubit>(
      () => AuthCubit(
        loginUseCase: _instance.get<LoginUseCase>(),
        registerUseCase: _instance.get<RegisterUseCase>(),
        logoutUseCase: _instance.get<LogoutUseCase>(),
        checkLoggedInUseCase: _instance.get<CheckLoggedInUseCase>(),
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

  static AuthRepository get authRepository => _instance.get<AuthRepository>();
  static Dio get dio => _instance.get<Dio>();
  static NavigationService get navigationService =>
      _instance.get<NavigationService>();
}
