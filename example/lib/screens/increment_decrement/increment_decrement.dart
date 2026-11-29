part of 'increment_decrement_imports.dart';

@RoutePage()
class IncrementDecrement extends StatefulWidget {
  const IncrementDecrement({super.key, required this.title});

  final String title;

  @override
  State<IncrementDecrement> createState() => _IncrementDecrementState();
}

class _IncrementDecrementState extends State<IncrementDecrement> {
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

      /// VelocityBlocBuilder gives us the current value directly, so there is
      /// no need to read `state.data` by hand.
      body: VelocityBlocBuilder<int>(
        bloc: incrementDecrementViewModel.counterBloc,
        builder: (context, count) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  count.toString(),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      ///Triggering the increment function after tapping on button
                      onPressed: () =>
                          incrementDecrementViewModel.increment(count),
                      label: const Text("Increment"),
                      icon: const Icon(Icons.add),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton.icon(
                      ///Triggering the decrement function after tapping on button
                      onPressed: () =>
                          incrementDecrementViewModel.decrement(count),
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
