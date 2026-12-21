import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/core/utils/bloc_observer.dart';

void main() {
  group('AppBlocObserver', () {
    late BlocObserver previousObserver;

    setUp(() {
      previousObserver = Bloc.observer;
      Bloc.observer = AppBlocObserver();
    });

    tearDown(() {
      Bloc.observer = previousObserver;
    });

    test('observes Cubit state changes and errors cleanly', () async {
      final cubit = _CounterCubit();
      addTearDown(cubit.close);

      cubit.increment();
      expect(cubit.state, 1);

      expect(() => cubit.triggerError(), throwsA(isA<StateError>()));
    });

    test('observes Bloc events and transitions cleanly', () async {
      final bloc = _CounterBloc();
      addTearDown(bloc.close);

      bloc.add(_IncrementEvent());
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state, 1);
    });
  });
}

final class _CounterCubit extends Cubit<int> {
  _CounterCubit() : super(0);

  void increment() => emit(state + 1);

  void triggerError() {
    onError(StateError('Sensitive state error'), StackTrace.current);
    throw StateError('Sensitive state error');
  }
}

final class _IncrementEvent {}

final class _CounterBloc extends Bloc<_IncrementEvent, int> {
  _CounterBloc() : super(0) {
    on<_IncrementEvent>((_IncrementEvent event, Emitter<int> emit) {
      emit(state + 1);
    });
  }
}
