import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/app_router.dart';
import '../example_epvl/entry.dart';
import 'view.dart';
import 'logic.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashCubit()..start(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state is SplashReady) {
            unawaited(
              AppRoute.go(ExampleEpvlEntry(), type: NavigationType.replace),
            );
          }
        },
        child: const Scaffold(body: SafeArea(child: SplashView())),
      ),
    );
  }
}
