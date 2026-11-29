part of 'home_imports.dart';

class HomeViewModel {
  static List<HomeModel> screensList = [
    HomeModel(
      screenName: "Increment Decrement",
    ),
    HomeModel(
      screenName: "Check Box",
    ),
    HomeModel(
      screenName: "Show Hide Data",
    ),
    HomeModel(
      screenName: "API Call",
    ),

    /// The entries below demo the deprecated, direct `VelocityBloc` usage.
    /// They are kept only to show the migration path to `VelocityBlocBuilder`
    /// and will be removed in a future version.
    HomeModel(
      screenName: "Increment Decrement (legacy)",
    ),
    HomeModel(
      screenName: "Check Box (legacy)",
    ),
    HomeModel(
      screenName: "Show Hide Data (legacy)",
    ),
    HomeModel(
      screenName: "Products (legacy)",
    ),
  ];
}
