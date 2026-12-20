import '../errors/app_failure.dart';

/// Explicit success-or-failure outcome without throwing across layer boundaries.
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is FailureResult<T>;

  T? get valueOrNull => switch (this) {
    Success<T>(value: final v) => v,
    FailureResult<T>() => null,
  };

  AppFailure? get failureOrNull => switch (this) {
    Success<T>() => null,
    FailureResult<T>(failure: final f) => f,
  };

  R fold<R>({
    required R Function(T value) onSuccess,
    required R Function(AppFailure failure) onFailure,
  }) {
    return switch (this) {
      Success<T>(value: final v) => onSuccess(v),
      FailureResult<T>(failure: final f) => onFailure(f),
    };
  }

  Result<R> map<R>(R Function(T value) transform) {
    return switch (this) {
      Success<T>(value: final v) => Success<R>(transform(v)),
      FailureResult<T>(failure: final f) => FailureResult<R>(f),
    };
  }
}

/// Successful [Result] containing [value].
final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

/// Failed [Result] containing an [AppFailure].
final class FailureResult<T> extends Result<T> {
  const FailureResult(this.failure);

  final AppFailure failure;
}
