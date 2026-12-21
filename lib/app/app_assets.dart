/// Helpers for building paths to Flutter assets declared by the app.
///
/// Add files and folders under the app's `assets/` directory, then declare
/// them in `pubspec.yaml`. This class only builds paths; it does not bundle
/// or validate asset files.
abstract final class AppAssets {
  AppAssets._();

  static const String root = 'assets';
  static const String _images = '$root/images';
  static const String _appImages = '$_images/app';
  static const String images = '$_images/ui';
  static const String icons = '$_images/icons';
  static const String audio = '$root/audio';
  static const String files = '$root/files';
  static const String fonts = '$root/fonts';
  static const String databaseDirectory = '$root/database';
  static const String databaseMigrations = '$databaseDirectory/migrations';
  static const String translations = '$root/translations';

  /// Default app branding. Replace these files with your app's own artwork.
  static const String appIcon = '$_appImages/app_icon.png';
  static const String logo = '$_appImages/logo.png';
  static const String splash = '$_appImages/splash.png';
  static const String appDatabase = '$databaseDirectory/appdb.db';

  static String image(String name) => '$images/$name';

  static String icon(String name) => '$icons/$name';

  static String audioFile(String name) => '$audio/$name';

  static String file(String name) => '$files/$name';

  static String font(String name) => '$fonts/$name';

  static String database(String name) => '$databaseDirectory/$name';

  static String migration(int version) => '$databaseMigrations/$version.sql';

  static String translation(String name) => '$translations/$name';
}
