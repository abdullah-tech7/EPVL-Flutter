# Project Structure

This page describes the folders and files currently present in the EPVL reference tree. The names below are descriptive; optional integrations can be omitted when copying the architecture into another app.

## Repository documentation

| Path | Purpose |
| --- | --- |
| `README.md` | Short GitHub introduction and links to the detailed guides. |
| `docs/README.md` | Documentation index. |
| `docs/architecture.md` | EPVL responsibilities, dependency direction, and service-adapter approach. |
| `docs/project-structure.md` | This inventory of folders and files. |
| `docs/dependencies.md` | Optional package requirements by source integration. |
| `docs/contributing.md` | Feature and contribution conventions. |
| `.gitignore` | Excludes Flutter app scaffolding/build files and a domain-specific helper from the reusable source tree. |

Platform runner folders and Flutter project manifests may remain in the local reference checkout for development; `.gitignore` excludes them from the intended reusable-source repository.

## `lib/`

### Application bootstrap and composition

| Path | Purpose |
| --- | --- |
| `lib/main.dart` | Flutter entry point. Initializes EasyLocalization and preferences, selects the starting locale, and runs `App`. |
| `lib/app/app.dart` | Root app widget. Configures the Material app, theme, localization values, ScreenUtil, navigation key, and initial `SplashEntry`. |
| `lib/app/app_assets.dart` | Central constants and path helpers for the sample images, audio, files, fonts, database, migrations, and translations. It does not declare assets to Flutter. |
| `lib/app/app_config.dart` | Optional service setup example for preferences, language, SQLite, permissions, and notifications. It is not called from the current `main.dart`. |
| `lib/app/app_router.dart` | Defines `AppEntry`, `NavigationType`, and `AppRoute.go` for Entry-based navigation. |

### `lib/core/`

Reusable contracts, helpers, and optional integrations live here. Application-specific adapters can be replaced without changing the service-facing contract.

#### `core/audio/`

| File | Purpose |
| --- | --- |
| `audio_adapter.dart` | Audio implementation contract. |
| `audio_request.dart` | Playback options passed when opening a session. |
| `audio_result.dart` | Success/failure result returned by session actions. |
| `audio_service.dart` | App-facing facade for initialization, opening, closing, and disposing audio sessions. |
| `audio_session.dart` | Session contract for state, position, duration, and playback controls. |
| `audio_source.dart` | Source types for bundled assets, files, URLs, and bytes. |
| `audio_state.dart` | Shared playback state values. |
| `just_audio_adapter.dart` | `just_audio` implementation of the audio contract. |

#### `core/notification/`

| File | Purpose |
| --- | --- |
| `notification_adapter.dart` | Contract for a notification implementation. |
| `notification_payload.dart` | Optional app-defined category and data carried by a notification. |
| `notification_request.dart` | Notification ID, text, payload, sound preference, and optional schedule. |
| `notification_schedule.dart` | Scheduled delivery time value. |
| `notification_service.dart` | App-facing notification facade; checks permission before showing or scheduling. |
| `flutter_notification_adapter.dart` | `flutter_local_notifications` implementation. |

#### `core/permission/`

| File | Purpose |
| --- | --- |
| `permission_adapter.dart` | Contract for requesting and checking permissions and opening settings. |
| `permission_handler_adapter.dart` | Maps shared permission types to `permission_handler`. |
| `permission_result.dart` | Result value returned after a permission check or request. |
| `permission_service.dart` | App-facing permission operations, including `ensure`. |
| `permission_state.dart` | Shared permission status values. |
| `permission_type.dart` | Permission names supported by the sample adapter. |

#### `core/system/`

| File | Purpose |
| --- | --- |
| `file_helper.dart` | Writes bytes to disk and copies a bundled asset into a temporary directory. |
| `lang.dart` | Resolves, validates, and persists the selected language code. |
| `network_checker.dart` | Reports connection types and separately checks whether an endpoint responds. |
| `pref.dart` | Small typed wrapper around `shared_preferences`. |

#### `core/theme/`

| File | Purpose |
| --- | --- |
| `app_colors.dart` | Sample color palettes and derived UI colors; replace these with the target app's branding. |
| `app_theme.dart` | Builds light and dark Material themes and provides system UI overlay helpers. |
| `fonts.dart` | Central font-family name used by the sample theme. |

#### `core/ui/`

| File | Purpose |
| --- | --- |
| `app_bar.dart` | Sample branded app bar and edit/delete action helpers. |
| `haptics.dart` | Small wrapper for light haptic feedback. |
| `list_items.dart` | Reusable simple list tile. |
| `styles.dart` | Shared text style definitions used by the sample UI. |
| `toast.dart` | Toast helper using the current Material color scheme. |

#### `core/utils/`

| File | Purpose |
| --- | --- |
| `dates.dart` | Date and time formatting helpers backed by `intl`. |
| `formatters.dart` | Shared text/input formatting helpers. |
| `validators.dart` | Basic email, number, and integer validation helpers. |

### `lib/database/`

| Path | Purpose |
| --- | --- |
| `database/sqlite/database_service.dart` | Copies the bundled SQLite baseline into app documents, opens it, checks its version, and runs numbered SQL migrations. |
| `database/sqlite/models/book_model.dart` | Generic example model with map conversion. |
| `database/sqlite/queries/book_query.dart` | CRUD query example for a `books` table. |

Replace the example schema and database with the destination app's own data, or remove this optional SQLite layer.

### `lib/features/`

| Path | Purpose |
| --- | --- |
| `features/splash/entry.dart` | Splash feature Entry. |
| `features/splash/page.dart` | Composes the splash Logic and View and routes to the example feature when ready. |
| `features/splash/view.dart` | Renders the sample splash image and progress indicator. |
| `features/splash/logic.dart` | Cubit example that emits a ready state after a short delay. |
| `features/example_epvl/entry.dart` | Entry for the basic EPVL sample feature. |
| `features/example_epvl/page.dart` | Composes the sample feature's Cubit and View. |
| `features/example_epvl/view.dart` | Sample feature presentation. |
| `features/example_epvl/logic.dart` | Minimal Cubit/state example. |
| `features/example_epvl_relatime_list/realtime_list_page.dart` | Older compact list example; it currently defines `HomeEntry` and the page in this file. |
| `features/example_epvl_relatime_list/realtime_list_ui.dart` | Renders the list items. |
| `features/example_epvl_relatime_list/realtime_list_cubit.dart` | Emits a growing list on a timer and cancels the timer when closed. |

The `example_epvl_relatime_list` folder is a demonstration, not the canonical four-file feature template. The spelling `relatime` is retained because it is the current folder name.

## `assets/`

| Path | Purpose / current contents |
| --- | --- |
| `assets/audio/` | Placeholder for bundled audio (`.gitkeep` only). |
| `assets/database/` | Contains the sample `appdb.db` used by the SQLite example. |
| `assets/database/migrations/` | Placeholder for numbered SQL migration scripts (`.gitkeep` only). |
| `assets/databases/` | Empty plural-name placeholder; current code uses `assets/database/` instead. |
| `assets/files/` | Placeholder for app files (`.gitkeep` only). |
| `assets/fonts/` | Placeholder for fonts. |
| `assets/fonts/cairo/` | Cairo Regular and Bold font files used by the sample theme. Replace them with a font whose license fits the destination app. |
| `assets/icons/` | Placeholder for standalone icons (`.gitkeep` only). |
| `assets/images/` | Placeholder for general images (`.gitkeep` only). |
| `assets/images/app/app_icon.png` | Replaceable starter app icon. |
| `assets/images/app/logo.png` | Replaceable starter logo used by the sample app bar. |
| `assets/images/app/splash.png` | Replaceable splash image. |
| `assets/translations/` | Sample translation resources and `.gitkeep`. |
| `assets/translations/ar.json` | Arabic sample translations. |
| `assets/translations/en.json` | English sample translations. |

`.gitkeep` files preserve empty directories in Git. `AppAssets` provides code constants for paths, but every copied asset must also be declared in the destination app's Flutter asset manifest.

Two helper paths do not currently match the placeholder folders: `AppAssets.images()` builds paths under `assets/images/ui/`, which is not present yet; `AppAssets.icon()` builds paths under `assets/images/icons/`, while the current placeholder is `assets/icons/`. Align the chosen folder and helper before using either path.

