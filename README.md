# Velocity Bloc
[![codersangam - velocity_bloc](https://img.shields.io/static/v1?label=codersangam&message=velocity_bloc&color=purple&logo=github)](https://github.com/codersangam/velocity_bloc "Go to GitHub repo")
[![stars - velocity_bloc](https://img.shields.io/github/stars/codersangam/velocity_bloc?style=social)](https://github.com/codersangam/velocity_bloc)
[![forks - velocity_bloc](https://img.shields.io/github/forks/codersangam/velocity_bloc?style=social)](https://github.com/codersangam/velocity_bloc)
[![GitHub release](https://img.shields.io/github/release/codersangam/velocity_bloc?include_prereleases=&sort=semver&color=purple)](https://github.com/codersangam/velocity_bloc/releases/)
[![License](https://img.shields.io/badge/License-MIT-purple)](#license)
[![issues - velocity_bloc](https://img.shields.io/github/issues/codersangam/velocity_bloc)](https://github.com/codersangam/velocity_bloc/issues)

## Getting started

In the `pubspec.yaml` of your flutter project, add the following dependency:

```yaml
dependencies:
  ...
  velocity_bloc: <latest_version>
```

In your library add the following import:

```dart
import 'package:velocity_bloc/velocity_bloc.dart';
```

## Summary

### VelocityBloc

`.onUpdateData(dynamic data)` - updates the bloc with new data on states. 

`.onFailedResponse(String error)` - holds the failed responses/exceptions as String. 

`.onLoading()` - emits the initial/loading state while keeping the last known data. 

`.onReset([dynamic data])` - returns the bloc to its initial state (optionally seeding it with new data). 

`.run(Future<T> Function() task)` - runs an async task and automatically emits loading → update/failed. 

### States

`VelocityInitialState` - Initial state of the bloc. 

`VelocityUpdateState` - Loaded/Updated state of the bloc.

`VelocityFailedState` - Failed/Error state of the bloc.

Every state also exposes the convenience getters `isLoading`, `hasData` and `hasError`.

### Widgets

`VelocityBlocBuilder<T>` - removes the repetitive `if (state is VelocityInitialState)` / `VelocityUpdateState` / `VelocityFailedState` casts from your widgets.

`VelocityBlocConsumer<T>` - the same as the builder plus a `listener` for side effects (snackbars, navigation, ...).

`VelocityBlocProvider<T>` - injects a bloc into the widget tree so descendants can read it.

Both the builder and the consumer accept an optional `buildWhen` (and the consumer also `listenWhen`) callback for fine-grained rebuild/notification control.

<br>

## Usage

```dart
// 1. Create a bloc.
final productsBloc = VelocityBloc<ProductsModel?>(null);

// 2. `run()` handles the loading -> update/failed flow for you.
await productsBloc.run(() => api.getProducts());

// 3. Consume it without any manual state casts.
VelocityBlocBuilder<ProductsModel?>(
  bloc: productsBloc,
  loading: (context) => const Center(child: CircularProgressIndicator()),
  error: (context, error) => Center(child: Text(error)),
  builder: (context, products) => ProductsGrid(products: products),
);

// Or inject it once and read it anywhere below it.
VelocityBlocProvider<ProductsModel?>(
  create: (context) => productsBloc,
  child: const ProductsView(),
);
```

### Migrating from the direct usage

The older pattern still works, but it is kept only for backward compatibility
and is deprecated (it will be removed in a future version). Casting the state
by hand is no longer needed:

```dart
// Deprecated - manual state casts.
BlocBuilder<VelocityBloc<ProductsModel?>, VelocityState<ProductsModel?>>(
  bloc: productsBloc,
  builder: (context, state) {
    if (state is VelocityInitialState) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is VelocityUpdateState) {
      return ProductsGrid(products: state.data!);
    } else if (state is VelocityFailedState) {
      return Center(child: Text(state.error));
    }
    return const SizedBox();
  },
);
```

Use `VelocityBlocBuilder` instead:

```dart
VelocityBlocBuilder<ProductsModel?>(
  bloc: productsBloc,
  loading: (context) => const Center(child: CircularProgressIndicator()),
  error: (context, error) => Center(child: Text(error)),
  builder: (context, products) => ProductsGrid(products: products!),
);
```

The example app keeps both patterns side by side: the `(legacy)` entries in the
home list open the deprecated, direct-usage screens.

<br>


For help getting started with Flutter, view the online [documentation](https://velocitybloc.dev/docs/install).

<br>

## License

Released under [MIT](/LICENSE) by [@codersangam](https://github.com/codersangam).

## Contribution

1. Fork it (https://github.com/codersangam/velocity_bloc/fork)
2. Create your feature branch (git checkout -b feature/fooBar)
3. Commit your changes (git commit -am 'Add some fooBar')
4. Push to the branch (git push origin feature/fooBar)
5. Create a new Pull Request

