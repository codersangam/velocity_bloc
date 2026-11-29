// Deprecated demo kept to show the "before" way of consuming a `VelocityBloc`.
//
// It uses a plain `BlocBuilder<VelocityBloc<T>, VelocityState<T>>` and reads
// `state.data` by hand. The recommended way is `VelocityBlocBuilder` - see
// `increment_decrement.dart` in the same folder.
//
// ignore_for_file: deprecated_member_use_from_same_package

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:velocity_bloc/velocity_bloc.dart';

import 'increment_decrement_view_model.dart';

/// Legacy counter screen using the direct `VelocityBloc` API.
@Deprecated(
  'Direct BlocBuilder<VelocityBloc<T>, VelocityState<T>> usage will be '
  'removed in a future version. Use VelocityBlocBuilder instead.',
)
class IncrementDecrementLegacy extends StatefulWidget {
  const IncrementDecrementLegacy({super.key, required this.title});

  final String title;

  @override
  State<IncrementDecrementLegacy> createState() =>
      _IncrementDecrementLegacyState();
}

class _IncrementDecrementLegacyState extends State<IncrementDecrementLegacy> {
  /// Creating an Instance of controller or view_model
  IncrementDecrementViewModel incrementDecrementViewModel =
      IncrementDecrementViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: BlocBuilder<VelocityBloc<int>, VelocityState<int>>(
        bloc: incrementDecrementViewModel.counterBloc,
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ///state.data holds the current state.
                Text(
                  state.data.toString(),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      ///Triggering the increment function after tapping on button
                      onPressed: () =>
                          incrementDecrementViewModel.increment(state.data),
                      label: const Text("Increment"),
                      icon: const Icon(Icons.add),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton.icon(
                      ///Triggering the decrement function after tapping on button
                      onPressed: () =>
                          incrementDecrementViewModel.decrement(state.data),
                      label: const Text("Decrement"),
                      icon: const Icon(Icons.remove),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Opens the deprecated [IncrementDecrementLegacy] demo screen.
Widget incrementDecrementLegacyScreen({required String title}) =>
    IncrementDecrementLegacy(title: title);
