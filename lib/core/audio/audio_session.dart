import 'dart:async';

import 'audio_request.dart';
import 'audio_result.dart';
import 'audio_state.dart';

abstract interface class AudioSession {
  /// Unique session identifier.
  String get id;

  /// Original request that opened this session.
  AudioRequest get request;

  /// Current playback state.
  Stream<AudioState> get state;

  /// Current playback position.
  Stream<Duration> get position;

  /// Total media duration.
  Stream<Duration?> get duration;

  Future<AudioResult> play();

  Future<AudioResult> pause();

  Future<AudioResult> stop();

  Future<AudioResult> seek(Duration position);
}
