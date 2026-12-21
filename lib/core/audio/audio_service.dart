import 'audio_adapter.dart';
import 'audio_request.dart';
import 'audio_session.dart';

final class AudioService {
  final AudioAdapter _adapter;

  AudioService(this._adapter);

  Future<void> initialize() {
    return _adapter.initialize();
  }

  Future<AudioSession> open(AudioRequest request) {
    return _adapter.open(request);
  }

  Future<void> close(String id) {
    return _adapter.close(id);
  }

  Future<void> closeAll() {
    return _adapter.closeAll();
  }

  Future<void> dispose() {
    return _adapter.dispose();
  }
}
