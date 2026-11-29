// Deprecated demo kept to show the "before" way of consuming a `VelocityBloc`.
//
// It uses a plain `BlocBuilder<VelocityBloc<T>, VelocityState<T>>` and reads
// `state.data` by hand. The recommended way is `VelocityBlocBuilder` - see
// `show_hide_data.dart` in the same folder.
//
// ignore_for_file: deprecated_member_use_from_same_package

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:velocity_bloc/velocity_bloc.dart';

import 'show_hide_data_imports.dart';

/// Legacy show/hide screen using the direct `VelocityBloc` API.
@Deprecated(
  'Direct BlocBuilder<VelocityBloc<T>, VelocityState<T>> usage will be '
  'removed in a future version. Use VelocityBlocBuilder instead.',
)
class ShowHideDataLegacy extends StatefulWidget {
  const ShowHideDataLegacy({super.key, required this.title});

  final String title;

  @override
  State<ShowHideDataLegacy> createState() => _ShowHideDataLegacyState();
}

class _ShowHideDataLegacyState extends State<ShowHideDataLegacy> {
  /// Creating an Instance of controller or view_model
  ShowHideDataViewModel showHideDataViewModel = ShowHideDataViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: BlocBuilder<VelocityBloc<bool>, VelocityState<bool>>(
        bloc: showHideDataViewModel.isHidden,
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                !state.data ? const Text("123456") : const Text("******"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 50,
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {
                      showHideDataViewModel.isHidden
                          .onUpdateData(!state.data);
                    },
                    child: !state.data
                        ? const Text("Hide Data")
                        : const Text("Show Data"),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Opens the deprecated [ShowHideDataLegacy] demo screen.
Widget showHideDataLegacyScreen({required String title}) =>
    ShowHideDataLegacy(title: title);
