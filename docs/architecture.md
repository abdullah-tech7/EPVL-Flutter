# EPVL Architecture

EPVL is a feature-oriented Flutter architecture built around four responsibilities:

- **Entry** — the public entry point for a feature.
- **Page** — composes the screen and connects its dependencies.
- **View** — renders the interface.
- **Logic** — owns feature state and behavior.

The goal is to keep features understandable and navigable without making the architecture depend on one state-management package.

## Application flow

```text
main.dart
  └── App
       └── initial Entry
            └── Page
                 ├── Logic
                 └── View
```

Navigation enters a feature through its Entry and is performed by the application router. The current sample starts at `SplashEntry`, then replaces the splash route with `ExampleEpvlEntry`.

## Feature responsibilities

### Entry

An Entry implements the shared `AppEntry` contract and returns the feature's first Page. It may receive and pass navigation arguments. Keep layout, state transitions, and business rules out of Entry.

### Page

Page is the feature's composition root. It may create or provide Logic, listen to state, compose View, and own page-level Material structure such as `Scaffold`. Keep domain decisions in Logic.

### View

View renders data and exposes callbacks for user actions. It should not navigate or own feature state. Reuse shared presentation elements from `core/ui` where they fit.

### Logic

Logic owns feature state and behavior. It must not depend on widgets, `BuildContext`, or navigation. A feature can use Cubit, another state tool, or plain Dart; EPVL itself does not prescribe one.

The `example_epvl` and `splash` features use Cubit as examples. The architecture does not require `flutter_bloc` for every project.

## Dependency direction

```text
Entry ──> Page ──> View
             └──> Logic
Page / Logic ──> core contracts and services
```

Dependencies should point toward the composition boundary and shared contracts. Core service interfaces should not import feature code. Platform or package-specific adapters implement core interfaces at the application boundary.

## Shared services and adapters

`core` contains reusable utilities and optional service contracts. It is not one mandatory framework bundle. Keep a service only when the target application needs it, and provide its package-specific adapter during app setup. For example, `PermissionService` depends on `PermissionAdapter`; `PermissionHandlerAdapter` connects that contract to the `permission_handler` package.

`app/app_config.dart` is an optional service initializer in this sample. It currently wires preferences, language, SQLite, permissions, and notifications. `main.dart` does not call `AppConfig.init()`; projects should initialize only the services they keep.

## Data and assets

`database/sqlite` is a small SQLite example using a generic `BookModel`. Replace its schema and sample database with the destination app's data, or remove the SQLite integration and use another storage solution.

`assets` provides example paths and replaceable starter files. `AppAssets` names the paths; the destination Flutter app must declare copied assets in its own asset manifest.

## Sample limitations

- `features/example_epvl` and `features/splash` show the four-file feature convention.
- `features/example_epvl_relatime_list` is an older, smaller Cubit demonstration and does not follow the same Entry/Page/View/Logic file split. Use it to understand state updates, not as the canonical feature layout.
- The code under `app` and `core` includes optional integrations and sample branding. Review [Project Structure](project-structure.md) and [Dependencies](dependencies.md) before copying it.

