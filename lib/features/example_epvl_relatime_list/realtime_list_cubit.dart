import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

abstract class RealtimeListState {}

class RealtimeInitial extends RealtimeListState {}

class RealtimeLoaded extends RealtimeListState {
  final List<int> items;
  RealtimeLoaded(this.items);
}

class RealtimeListCubit extends Cubit<RealtimeListState> {
  RealtimeListCubit() : super(RealtimeInitial());

  Timer? _timer;
  int _counter = 0;
  final List<int> _items = [];

  void start() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _counter++;
      _items.add(_counter);
      emit(RealtimeLoaded(List.unmodifiable(_items)));
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
