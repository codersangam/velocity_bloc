// Deprecated demo kept to show the "before" way of consuming a `VelocityBloc`.
//
// It uses a plain `BlocBuilder<VelocityBloc<T>, VelocityState<T>>` and reads
// `state.data` by hand. The recommended way is `VelocityBlocBuilder` - see
// `my_checkbox.dart` in the same folder.
//
// ignore_for_file: deprecated_member_use_from_same_package

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:velocity_bloc/velocity_bloc.dart';

import 'my_checkbox_imports.dart';

/// Legacy checkbox screen using the direct `VelocityBloc` API.
@Deprecated(
  'Direct BlocBuilder<VelocityBloc<T>, VelocityState<T>> usage will be '
  'removed in a future version. Use VelocityBlocBuilder instead.',
)
class MyCheckboxLegacy extends StatefulWidget {
  const MyCheckboxLegacy({super.key, required this.title});

  final String title;

  @override
  State<MyCheckboxLegacy> createState() => _MyCheckboxLegacyState();
}

class _MyCheckboxLegacyState extends State<MyCheckboxLegacy> {
  /// Creating an Instance of controller or view_model
  MyCheckboxViewModel myCheckboxViewModel = MyCheckboxViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Row(
            children: [
              BlocBuilder<VelocityBloc<bool>, VelocityState<bool>>(
                bloc: myCheckboxViewModel.isChecked,
                builder: (context, state) {
                  return Checkbox(
                    ///state.data holds the current state of checkbox
                    value: state.data,
                    onChanged: (value) {
                      ///when clicked on checkbox, checkbox is updated to false
                      ///if true or true if it is false.
                      myCheckboxViewModel.isChecked.onUpdateData(!state.data);
                    },
                  );
                },
              ),
              const Text("My Checkbox"),
            ],
          ),
        ],
      ),
    );
  }
}

/// Opens the deprecated [MyCheckboxLegacy] demo screen.
Widget myCheckboxLegacyScreen({required String title}) =>
    MyCheckboxLegacy(title: title);
