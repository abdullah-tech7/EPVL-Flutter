import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class FileHelper {
  /// Writes bytes to [path], creating its parent folders if needed.
  static Future<File> write(Uint8List data, String path) async {
    final file = File(path);
    await file.parent.create(recursive: true);
    return file.writeAsBytes(data, flush: true);
  }

  /// Copies a bundled asset to a uniquely named temporary folder.
  static Future<File> fromAsset(String assetPath) async {
    final data = await rootBundle.load(assetPath);
    final temporaryDirectory = await getTemporaryDirectory();
    final targetDirectory = await temporaryDirectory.createTemp('app_asset_');
    final file = File(p.join(targetDirectory.path, p.basename(assetPath)));
    final bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    return file.writeAsBytes(bytes, flush: true);
  }
}
