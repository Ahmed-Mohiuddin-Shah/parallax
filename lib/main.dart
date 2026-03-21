import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/routes/router.dart';
import 'package:parallax/configs/utils/logger.dart';
// import 'package:acevision_app/db/isar_provider.dart';
// import 'package:acevision_app/logic/dashboard/cubit/dashboard_cubit.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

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
    // return MultiBlocProvider(
    //   providers: [
        // BlocProvider(create: (_) => SplashCubit()),
        // BlocProvider(create: (_) => VideoPlayerCubit()),
        // BlocProvider(create: (_) => UploadCubit()),
        // BlocProvider(create: (_) => DashboardCubit(TaskRepository())),
        // BlocProvider(create: (_) => SpeedAnalyticsCubit(TaskRepository())),
      // ],
      // child: MaterialApp.router(
      return MaterialApp.router(
        routerConfig: router,
        debugShowCheckedModeBanner: false,
        theme: ParallaxTokens.themeLight(),
      // ),
    );
  }
}