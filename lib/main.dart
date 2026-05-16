import 'package:parallax/configs/globals.dart';
import 'package:parallax/features/vectr/application/vectr_cubits.dart';
import 'package:parallax/features/vectr/data/vectr_api_client.dart';
import 'package:parallax/features/vectr/data/vectr_repositories.dart';
import 'package:parallax/routes/router.dart';
import 'package:parallax/configs/utils/logger.dart';
// import 'package:acevision_app/db/isar_provider.dart';
// import 'package:acevision_app/logic/dashboard/cubit/dashboard_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

final _vectrApiClient = VectrApiClient();

void main() async {
  AppLogger.info('App initialization started', tag: 'Main');
  try {
    WidgetsFlutterBinding.ensureInitialized();
    AppLogger.info('WidgetsFlutterBinding initialized', tag: 'Main');

    AppLogger.info('Loading environment variables', tag: 'Main');
    await dotenv.load(fileName: '.env');
    AppLogger.info('Environment variables loaded', tag: 'Main');

    // AppLogger.info('Initializing Isar database', tag: 'Main');
    // await initIsar();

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
        RepositoryProvider<VectrApiClient>.value(value: _vectrApiClient),
        RepositoryProvider<AuthRepository>(
          create: (context) => AuthRepository(context.read<VectrApiClient>()),
        ),
        RepositoryProvider<CarsRepository>(
          create: (context) => CarsRepository(context.read<VectrApiClient>()),
        ),
        RepositoryProvider<ExpensesRepository>(
          create: (context) =>
              ExpensesRepository(context.read<VectrApiClient>()),
        ),
        RepositoryProvider<AnalyticsRepository>(
          create: (context) =>
              AnalyticsRepository(context.read<VectrApiClient>()),
        ),
      ],
      child: BlocProvider(
        create: (context) =>
            AuthCubit(context.read<AuthRepository>())..restoreSession(),
        child: MaterialApp.router(
          routerConfig: router,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
