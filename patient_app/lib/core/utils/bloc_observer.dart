import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Debug-safe [BlocObserver] that logs runtime types without exposing PII,
/// credentials, tokens, or medical state payloads.
final class AppBlocObserver extends BlocObserver {
  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    AppLogger.log('${bloc.runtimeType} -> ${event.runtimeType}', name: 'BLOC');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    AppLogger.log(
      '${bloc.runtimeType}: '
      '${change.currentState.runtimeType} -> ${change.nextState.runtimeType}',
      name: 'BLOC',
    );
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    AppLogger.log(
      '${bloc.runtimeType} (${transition.event.runtimeType}): '
      '${transition.currentState.runtimeType} -> '
      '${transition.nextState.runtimeType}',
      name: 'BLOC',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    AppLogger.log(
      '${bloc.runtimeType} error (${error.runtimeType})',
      name: 'BLOC',
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }
}
