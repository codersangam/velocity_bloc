import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'velocity_state.dart';

class VelocityBloc<T> extends Cubit<VelocityState<T>> {
  VelocityBloc(T data) : super(VelocityInitialState<T>(data));

  /// English: This method is called to update the state of the current widget.
  ///
  /// हिन्दि: अभि के जो Widget है, उसको अप्डेट कर्ने के लिए हम ये Method प्रयोग करते है।
  ///
  /// नेपाली: हाल्को Widget लाई अप्डेट गर्न यो Method प्रयोग गरिन्छ।
  void onUpdateData(T data) {
    emit(VelocityUpdateState<T>(data, !state.changed, state.error));
  }

  /// English: This method is called to display the custom or default failed message or exception.
  ///
  /// हिन्दि: इस विधि को कस्टम या डिफ़ॉल्ट विफल संदेश या अपवाद प्रदर्शित करने के लिए कहा जाता है।
  ///
  /// नेपाली: यो विधि अनुकूलन वा पूर्वनिर्धारित असफल सन्देश वा अपवाद प्रदर्शन गर्नको प्रयोग गरिन्छ।
  void onFailedResponse({required String error}) {
    emit(VelocityFailedState<T>(state.data, !state.changed, error));
  }

  void onUpdateToInitState(T data) {
    emit(VelocityInitialState<T>(data));
  }

  /// English: Emits the initial (loading) state while keeping the last data.
  ///
  /// Useful to show a loader every time data is being re-fetched.
  void onLoading() {
    emit(VelocityInitialState<T>(state.data));
  }

  /// English: Resets the bloc back to its initial state.
  ///
  /// When [data] is provided the initial state is seeded with it, otherwise
  /// the last known data is preserved.
  void onReset([T? data]) {
    emit(VelocityInitialState<T>(data ?? state.data));
  }

  /// English: Runs [task] and automatically emits loading -> update/failed.
  ///
  /// ```dart
  /// await productsBloc.run(() => api.getProducts());
  /// ```
  Future<void> run(Future<T> Function() task) async {
    onLoading();
    try {
      final data = await task();
      onUpdateData(data);
    } catch (e) {
      onFailedResponse(error: e.toString());
    }
  }
}
