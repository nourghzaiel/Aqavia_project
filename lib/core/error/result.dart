import 'failure.dart';

/// نتيجة عملية: إما نجاح فيه data أو فشل فيه Failure
sealed class Result<T> {
  const Result();

  R fold<R>(R Function(Failure failure) onFailure, R Function(T data) onSuccess) {
    final self = this;
    if (self is Success<T>) return onSuccess(self.data);
    return onFailure((self as Failed<T>).failure);
  }
}

class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

class Failed<T> extends Result<T> {
  const Failed(this.failure);
  final Failure failure;
}
