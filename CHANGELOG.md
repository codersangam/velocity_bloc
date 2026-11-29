## [1.3.0] - Nov 29, 2026

- added `VelocityBlocBuilder` and `VelocityBlocConsumer` widgets, both with an
  optional `buildWhen` (and the consumer also `listenWhen`) for fine-grained
  rebuild/notification control
- added `VelocityBlocProvider`
- added `onLoading()`, `onReset()` and `run()` helpers on `VelocityBloc`
- added `isLoading` / `hasData` / `hasError` getters on `VelocityState`
- added package tests and README usage docs
- refactored the example app to showcase the new API
- kept the example's direct `BlocBuilder<VelocityBloc<T>, VelocityState<T>>`
  usage as `@Deprecated` legacy screens, so both the old pattern and the
  recommended `VelocityBlocBuilder` pattern stay demoed. The old pattern still
  works and will be removed in a future version
- upgraded dependencies: `bloc` ^9.0.0 -> ^9.2.2, `flutter_bloc` ^9.0.0 ->
  ^9.1.2, `equatable` ^2.0.7 -> ^3.0.0, `flutter_lints` ^5.0.0 -> ^6.0.0

## [1.2.1] - Jan 15, 2025

- upgraded to latest dependencies
