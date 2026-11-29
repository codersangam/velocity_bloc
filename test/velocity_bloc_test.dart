// Unit and widget tests for the velocity_bloc package.
//
// Run with: flutter test

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:velocity_bloc/velocity_bloc.dart';

void main() {
  group('VelocityBloc', () {
    test('starts in VelocityInitialState with the given data', () {
      final bloc = VelocityBloc<int>(0);

      expect(bloc.state, isA<VelocityInitialState<int>>());
      expect(bloc.state.data, 0);
      expect(bloc.state.isLoading, isTrue);
      expect(bloc.state.hasData, isFalse);
      expect(bloc.state.hasError, isFalse);

      bloc.close();
    });

    test('onUpdateData emits VelocityUpdateState', () {
      final bloc = VelocityBloc<int>(0);

      bloc.onUpdateData(5);

      expect(bloc.state, isA<VelocityUpdateState<int>>());
      expect(bloc.state.data, 5);
      expect(bloc.state.hasData, isTrue);
      expect(bloc.state.isLoading, isFalse);

      bloc.close();
    });

    test('onFailedResponse emits VelocityFailedState and keeps data', () {
      final bloc = VelocityBloc<int>(0);

      bloc.onUpdateData(5);
      bloc.onFailedResponse(error: 'boom');

      expect(bloc.state, isA<VelocityFailedState<int>>());
      expect(bloc.state.error, 'boom');
      expect(bloc.state.data, 5);
      expect(bloc.state.hasError, isTrue);

      bloc.close();
    });

    test('onLoading keeps the last known data', () {
      final bloc = VelocityBloc<int>(0);

      bloc.onUpdateData(9);
      bloc.onLoading();

      expect(bloc.state.isLoading, isTrue);
      expect(bloc.state.data, 9);

      bloc.close();
    });

    test('onReset returns to the initial state preserving data', () {
      final bloc = VelocityBloc<int>(0);

      bloc.onUpdateData(9);
      bloc.onReset();

      expect(bloc.state, isA<VelocityInitialState<int>>());
      expect(bloc.state.data, 9);

      bloc.close();
    });

    test('onReset can seed new data', () {
      final bloc = VelocityBloc<int>(0);

      bloc.onReset(42);

      expect(bloc.state.isLoading, isTrue);
      expect(bloc.state.data, 42);

      bloc.close();
    });

    test('run emits loading then update on success', () async {
      final bloc = VelocityBloc<int>(0);
      bloc.onUpdateData(1);

      final states = <VelocityState<int>>[];
      final subscription = bloc.stream.listen(states.add);

      await bloc.run(() async => 7);
      await Future<void>.delayed(Duration.zero);

      expect(states.first.isLoading, isTrue);
      expect(bloc.state, isA<VelocityUpdateState<int>>());
      expect(bloc.state.data, 7);

      await subscription.cancel();
      bloc.close();
    });

    test('run emits a failed state on error', () async {
      final bloc = VelocityBloc<int>(0);

      await bloc.run(() async => throw Exception('nope'));

      expect(bloc.state, isA<VelocityFailedState<int>>());
      expect(bloc.state.error, contains('nope'));

      bloc.close();
    });
  });

  group('VelocityBlocBuilder', () {
    testWidgets('renders loading, data and error states', (tester) async {
      final bloc = VelocityBloc<int>(0);

      await tester.pumpWidget(
        MaterialApp(
          home: VelocityBlocBuilder<int>(
            bloc: bloc,
            loading: (context) => const Text('loading'),
            error: (context, error) => Text('error:$error'),
            builder: (context, data) => Text('data:$data'),
          ),
        ),
      );

      expect(find.text('loading'), findsOneWidget);

      bloc.onUpdateData(7);
      await tester.pumpAndSettle();
      expect(find.text('data:7'), findsOneWidget);

      bloc.onFailedResponse(error: 'boom');
      await tester.pumpAndSettle();
      expect(find.text('error:boom'), findsOneWidget);

      bloc.close();
    });

    testWidgets('renders the initial data when no loading builder is given',
        (tester) async {
      final bloc = VelocityBloc<bool>(true);

      await tester.pumpWidget(
        MaterialApp(
          home: VelocityBlocBuilder<bool>(
            bloc: bloc,
            builder: (context, data) => Text('value:$data'),
          ),
        ),
      );

      expect(find.text('value:true'), findsOneWidget);

      bloc.onUpdateData(false);
      await tester.pumpAndSettle();
      expect(find.text('value:false'), findsOneWidget);

      bloc.close();
    });

    testWidgets('buildWhen can skip rebuilds', (tester) async {
      final bloc = VelocityBloc<int>(0);

      await tester.pumpWidget(
        MaterialApp(
          home: VelocityBlocBuilder<int>(
            bloc: bloc,
            buildWhen: (previous, current) => current is! VelocityFailedState,
            builder: (context, data) => Text('data:$data'),
          ),
        ),
      );

      expect(find.text('data:0'), findsOneWidget);

      bloc.onUpdateData(7);
      await tester.pumpAndSettle();
      expect(find.text('data:7'), findsOneWidget);

      bloc.onFailedResponse(error: 'boom');
      await tester.pumpAndSettle();

      /// `buildWhen` blocked the failed state, so the last data is still shown.
      expect(find.text('data:7'), findsOneWidget);

      bloc.close();
    });
  });

  group('VelocityBlocConsumer', () {
    testWidgets('notifies the listener on state changes', (tester) async {
      final bloc = VelocityBloc<int>(0);
      final seen = <VelocityState<int>>[];

      await tester.pumpWidget(
        MaterialApp(
          home: VelocityBlocConsumer<int>(
            bloc: bloc,
            listener: (context, state) => seen.add(state),
            builder: (context, data) => Text('data:$data'),
          ),
        ),
      );

      bloc.onUpdateData(3);
      await tester.pumpAndSettle();

      expect(seen, isNotEmpty);
      expect(seen.last, isA<VelocityUpdateState<int>>());
      expect(find.text('data:3'), findsOneWidget);

      bloc.close();
    });

    testWidgets('listenWhen filters the listener', (tester) async {
      final bloc = VelocityBloc<int>(0);
      final seen = <VelocityState<int>>[];

      await tester.pumpWidget(
        MaterialApp(
          home: VelocityBlocConsumer<int>(
            bloc: bloc,
            listenWhen: (previous, current) => current.hasError,
            listener: (context, state) => seen.add(state),
            builder: (context, data) => Text('data:$data'),
          ),
        ),
      );

      bloc.onUpdateData(3);
      await tester.pumpAndSettle();

      /// `listenWhen` ignored the update state.
      expect(seen, isEmpty);
      expect(find.text('data:3'), findsOneWidget);

      bloc.onFailedResponse(error: 'boom');
      await tester.pumpAndSettle();

      expect(seen, hasLength(1));
      expect(seen.single, isA<VelocityFailedState<int>>());

      bloc.close();
    });
  });

  group('VelocityBlocProvider', () {
    testWidgets('provides a bloc to descendants', (tester) async {
      final bloc = VelocityBloc<int>(3);

      await tester.pumpWidget(
        MaterialApp(
          home: VelocityBlocProvider<int>(
            create: (_) => bloc,
            child: Builder(
              builder: (context) {
                final provided = VelocityBlocProvider.of<int>(context);
                return Text('provided:${provided.state.data}');
              },
            ),
          ),
        ),
      );

      expect(find.text('provided:3'), findsOneWidget);
    });

    testWidgets('builder resolves the bloc from the provider', (tester) async {
      final bloc = VelocityBloc<int>(0);

      await tester.pumpWidget(
        MaterialApp(
          home: VelocityBlocProvider<int>(
            create: (_) => bloc,
            child: VelocityBlocBuilder<int>(
              builder: (context, data) => Text('state:$data'),
            ),
          ),
        ),
      );

      expect(find.text('state:0'), findsOneWidget);
    });
  });
}
