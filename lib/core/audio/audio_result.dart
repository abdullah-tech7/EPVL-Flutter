final class AudioResult {
  final bool success;

  final String? message;

  const AudioResult({required this.success, this.message});

  const AudioResult.success({this.message}) : success = true;

  const AudioResult.failure({this.message}) : success = false;
}
