part of 'products_imports.dart';

class ProductsViewModel {
  ProductsViewModel(this.repository);
  final Repository repository;

  ///initialising the products model as null
  final VelocityBloc<ProductsModel?> productsBloc =
      VelocityBloc<ProductsModel?>(null);

  /// Function to fetch all the products.
  ///
  /// `run()` wraps the API call and automatically emits the loading state
  /// followed by the update/failed state, so there is no manual try/catch.
  Future<void> fetchProducts() {
    return productsBloc.run(() => repository.othersApi.getProducts());
  }
}
