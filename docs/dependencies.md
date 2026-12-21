# Dependency Guide

EPVL does not require every package below. Add a dependency only when the corresponding source is copied into the destination app. Package versions are intentionally omitted so each app can select versions compatible with its Flutter SDK and platform targets.

## Flutter SDK and Material

| Dependency | Needed for |
| --- | --- |
| Flutter SDK | Widgets, services, assets, and platform integration used throughout the source. |
| `material_ui` | Material widgets, themes, icons, and `MaterialApp` used by `app`, `core/ui`, `core/theme`, and feature files. |

## App setup and presentation

| Dependency | Source that uses it |
| --- | --- |
| `easy_localization` | `main.dart`, `app/app.dart`, and translated example page titles. Keep it only if using this localization setup. Check its compatibility with the target Flutter SDK. |
| `shared_preferences` | `main.dart`, `core/system/pref.dart`, `core/system/lang.dart`, and the optional `AppConfig` initializer. |
| `flutter_screenutil` | `app/app.dart`, theme text sizing, styles, and the sample app bar. Remove it or replace the sizing calls if the app uses another responsive layout approach. |
| `flutter_bloc` | Sample feature Cubits and Page bindings under `features/`. It is an example state tool, not an EPVL requirement. |
| `fluttertoast` | `core/ui/toast.dart`. Optional; replace with another feedback mechanism if desired. |

## Optional core integrations

| Dependency | Source that uses it |
| --- | --- |
| `permission_handler` | `core/permission/permission_handler_adapter.dart`. Platform permission declarations may also be required. |
| `flutter_local_notifications` | `core/notification/flutter_notification_adapter.dart`. Platform notification setup is required in a runnable app. |
| `timezone` | Time-zone initialization and scheduling in `core/notification/flutter_notification_adapter.dart`. |
| `just_audio` | `core/audio/just_audio_adapter.dart`. |
| `connectivity_plus` | Connection-type checks in `core/system/network_checker.dart`. |
| `sqflite` | SQLite operations in `database/sqlite/`. |
| `path` | Path handling in the SQLite service and file helper. |
| `path_provider` | App document and temporary directories used by the database service and file helper. |
| `intl` | Date/time helpers in `core/utils/dates.dart` and formatting helpers. |

## Project-only tooling

Icon and native splash generators are build-time tools for a runnable Flutter project. They are not needed to copy EPVL source. A future runnable demo should configure its own icon, splash assets, platform manifests, and generator packages.

## Not part of the EPVL dependency set

The local development manifest contains additional application-specific packages that are not imported by the EPVL source. They are not part of this dependency guide. Do not copy the local dependency list as-is.

