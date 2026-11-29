import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/velocity_cubit/velocity_cubit.dart';

/// Injects a `VelocityBloc` into the widget tree so that descendants can read
/// it with `VelocityBlocProvider.of<T>(context)` or by simply omitting the
/// `bloc` argument on `VelocityBlocBuilder` / `VelocityBlocConsumer`.
///
/// ```dart
/// VelocityBlocProvider<ProductsModel?>(
///   create: (context) => ProductsViewModel(context.read<Repository>()).productsBloc,
///   child: const ProductsView(),
/// )
/// ```
class VelocityBlocProvider<T> extends StatelessWidget {
  const VelocityBlocProvider({
    super.key,
    required this.create,
    this.child,
    this.lazy = true,
  });

  /// Creates the `VelocityBloc`. Called once, the first time it is accessed
  /// (unless [lazy] is `false`).
  final VelocityBloc<T> Function(BuildContext context) create;

  /// The widget below this widget in the tree.
  final Widget? child;

  /// Whether the bloc should be created lazily on first access.
  ///
  /// Defaults to `true`, matching [BlocProvider].
  final bool lazy;

  /// Looks up the closest `VelocityBloc` of type [T] in the widget tree.
  ///
  /// Set [listen] to `true` to rebuild the calling widget on state changes.
  static VelocityBloc<T> of<T>(BuildContext context, {bool listen = false}) {
    return BlocProvider.of<VelocityBloc<T>>(context, listen: listen);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<VelocityBloc<T>>(
      create: create,
      lazy: lazy,
      child: child,
    );
  }
}
