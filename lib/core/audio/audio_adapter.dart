import 'audio_request.dart';
import 'audio_session.dart';

abstract interface class AudioAdapter {
  Future<void> initialize();

  Future<AudioSession> open(AudioRequest request);

  Future<void> close(String id);

  Future<void> closeAll();

  Future<void> dispose();
}
