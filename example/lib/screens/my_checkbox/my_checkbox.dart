part of 'my_checkbox_imports.dart';

@RoutePage()
class MyCheckbox extends StatefulWidget {
  const MyCheckbox({super.key, required this.title});

  final String title;

  @override
  State<MyCheckbox> createState() => _MyCheckboxState();
}

class _MyCheckboxState extends State<MyCheckbox> {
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
              VelocityBlocBuilder<bool>(
                bloc: myCheckboxViewModel.isChecked,
                builder: (context, isChecked) {
                  return Checkbox(
                    ///value holds the current state of the checkbox
                    value: isChecked,
                    onChanged: (value) {
                      ///when clicked on checkbox, checkbox is updated to false if true or true if it is false.
                      myCheckboxViewModel.isChecked.onUpdateData(!isChecked);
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
