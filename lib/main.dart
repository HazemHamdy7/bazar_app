import 'package:bazar_app/core/routing/routes.dart';
import 'package:bazar_app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/routing/app_router.dart';
import 'core/services/shared_preferences_helper.dart';
import 'core/di/app_get_it.dart' as di;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesHelper.init();
  await di.AppGetIt.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthCubit>(
      create: (_) => di.AppGetIt.authCubit..checkAuthStatus(),
      child: MaterialApp(
        title: 'Bazar App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: Routes.splash,
        onGenerateRoute: AppRouter.generateRoute,
        navigatorKey: di.AppGetIt.navigationService.navigatorKey,
      ),
    );
  }
}
