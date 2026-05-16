import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/core/auth/auth_cubit.dart';

class AppBootstrap extends StatefulWidget {
  const AppBootstrap({super.key, required this.child});

  final Widget child;

  @override
  State<AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends State<AppBootstrap> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AuthCubit>().restoreSession();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state.status == AuthStatus.initial ||
            state.status == AuthStatus.restoring) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: _StartupSplash(),
          );
        }
        return widget.child;
      },
    );
  }
}

class _StartupSplash extends StatelessWidget {
  const _StartupSplash();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'parallax',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w200,
                fontFamily: ParallaxTokens.fontFamily,
                letterSpacing: -1,
              ),
            ),
            SizedBox(height: 24),
            CircularProgressIndicator(color: AppColors.accentPink),
          ],
        ),
      ),
    );
  }
}
