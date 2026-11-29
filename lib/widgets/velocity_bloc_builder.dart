import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/velocity_cubit/velocity_cubit.dart';

/// Builds a widget from the loaded [data] of a `VelocityBloc`.
typedef VelocityDataBuilder<T> = Widget Function(BuildContext context, T data);

/// Builds a widget from an error message emitted by a `VelocityBloc`.
typedef VelocityErrorBuilder = Widget Function(
  BuildContext context,
  String error,
);

/// A [BlocBuilder] specialised for `VelocityBloc`.
///
/// It removes the repetitive `if (state is VelocityInitialState)` /
/// `VelocityUpdateState` / `VelocityFailedState` casts from your widgets:
///
/// ```dart
/// VelocityBlocBuilder<ProductsModel?>(
///   bloc: viewModel.productsBloc,
///   loading: (context) => const Center(child: CircularProgressIndicator()),
///   error: (context, error) => Center(child: Text(error)),
///   builder: (context, products) => ProductsGrid(products: products),
/// )
/// ```
///
/// Mapping:
///  * `VelocityUpdateState`  -> [builder] with the loaded data.
///  * `VelocityFailedState`  -> [error] (or the centred error message).
///  * `VelocityInitialState` -> [loading] when provided, otherwise [builder]
///    with the initial data. This lets you reuse it as a drop-in replacement
///    for `BlocBuilder` on blocs whose initial state already holds real data
///    (for example a counter that starts at `0`).
///
/// If [bloc] is omitted the closest `VelocityBlocProvider` above is used.
class VelocityBlocBuilder<T> extends StatelessWidget {
  const VelocityBlocBuilder({
    super.key,
    this.bloc,
    required this.builder,
    this.loading,
    this.error,
    this.buildWhen,
  });

  /// The `VelocityBloc` to listen to.
  ///
  /// When `null` the closest `VelocityBlocProvider` above is used.
  final VelocityBloc<T>? bloc;

  /// Called with the loaded data while the bloc is in `VelocityUpdateState`.
  final VelocityDataBuilder<T> builder;

  /// Optional loading UI shown while the bloc is in `VelocityInitialState`.
  ///
  /// When omitted the initial state is rendered through [builder].
  final WidgetBuilder? loading;

  /// Optional error UI shown while the bloc is in `VelocityFailedState`.
  ///
  /// When omitted the error message is displayed centred.
  final VelocityErrorBuilder? error;

  /// Optional fine-grained rebuild control, forwarded to the underlying
  /// `BlocBuilder`.
  ///
  /// Receives the [previous] and [current] states and returns whether the
  /// widget should rebuild. Useful to skip rebuilds on states you do not care
  /// about.
  final bool Function(VelocityState<T> previous, VelocityState<T> current)?
      buildWhen;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VelocityBloc<T>, VelocityState<T>>(
      bloc: bloc,
      buildWhen: buildWhen,
      builder: (context, state) {
        if (state is VelocityUpdateState<T>) {
          return builder(context, state.data);
        }
        if (state is VelocityFailedState<T>) {
          return error?.call(context, state.error) ??
              Center(child: Text(state.error));
        }
        if (loading != null) {
          return loading!(context);
        }
        return builder(context, state.data);
      },
    );
  }
}

/// A [BlocConsumer] specialised for `VelocityBloc`.
///
/// Combines `VelocityBlocBuilder` with a [listener] that is notified on every
/// state change, for example to show a `SnackBar` when an API call fails.
///
/// ```dart
/// VelocityBlocConsumer<ProductsModel?>(
///   bloc: viewModel.productsBloc,
///   loading: (context) => const Center(child: CircularProgressIndicator()),
///   error: (context, error) => Center(child: Text(error)),
///   listener: (context, state) {
///     if (state.hasError) {
///       ScaffoldMessenger.of(context).showSnackBar(
///         SnackBar(content: Text(state.error)),
///       );
///     }
///   },
///   builder: (context, products) => ProductsGrid(products: products),
/// )
/// ```
class VelocityBlocConsumer<T> extends StatelessWidget {
  const VelocityBlocConsumer({
    super.key,
    this.bloc,
    required this.builder,
    this.listener,
    this.loading,
    this.error,
    this.buildWhen,
    this.listenWhen,
  });

  /// The `VelocityBloc` to listen to.
  ///
  /// When `null` the closest `VelocityBlocProvider` above is used.
  final VelocityBloc<T>? bloc;

  /// Called with the loaded data while the bloc is in `VelocityUpdateState`.
  final VelocityDataBuilder<T> builder;

  /// Called on every state change emitted by the bloc.
  final void Function(BuildContext context, VelocityState<T> state)? listener;

  /// Optional loading UI shown while the bloc is in `VelocityInitialState`.
  ///
  /// When omitted the initial state is rendered through [builder].
  final WidgetBuilder? loading;

  /// Optional error UI shown while the bloc is in `VelocityFailedState`.
  ///
  /// When omitted the error message is displayed centred.
  final VelocityErrorBuilder? error;

  /// Optional fine-grained rebuild control, forwarded to the underlying
  /// `BlocConsumer`.
  ///
  /// Receives the [previous] and [current] states and returns whether the
  /// widget should rebuild.
  final bool Function(VelocityState<T> previous, VelocityState<T> current)?
      buildWhen;

  /// Optional fine-grained notification control, forwarded to the underlying
  /// `BlocConsumer`.
  ///
  /// Receives the [previous] and [current] states and returns whether
  /// [listener] should be called.
  final bool Function(VelocityState<T> previous, VelocityState<T> current)?
      listenWhen;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VelocityBloc<T>, VelocityState<T>>(
      bloc: bloc,
      buildWhen: buildWhen,
      listenWhen: listenWhen,
      listener: (context, state) => listener?.call(context, state),
      builder: (context, state) {
        if (state is VelocityUpdateState<T>) {
          return builder(context, state.data);
        }
        if (state is VelocityFailedState<T>) {
          return error?.call(context, state.error) ??
              Center(child: Text(state.error));
        }
        if (loading != null) {
          return loading!(context);
        }
        return builder(context, state.data);
      },
    );
  }
}
