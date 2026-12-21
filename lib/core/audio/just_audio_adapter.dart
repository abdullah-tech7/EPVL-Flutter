import 'dart:async';

import 'package:just_audio/just_audio.dart' as ja;

import 'audio_adapter.dart';
import 'audio_request.dart';
import 'audio_result.dart';
import 'audio_session.dart';
import 'audio_source.dart';
import 'audio_state.dart';

/// `just_audio` implementation of the app-independent audio adapter.
final class JustAudioAdapter implements AudioAdapter {
  final Map<String, _JustAudioSession> _sessions = {};
  int _nextSessionId = 0;
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    _initialized = true;
  }

  @override
  Future<AudioSession> open(AudioRequest request) async {
    if (!_initialized) {
      throw StateError(
        'Initialize the audio adapter before opening a session.',
      );
    }
    if (request.volume < 0 || request.volume > 1) {
      throw ArgumentError.value(
        request.volume,
        'volume',
        'Must be from 0 to 1.',
      );
    }
    if (request.speed <= 0) {
      throw ArgumentError.value(
        request.speed,
        'speed',
        'Must be greater than 0.',
      );
    }

    final player = ja.AudioPlayer();
    try {
      await player.setVolume(request.volume);
      await player.setSpeed(request.speed);
      await player.setLoopMode(
        request.looping ? ja.LoopMode.one : ja.LoopMode.off,
      );
      await player.setAudioSource(
        _toJustAudioSource(request.source),
        initialPosition: request.startPosition,
      );

      final id = '${DateTime.now().microsecondsSinceEpoch}-${_nextSessionId++}';
      final session = _JustAudioSession(
        id: id,
        request: request,
        player: player,
      );
      _sessions[id] = session;

      if (request.autoPlay) {
        // `just_audio` completes this future when playback ends.
        unawaited(player.play().catchError((Object _) {}));
      }

      return session;
    } catch (_) {
      await player.dispose();
      rethrow;
    }
  }

  @override
  Future<void> close(String id) async {
    final session = _sessions.remove(id);
    if (session == null) return;
    await session.dispose();
  }

  @override
  Future<void> closeAll() async {
    final sessions = _sessions.values.toList(growable: false);
    _sessions.clear();
    for (final session in sessions) {
      await session.dispose();
    }
  }

  @override
  Future<void> dispose() async {
    await closeAll();
    _initialized = false;
  }

  ja.AudioSource _toJustAudioSource(AudioSource source) {
    return switch (source) {
      AssetAudioSource(:final path) => ja.AudioSource.asset(path),
      FileAudioSource(:final path) => ja.AudioSource.file(path),
      UrlAudioSource(:final url) => ja.AudioSource.uri(Uri.parse(url)),
      BytesAudioSource(:final bytes, :final contentType) =>
        _BytesStreamAudioSource(bytes, contentType),
    };
  }
}

final class _BytesStreamAudioSource extends ja.StreamAudioSource {
  final List<int> _bytes;
  final String _contentType;

  _BytesStreamAudioSource(this._bytes, this._contentType);

  @override
  Future<ja.StreamAudioResponse> request([int? start, int? end]) async {
    final from = start ?? 0;
    final to = end ?? _bytes.length;
    if (from < 0 || to < from || to > _bytes.length) {
      throw RangeError('Invalid audio byte range: $from..$to');
    }

    return ja.StreamAudioResponse(
      sourceLength: _bytes.length,
      contentLength: to - from,
      offset: from,
      stream: Stream.value(_bytes.sublist(from, to)),
      contentType: _contentType,
    );
  }
}

final class _JustAudioSession implements AudioSession {
  @override
  final String id;

  @override
  final AudioRequest request;

  final ja.AudioPlayer _player;
  bool _hasStarted;
  bool _wasStopped = false;

  _JustAudioSession({
    required this.id,
    required this.request,
    required ja.AudioPlayer player,
  }) : _player = player,
       _hasStarted = request.autoPlay;

  @override
  Stream<AudioState> get state => Stream.multi((controller) {
    final playerStateSubscription = _player.playerStateStream.listen(
      (state) => controller.add(_mapState(state)),
      onError: controller.addError,
    );
    final errorSubscription = _player.errorStream.listen(
      (_) => controller.add(AudioState.error),
      onError: controller.addError,
    );

    controller.onCancel = () async {
      await playerStateSubscription.cancel();
      await errorSubscription.cancel();
    };
  });

  @override
  Stream<Duration> get position => _player.positionStream;

  @override
  Stream<Duration?> get duration => _player.durationStream;

  @override
  Future<AudioResult> play() {
    _hasStarted = true;
    _wasStopped = false;
    return _run(_player.play);
  }

  @override
  Future<AudioResult> pause() => _run(_player.pause);

  @override
  Future<AudioResult> stop() async {
    final result = await _run(_player.stop);
    if (result.success) _wasStopped = true;
    return result;
  }

  @override
  Future<AudioResult> seek(Duration position) async {
    try {
      await _player.seek(position);
      return const AudioResult.success();
    } catch (error) {
      return AudioResult.failure(message: error.toString());
    }
  }

  Future<AudioResult> _run(Future<void> Function() action) async {
    try {
      await action();
      return const AudioResult.success();
    } catch (error) {
      return AudioResult.failure(message: error.toString());
    }
  }

  AudioState _mapState(ja.PlayerState state) {
    switch (state.processingState) {
      case ja.ProcessingState.idle:
        return _wasStopped ? AudioState.stopped : AudioState.idle;
      case ja.ProcessingState.loading:
      case ja.ProcessingState.buffering:
        return AudioState.loading;
      case ja.ProcessingState.ready:
        if (state.playing) return AudioState.playing;
        return _hasStarted ? AudioState.paused : AudioState.ready;
      case ja.ProcessingState.completed:
        return AudioState.completed;
    }
  }

  Future<void> dispose() => _player.dispose();
}
