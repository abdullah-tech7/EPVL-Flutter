import 'package:flutter_bloc/flutter_bloc.dart';

abstract class SplashState {}

class SplashInitial extends SplashState {}

class SplashReady extends SplashState {}

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  Future<void> start() async {
    await Future<void>.delayed(const Duration(seconds: 3));
    emit(SplashReady());
  }
}
