sealed class DataResult<T> {
  const DataResult();

  const factory DataResult.success(T data) = _DataSuccess<T>;
  const factory DataResult.failure(ResponseFailure failure) = _DataFailure<T>;

  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(ResponseFailure failure) onFailure,
  }) {
    return switch (this) {
      _DataSuccess<T>(:final data) => onSuccess(data),
      _DataFailure<T>(:final failure) => onFailure(failure),
    };
  }

  bool get isSuccess => this is _DataSuccess<T>;
  bool get isFailure => this is _DataFailure<T>;

  T? get dataOrNull => switch (this) {
    _DataSuccess<T>(:final data) => data,
    _DataFailure<T>() => null,
  };

  ResponseFailure? get failureOrNull => switch (this) {
    _DataSuccess<T>() => null,
    _DataFailure<T>(:final failure) => failure,
  };
}

final class _DataSuccess<T> extends DataResult<T> {
  const _DataSuccess(this.data);
  final T data;
}

final class _DataFailure<T> extends DataResult<T> {
  const _DataFailure(this.failure);
  final ResponseFailure failure;
}

final class ResponseFailure {
  const ResponseFailure({
    required this.errorMessage,
    this.error,
    this.stackTrace,
  });

  factory ResponseFailure.fromException(
    Object error,
    StackTrace? stackTrace,
  ) {
    return ResponseFailure(
      errorMessage: error.toString(),
      error: error,
      stackTrace: stackTrace,
    );
  }

  final String errorMessage;
  final Object? error;
  final StackTrace? stackTrace;
}
