part of 'home_imports.dart';

@RoutePage()
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Velocity Bloc"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: HomeViewModel.screensList.length,
        itemBuilder: (context, index) {
          var data = HomeViewModel.screensList[index];
          return InkWell(
            onTap: () => _openScreen(context, index, data.screenName),
            child: ListTile(
              leading: Text(
                data.screenName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }

  /// Opens the demo screen at [index].
  ///
  /// `0-3` showcase the recommended `VelocityBlocBuilder` screens, while `4-7`
  /// open the deprecated legacy screens kept for the migration path.
  void _openScreen(BuildContext context, int index, String title) {
    switch (index) {
      case 0:
        AutoRouter.of(context).push(IncrementDecrementRoute(title: title));
        break;
      case 1:
        AutoRouter.of(context).push(MyCheckboxRoute(title: title));
        break;
      case 2:
        AutoRouter.of(context).push(ShowHideDataRoute(title: title));
        break;
      case 3:
        AutoRouter.of(context).push(ApiCallRoute(title: title));
        break;
      case 4:
        _openLegacy(context, incrementDecrementLegacyScreen(title: title));
        break;
      case 5:
        _openLegacy(context, myCheckboxLegacyScreen(title: title));
        break;
      case 6:
        _openLegacy(context, showHideDataLegacyScreen(title: title));
        break;
      case 7:
        _openLegacy(context, productsLegacyScreen());
        break;
    }
  }

  /// Pushes a deprecated legacy screen with a plain [MaterialPageRoute].
  void _openLegacy(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }
}
