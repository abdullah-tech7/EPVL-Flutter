import 'audio_source.dart';

final class AudioRequest {
  final AudioSource source;

  final double volume;

  final double speed;

  final bool looping;

  final Duration startPosition;

  final bool autoPlay;

  const AudioRequest({
    required this.source,
    this.volume = 1.0,
    this.speed = 1.0,
    this.looping = false,
    this.startPosition = Duration.zero,
    this.autoPlay = true,
  });
}
