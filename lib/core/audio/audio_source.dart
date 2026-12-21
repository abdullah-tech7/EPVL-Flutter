sealed class AudioSource {
  const AudioSource();
}

final class AssetAudioSource extends AudioSource {
  final String path;

  const AssetAudioSource(this.path);
}

final class FileAudioSource extends AudioSource {
  final String path;

  const FileAudioSource(this.path);
}

final class UrlAudioSource extends AudioSource {
  final String url;

  const UrlAudioSource(this.url);
}

final class BytesAudioSource extends AudioSource {
  final List<int> bytes;
  final String contentType;

  const BytesAudioSource(this.bytes, {this.contentType = 'audio/mpeg'});
}
