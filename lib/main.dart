import 'package:parallax/configs/globals.dart';
import 'package:parallax/core/api/parallax_api_client.dart';
import 'package:parallax/core/auth/auth_cubit.dart';
import 'package:parallax/core/auth/auth_repository.dart';
import 'package:parallax/core/glass/glass_client.dart';
import 'package:parallax/features/vectr/data/vectr_repositories.dart';
import 'package:parallax/presentation/app_bootstrap.dart';
import 'package:parallax/routes/router.dart';
import 'package:parallax/configs/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

final _parallaxApiClient = ParallaxApiClient();

void main() async {
  AppLogger.info('App initialization started', tag: 'Main');
  try {
    WidgetsFlutterBinding.ensureInitialized();
    AppLogger.info('WidgetsFlutterBinding initialized', tag: 'Main');

    AppLogger.info('Loading environment variables', tag: 'Main');
    await dotenv.load(fileName: '.env');
    AppLogger.info('Environment variables loaded', tag: 'Main');

    AppLogger.info('App initialization complete, starting app', tag: 'Main');
    runApp(const MainApp());
  } catch (e, stackTrace) {
    AppLogger.error(
      'Error during app initialization',
      tag: 'Main',
      error: e,
      stackTrace: stackTrace,
    );
    rethrow;
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppGlobals.initializeDynamicTextSizes(context);
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ParallaxApiClient>.value(value: _parallaxApiClient),
        RepositoryProvider<AuthRepository>(
          create: (context) =>
              AuthRepository(context.read<ParallaxApiClient>()),
        ),
        RepositoryProvider<GlassClient>(create: (_) => GlassClient()),
        RepositoryProvider<CarsRepository>(
          create: (context) => CarsRepository(
            context.read<ParallaxApiClient>(),
            context.read<AuthRepository>(),
          ),
        ),
        RepositoryProvider<ExpensesRepository>(
          create: (context) => ExpensesRepository(
            context.read<ParallaxApiClient>(),
            context.read<AuthRepository>(),
          ),
        ),
        RepositoryProvider<AnalyticsRepository>(
          create: (context) =>
              AnalyticsRepository(context.read<ParallaxApiClient>()),
        ),
      ],
      child: BlocProvider(
        create: (context) {
          final authRepository = context.read<AuthRepository>();
          final authCubit = AuthCubit(authRepository);
          authRepository.onSessionCleared = authCubit.onUnauthorized;
          _parallaxApiClient.onUnauthorized = () {
            authRepository.clearSession(notify: true);
          };
          return authCubit;
        },
        child: AppBootstrap(
          child: MaterialApp.router(
            routerConfig: router,
            debugShowCheckedModeBanner: false,
          ),
        ),
      ),
    );
  }
}
