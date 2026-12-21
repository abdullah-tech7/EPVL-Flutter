# EPVL-Flutter

EPVL is a feature-oriented architecture for organizing Flutter applications. It gives each feature a clear structure and separates presentation, composition, and behavior so the codebase stays easier to understand and change as the application grows.

## What does EPVL mean?

EPVL describes four responsibilities within a feature:

| Part | Responsibility |
| --- | --- |
| **Entry** | The feature's entry point. It selects the initial Page and can pass feature arguments. |
| **Page** | Composes the screen and connects its View with its Logic. It can provide state and build page-level structure. |
| **View** | Presents the interface and reports user actions through callbacks. It does not own feature behavior or navigation. |
| **Logic** | Owns feature behavior and state, and responds to events independently of widgets and navigation. |

```text
Feature Entry
     │
     ▼
   Page ──────> Logic
     │             │
     ▼             └── state/data ──┐
    View <───────────────────────────┘
```

## Why use EPVL?

EPVL helps developers keep feature code organized around responsibilities instead of placing navigation, UI, and behavior together in large screens.

- **Change a design without rewriting feature behavior.** The View is separate from Logic. You can restyle or replace the View while keeping the feature's state and behavior, as long as their data and callback contract stays the same.
- **Keep responsibilities clear.** Page composes the screen, View presents it, and Logic handles state and behavior.
- **Make features easier to follow.** Each feature has an Entry that gives the app a consistent way to open it.
- **Keep state management flexible.** The examples use Bloc/Cubit, but EPVL does not require them. Logic can use Cubit, Provider, Riverpod, or another suitable approach without making the View depend on that choice.
- **Support change as the app grows.** Features can be worked on independently while shared utilities and service contracts live in `core`.

## Project structure

```text
lib/
├── main.dart                 # Application bootstrap
├── app/                      # Root app, routing, assets, and optional setup
├── core/                     # Shared utilities and optional service contracts/adapters
├── database/                 # Optional SQLite example
└── features/
    ├── splash/               # Splash feature in EPVL structure
    ├── example_epvl/         # Basic four-part feature example
    └── example_epvl_relatime_list/ # Compact Cubit/list demonstration

assets/                       # Replaceable sample images, fonts, translations, and database
docs/                         # Architecture, structure, dependencies, and contribution guides
```

`splash` and `example_epvl` demonstrate the Entry, Page, View, and Logic convention. The realtime list folder is a smaller state-management example and is not the canonical feature layout. `core` contains optional integrations; copy only the parts and dependencies your app needs.

## Flutter requirement

The reusable source targets **Flutter 3.50 or later** and uses the standalone `material_ui` package for Material widgets. Add the dependencies needed by the source you copy to your own Flutter application's dependency manifest. See [Dependencies](docs/dependencies.md).

## Copying EPVL into an app

This repository focuses on the reusable `lib/` and `assets/` structure and its documentation. It is not intended to run directly as a complete Flutter project. Copy the relevant folders into your Flutter application, replace the sample branding and data, and configure the selected packages and platform requirements there.

If you want a **complete Flutter project that is ready to run**, download the runnable demo from the repository's [Releases](https://github.com/abdullah-tech7/EPVL-Flutter/releases) page when a release is available. The source repository and runnable release serve different purposes: the repository provides the reusable structure, while the release provides the complete demo project.

## Documentation

- [Architecture](docs/architecture.md) — responsibilities, dependency direction, and service adapters.
- [Project structure](docs/project-structure.md) — current folders and files and what each one does.
- [Dependencies](docs/dependencies.md) — optional packages used by the included source.
- [Contributing](docs/contributing.md) — conventions for features, services, assets, and documentation.

