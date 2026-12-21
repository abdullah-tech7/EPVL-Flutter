# Contributing to EPVL

Contributions should keep the architecture clear, reusable, and independent of any one application's domain.

## Feature convention

Use this baseline structure for a feature with state and a visible page:

```text
lib/features/feature_name/
  entry.dart
  page.dart
  view.dart
  logic.dart
```

Each file has one primary responsibility. Add supporting files or subfolders when a feature needs models, widgets, or smaller components. A stateless feature may omit `logic.dart`; do not add empty files just to satisfy the diagram.

## Layer rules

### Entry

- Implements or uses the shared `AppEntry` contract.
- Selects the initial Page and passes feature arguments.
- Does not contain layout, state management, or business rules.
- Does not call `Navigator` directly; use the app routing API.

### Page

- Composes the page, View, and Logic.
- Owns page-level widget structure and state bindings.
- Delegates business decisions to Logic.

### View

- Renders the state and accepts callbacks.
- Does not navigate, access repositories directly, or own feature state.
- Uses shared UI helpers when they suit the destination app.

### Logic

- Owns state transitions and feature behavior.
- Does not import UI widgets or use `BuildContext` or navigation.
- Should depend on abstractions for external services when practical.

## Core and application services

- Keep generic contracts in `core`; place vendor-specific code in adapters.
- Do not move application-domain models or rules into `core` just because several features use them.
- Keep optional integrations optional. A project that does not use audio should not need the audio adapter or its package.
- Do not add a package unless a retained source file needs it. Record package requirements and native setup in `docs/dependencies.md`.
- Initialize only the services the destination app uses. `AppConfig.init()` is a sample coordinator, not a required EPVL lifecycle hook.

## Assets and branding

- Use `AppAssets` for the sample asset paths where it is retained.
- Replace the starter app icon, logo, splash image, and font with assets the destination app is licensed to use.
- Keep asset paths and the destination app's Flutter asset manifest in sync.

## Documentation

When a public folder, contract, or convention changes, update the matching page in `docs/`. Keep the README concise and link to detailed documentation rather than duplicating it.

## Review checklist

- Does each file have a clear architectural responsibility?
- Does navigation start through an Entry and use the app router?
- Is feature logic independent of widgets and navigation?
- Is the dependency generic, or does it belong in an adapter or app-specific layer?
- Are new packages, platform setup, or asset requirements documented?
- Does the change leave unrelated application-specific code out of the reusable structure?

