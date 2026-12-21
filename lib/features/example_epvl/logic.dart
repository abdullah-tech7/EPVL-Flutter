import 'package:flutter_bloc/flutter_bloc.dart';

/// ===== State =====
abstract class XaState {}

class Initial extends XaState {}

class Ready extends XaState {}

/// ===== Cubit =====
class XaCubit extends Cubit<XaState> {
  XaCubit() : super(Initial());
  Future<void> start() async {
    emit(Ready());
  }
}
